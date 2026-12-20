<?php

namespace App\Http\Controllers\SuperAdmin;

use App\Http\Controllers\Controller;
use App\Models\User;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;
use Illuminate\Validation\Rule;
use Illuminate\View\View;

class LguAdminController extends Controller
{
    /**
     * Display a listing of LGU / Super Admins.
     */
    public function index(Request $request): View
    {
        $query = User::whereIn('role', ['super_admin', 'lgu_admin']);

        if ($request->filled('search')) {
            $search = $request->input('search');
            $query->where(function ($q) use ($search) {
                $q->where('name', 'like', "%{$search}%")
                  ->orWhere('email', 'like', "%{$search}%")
                  ->orWhere('phone_number', 'like', "%{$search}%");
            });
        }

        if ($request->filled('status')) {
            if ($request->status === 'active') {
                $query->where('is_active', true);
            } elseif ($request->status === 'inactive') {
                $query->where('is_active', false);
            }
        }

        $lguAdmins = $query->latest()->paginate(10)->withQueryString();

        return view('super-admin.lgu-admins.index', compact('lguAdmins'));
    }

    /**
     * Show the form for creating a new LGU Admin.
     */
    public function create(): View
    {
        return view('super-admin.lgu-admins.create');
    }

    /**
     * Store a newly created LGU Admin in storage.
     */
    public function store(Request $request): RedirectResponse
    {
        $validated = $request->validate([
            'name' => ['required', 'string', 'max:255'],
            'email' => ['required', 'string', 'email', 'max:255', 'unique:users,email'],
            'phone_number' => ['nullable', 'string', 'max:25', 'regex:/^((\+63)|0)?\s?9\d{2}[\s\-]?\d{3}[\s\-]?\d{4}$/'],
            'role' => ['required', 'in:super_admin,lgu_admin'],
            'password' => ['required', 'string', 'min:8', 'confirmed'],
        ], [
            'phone_number.regex' => 'Please enter a valid Philippine cellphone number (e.g. 0917 123 4567 or +63 917 123 4567).',
        ]);

        User::create([
            'name' => $validated['name'],
            'email' => $validated['email'],
            'phone_number' => $validated['phone_number'] ?? null,
            'password' => Hash::make($validated['password']),
            'role' => $validated['role'],
            'resort_id' => null,
            'is_active' => true,
        ]);

        return redirect()->route('admin.lgu-admins.index')
            ->with('success', 'LGU Admin account created successfully.');
    }

    /**
     * Show the form for editing the specified LGU Admin.
     */
    public function edit(User $user): View
    {
        if (!$user->isLguAdmin()) {
            abort(404, 'User is not an LGU admin.');
        }

        return view('super-admin.lgu-admins.edit', compact('user'));
    }

    /**
     * Update the specified LGU Admin in storage.
     */
    public function update(Request $request, User $user): RedirectResponse
    {
        if (!$user->isLguAdmin()) {
            abort(404, 'User is not an LGU admin.');
        }

        $validated = $request->validate([
            'name' => ['required', 'string', 'max:255'],
            'email' => ['required', 'string', 'email', 'max:255', Rule::unique('users')->ignore($user->id)],
            'phone_number' => ['nullable', 'string', 'max:25', 'regex:/^((\+63)|0)?\s?9\d{2}[\s\-]?\d{3}[\s\-]?\d{4}$/'],
            'role' => ['required', 'in:super_admin,lgu_admin'],
            'is_active' => ['required', 'boolean'],
            'password' => ['nullable', 'string', 'min:8', 'confirmed'],
        ], [
            'phone_number.regex' => 'Please enter a valid Philippine cellphone number (e.g. 0917 123 4567 or +63 917 123 4567).',
        ]);

        $newActive = (bool) $validated['is_active'];
        if (!$newActive && ($user->id === auth()->id() || $user->email === 'admin@gubat.gov.ph')) {
            return back()->withInput()->with('error', 'You cannot deactivate your own account or the primary LGU administrator account.');
        }

        $user->name = $validated['name'];
        $user->email = $validated['email'];
        $user->phone_number = $validated['phone_number'] ?? null;
        $user->role = $validated['role'];
        $user->is_active = $newActive;

        if (!empty($validated['password'])) {
            $user->password = Hash::make($validated['password']);
        }

        $user->save();

        return redirect()->route('admin.lgu-admins.index')
            ->with('success', 'LGU Admin account updated successfully.');
    }

    /**
     * Toggle active/deactivated status for the specified LGU Admin.
     */
    public function toggleStatus(User $user): RedirectResponse
    {
        if (!$user->isLguAdmin()) {
            abort(404, 'User is not an LGU admin.');
        }

        if ($user->id === auth()->id() || $user->email === 'admin@gubat.gov.ph') {
            return back()->with('error', 'You cannot deactivate your own account or the primary LGU administrator account.');
        }

        $user->is_active = !$user->is_active;
        $user->save();

        $statusText = $user->is_active ? 'activated' : 'deactivated';

        return back()->with('success', "LGU Admin {$user->name} has been {$statusText}.");
    }
}
