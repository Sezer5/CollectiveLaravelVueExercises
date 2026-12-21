@extends('layouts.adminlayout')

@section('title', 'Product')

@section('content')
    <main class="py-4">
        <div class="container-fluid">
            <div class="row justify-content-center">
                <div class="col-xl-10 col-lg-12">
                    <div class="card border-0 shadow-sm rounded-3">
                        <div
                            class="card-header bg-white border-bottom py-3 px-4 d-flex align-items-center justify-content-between">
                            <div>
                                <h4 class="mb-0 fw-semibold">Product Add</h4>
                                <small class="text-muted">Fill in the required fields marked with *</small>
                            </div>
                            <a href="{{ url()->previous() }}" class="btn btn-outline-secondary btn-sm">
                                <i class="bi bi-arrow-left me-1"></i> Back
                            </a>
                        </div>

                        <div class="card-body p-4">
                            <form action="{{ route('admin.product.store') }}" method="POST" enctype="multipart/form-data"
                                novalidate>
                                @csrf

                                <div class="row g-4">
                                    {{-- Sol Kolon: Temel Bilgiler --}}
                                    <div class="col-lg-6">
                                        <div class="border rounded-3 p-3 h-100 bg-light-subtle">
                                            <h6 class="text-uppercase text-muted fw-semibold small mb-3">
                                                Basic Information
                                            </h6>

                                            <div class="mb-3">
                                                <label for="name" class="form-label fw-medium">
                                                    Name <span class="text-danger">*</span>
                                                </label>
                                                <input type="text"
                                                    class="form-control @error('name') is-invalid @enderror" name="name"
                                                    id="name" value="{{ old('name') }}"
                                                    placeholder="e.g. Oversized Cotton T-Shirt" required>
                                                @error('name')
                                                    <div class="invalid-feedback">{{ $message }}</div>
                                                @enderror
                                            </div>

                                            <div class="row g-3 mb-3">
                                                <div class="col-sm-6">
                                                    <label for="quantity" class="form-label fw-medium">
                                                        Quantity <span class="text-danger">*</span>
                                                    </label>
                                                    <input type="number" min="0"
                                                        class="form-control @error('quantity') is-invalid @enderror"
                                                        name="quantity" id="quantity" value="{{ old('quantity') }}"
                                                        placeholder="0" required>
                                                    @error('quantity')
                                                        <div class="invalid-feedback">{{ $message }}</div>
                                                    @enderror
                                                </div>

                                                <div class="col-sm-6">
                                                    <label for="price" class="form-label fw-medium">
                                                        Price <span class="text-danger">*</span>
                                                    </label>
                                                    <div class="input-group">
                                                        <span class="input-group-text">₺</span>
                                                        <input type="number" step="0.01" min="0"
                                                            class="form-control @error('price') is-invalid @enderror"
                                                            name="price" id="price" value="{{ old('price') }}"
                                                            placeholder="0.00" required>
                                                        @error('price')
                                                            <div class="invalid-feedback">{{ $message }}</div>
                                                        @enderror
                                                    </div>
                                                </div>
                                            </div>

                                            <div class="mb-3">
                                                <label for="category_id" class="form-label fw-medium">
                                                    Category <span class="text-danger">*</span>
                                                </label>
                                                <select class="form-select @error('category_id') is-invalid @enderror"
                                                    name="category_id" id="category_id" required>
                                                    <option value="" disabled
                                                        {{ old('category_id') ? '' : 'selected' }}>
                                                        Select a category
                                                    </option>
                                                    @foreach ($categories as $category)
                                                        <option value="{{ $category->id }}"
                                                            {{ old('category_id') == $category->id ? 'selected' : '' }}>
                                                            {{ $category->name }}
                                                        </option>
                                                    @endforeach
                                                </select>
                                                @error('category_id')
                                                    <div class="invalid-feedback">{{ $message }}</div>
                                                @enderror
                                            </div>

                                            <div class="mb-0">
                                                <label for="thumbnail" class="form-label fw-medium">Thumbnail</label>
                                                <input type="file"
                                                    class="form-control @error('thumbnail') is-invalid @enderror"
                                                    name="thumbnail" id="thumbnail" accept="image/*">
                                                <div class="form-text">Recommended: JPG, PNG or WEBP (max 2MB).</div>
                                                @error('thumbnail')
                                                    <div class="invalid-feedback">{{ $message }}</div>
                                                @enderror
                                            </div>
                                        </div>
                                    </div>

                                    {{-- Sağ Kolon: Varyantlar ve Açıklama --}}
                                    <div class="col-lg-6">
                                        <div class="border rounded-3 p-3 h-100 bg-light-subtle">
                                            <h6 class="text-uppercase text-muted fw-semibold small mb-3">
                                                Variants & Description
                                            </h6>

                                            <div class="mb-3">
                                                <label for="color_id" class="form-label fw-medium">
                                                    Colors <span class="text-danger">*</span>
                                                </label>
                                                <select multiple size="4"
                                                    class="form-select @error('color_id') is-invalid @enderror"
                                                    name="color_id[]" id="color_id">
                                                    @foreach ($colors as $color)
                                                        <option value="{{ $color->id }}"
                                                            {{ collect(old('color_id', []))->contains($color->id) ? 'selected' : '' }}>
                                                            {{ $color->name }}
                                                        </option>
                                                    @endforeach
                                                </select>
                                                <div class="form-text">Hold Ctrl (Cmd on Mac) to select multiple colors.
                                                </div>
                                                @error('color_id')
                                                    <div class="invalid-feedback">{{ $message }}</div>
                                                @enderror
                                            </div>

                                            <div class="mb-3">
                                                <label for="size_id" class="form-label fw-medium">
                                                    Sizes <span class="text-danger">*</span>
                                                </label>
                                                <select multiple size="4"
                                                    class="form-select @error('size_id') is-invalid @enderror"
                                                    name="size_id[]" id="size_id">
                                                    @foreach ($sizes as $size)
                                                        <option value="{{ $size->id }}"
                                                            {{ collect(old('size_id', []))->contains($size->id) ? 'selected' : '' }}>
                                                            {{ $size->name }}
                                                        </option>
                                                    @endforeach
                                                </select>
                                                <div class="form-text">Hold Ctrl (Cmd on Mac) to select multiple sizes.
                                                </div>
                                                @error('size_id')
                                                    <div class="invalid-feedback">{{ $message }}</div>
                                                @enderror
                                            </div>

                                            <div class="mb-0">
                                                <label for="description" class="form-label fw-medium">
                                                    Description <span class="text-danger">*</span>
                                                </label>
                                                <textarea class="form-control @error('description') is-invalid @enderror" name="description" id="description"
                                                    rows="4" placeholder="Write a short product description...">{{ old('description') }}</textarea>
                                                @error('description')
                                                    <div class="invalid-feedback">{{ $message }}</div>
                                                @enderror
                                            </div>
                                        </div>
                                    </div>
                                </div>

                                <div class="d-flex justify-content-end gap-2 mt-4 pt-3 border-top">
                                    <button type="reset" class="btn btn-light border">
                                        Reset
                                    </button>
                                    <button class="btn btn-success px-4" type="submit">
                                        <i class="bi bi-plus-lg me-1"></i> Add Product
                                    </button>
                                </div>
                            </form>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </main>
@endsection
