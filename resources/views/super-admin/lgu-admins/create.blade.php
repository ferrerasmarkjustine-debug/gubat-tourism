@extends('layouts.admin')

@section('content')
<div class="pb-5">

    <div class="container">
        <!-- Breadcrumb & Header -->
        <nav aria-label="breadcrumb" class="mb-3">
            <ol class="breadcrumb mb-0">
                <li class="breadcrumb-item"><a href="{{ route('admin.dashboard') }}">Dashboard</a></li>
                <li class="breadcrumb-item"><a href="{{ route('admin.lgu-admins.index') }}">LGU Admins</a></li>
                <li class="breadcrumb-item active" aria-current="page">Add LGU Admin</li>
            </ol>
        </nav>

        <div class="d-flex flex-column flex-md-row align-items-md-center justify-content-between mb-4 pb-2 border-bottom">
            <div>
                <h2 class="fw-bold mb-1" style="color: var(--primary-color);">Create LGU Admin Account</h2>
                <p class="text-muted mb-0">Provision a new Gubat Tourism Office LGU Admin or Super Admin account.</p>
            </div>
            <div class="mt-3 mt-md-0">
                <a href="{{ route('admin.lgu-admins.index') }}" class="btn btn-outline-secondary rounded-pill px-4">
                    <i class="bi bi-arrow-left me-1"></i> Back to List
                </a>
            </div>
        </div>

        <div class="row justify-content-center">
            <div class="col-lg-8">
                <div class="card border-0 shadow-sm rounded-4 overflow-hidden">
                    <div class="card-header bg-white py-3 px-4 border-bottom">
                        <h5 class="mb-0 fw-bold text-dark d-flex align-items-center">
                            <i class="bi bi-shield-lock-fill text-primary me-2"></i> Account Information
                        </h5>
                    </div>

                    <div class="card-body p-4">
                        @if ($errors->any())
                            <div class="alert alert-danger alert-dismissible fade show rounded-3 mb-4" role="alert">
                                <div class="d-flex align-items-center mb-1">
                                    <i class="bi bi-exclamation-triangle-fill fs-5 me-2"></i>
                                    <strong>Please correct the following errors:</strong>
                                </div>
                                <ul class="mb-0 ps-4 small">
                                    @foreach ($errors->all() as $error)
                                        <li>{{ $error }}</li>
                                    @endforeach
                                </ul>
                                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                            </div>
                        @endif

                        <form method="POST" action="{{ route('admin.lgu-admins.store') }}">
                            @csrf

                            <!-- Full Name -->
                            <div class="mb-3">
                                <label for="name" class="form-label fw-semibold text-dark">
                                    Full Name <span class="text-danger">*</span>
                                </label>
                                <div class="input-group">
                                    <span class="input-group-text bg-light text-muted">
                                        <i class="bi bi-person"></i>
                                    </span>
                                    <input type="text"
                                           id="name"
                                           name="name"
                                           class="form-control @error('name') is-invalid @enderror"
                                           placeholder="e.g. Juan Dela Cruz"
                                           value="{{ old('name') }}"
                                           required
                                           autofocus>
                                </div>
                                @error('name')
                                    <div class="text-danger small mt-1">{{ $message }}</div>
                                @enderror
                            </div>

                            <!-- Email Address -->
                            <div class="mb-3">
                                <label for="email" class="form-label fw-semibold text-dark">
                                    Email Address <span class="text-danger">*</span>
                                </label>
                                <div class="input-group">
                                    <span class="input-group-text bg-light text-muted">
                                        <i class="bi bi-envelope"></i>
                                    </span>
                                    <input type="email"
                                           id="email"
                                           name="email"
                                           class="form-control @error('email') is-invalid @enderror"
                                           placeholder="e.g. tourism.staff@gubat.gov.ph"
                                           value="{{ old('email') }}"
                                           required>
                                </div>
                                <div class="form-text small">This will be used as their login username. Must be unique.</div>
                                @error('email')
                                    <div class="text-danger small mt-1">{{ $message }}</div>
                                @enderror
                            </div>

                            <!-- Cellphone Number -->
                            <div class="mb-3">
                                <label for="phone_number" class="form-label fw-semibold text-dark d-flex align-items-center justify-content-between">
                                    <span>Cellphone Number</span>
                                    <span class="badge bg-secondary-subtle text-secondary small fw-normal">Optional</span>
                                </label>
                                <div class="input-group">
                                    <span class="input-group-text bg-light text-muted fw-semibold">
                                        🇵🇭 +63
                                    </span>
                                    <input type="tel"
                                           id="phone_number"
                                           name="phone_number"
                                           class="form-control @error('phone_number') is-invalid @enderror"
                                           placeholder="e.g. 0917 123 4567"
                                           value="{{ old('phone_number') }}">
                                </div>
                                <div class="form-text small">Philippine mobile number for municipal tourism office coordination.</div>
                                @error('phone_number')
                                    <div class="text-danger small mt-1">{{ $message }}</div>
                                @enderror
                            </div>

                            <!-- Admin Role Type -->
                            <div class="mb-4">
                                <label for="role" class="form-label fw-semibold text-dark">
                                    Admin Access Level <span class="text-danger">*</span>
                                </label>
                                <div class="input-group">
                                    <span class="input-group-text bg-light text-muted">
                                        <i class="bi bi-shield-check"></i>
                                    </span>
                                    <select id="role"
                                            name="role"
                                            class="form-select @error('role') is-invalid @enderror"
                                            required>
                                        <option value="lgu_admin" {{ old('role', 'lgu_admin') === 'lgu_admin' ? 'selected' : '' }}>
                                            LGU Admin (Municipality of Gubat Tourism Officer)
                                        </option>
                                        <option value="super_admin" {{ old('role') === 'super_admin' ? 'selected' : '' }}>
                                            Super Admin (Full Municipal Portal Control)
                                        </option>
                                    </select>
                                </div>
                                <div class="form-text small">Both LGU Admin and Super Admin accounts have access to the LGU Tourism Management Portal.</div>
                                @error('role')
                                    <div class="text-danger small mt-1">{{ $message }}</div>
                                @enderror
                            </div>

                            <hr class="my-4 text-muted">

                            <!-- Password Fields -->
                            <div class="row g-3 mb-4">
                                <div class="col-md-6">
                                    <label for="password" class="form-label fw-semibold text-dark">
                                        Password <span class="text-danger">*</span>
                                    </label>
                                    <div class="input-group">
                                        <span class="input-group-text bg-light text-muted">
                                            <i class="bi bi-lock"></i>
                                        </span>
                                        <input type="password"
                                               id="password"
                                               name="password"
                                               class="form-control @error('password') is-invalid @enderror"
                                               placeholder="Minimum 8 characters"
                                               required>
                                    </div>
                                    @error('password')
                                        <div class="text-danger small mt-1">{{ $message }}</div>
                                    @enderror
                                </div>

                                <div class="col-md-6">
                                    <label for="password_confirmation" class="form-label fw-semibold text-dark">
                                        Confirm Password <span class="text-danger">*</span>
                                    </label>
                                    <div class="input-group">
                                        <span class="input-group-text bg-light text-muted">
                                            <i class="bi bi-shield-check"></i>
                                        </span>
                                        <input type="password"
                                               id="password_confirmation"
                                               name="password_confirmation"
                                               class="form-control"
                                               placeholder="Re-enter password"
                                               required>
                                    </div>
                                </div>
                            </div>

                            <!-- Action Buttons -->
                            <div class="d-flex justify-content-end gap-2 pt-2 border-top">
                                <a href="{{ route('admin.lgu-admins.index') }}" class="btn btn-light rounded-pill px-4">
                                    Cancel
                                </a>
                                <button type="submit" class="btn btn-primary rounded-pill px-4 shadow-sm fw-semibold">
                                    <i class="bi bi-check-lg me-1"></i> Create LGU Admin
                                </button>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
@endsection
