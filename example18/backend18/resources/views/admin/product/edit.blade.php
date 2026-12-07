    @extends('layouts.adminlayout')
    @section('title')
        Products
    @endsection
    @section('content')
        <main class="p-4">
            <div class="container-fluid">
                <div class="row">
                    <div class="card p-4">
                        <div class="card-header">
                            <h3>Products Add</h3>
                        </div>
                        <div class="card-body">
                            <div class="col-md-4">
                                <form action="{{ route('admin.product.update', $product->slug) }}" method="post"
                                    enctype="multipart/form-data">
                                    @csrf
                                    @method('PUT')
                                    <div class="mb-3">
                                        <label for="" class="form-label">Name</label>
                                        <input type="text" class="form-control @error('name') is-invalid @enderror"
                                            name="name" id="name" aria-describedby="helpId"
                                            placeholder="Please enter a name*" value="{{ old('name', $product->name) }}" />
                                        @error('name')
                                            <span class="invalid-feedback">
                                                {{ $message }}
                                            </span>
                                        @enderror
                                    </div>
                                    <div class="mb-3">
                                        <label for="" class="form-label">Quantity</label>
                                        <input type="text" class="form-control @error('quantity') is-invalid @enderror"
                                            name="quantity" id="quantity" aria-describedby="helpId"
                                            placeholder="Please enter a quantity*"
                                            value="{{ old('quantity', $product->quantity) }}" />
                                        @error('quantity')
                                            <span class="invalid-feedback">
                                                {{ $message }}
                                            </span>
                                        @enderror
                                    </div>
                                    <div class="mb-3">
                                        <label for="" class="form-label">Price</label>
                                        <input type="text" class="form-control @error('price') is-invalid @enderror"
                                            name="price" id="price" aria-describedby="helpId"
                                            placeholder="Please enter a price*"
                                            value="{{ old('price', $product->price) }}" />
                                        @error('price')
                                            <span class="invalid-feedback">
                                                {{ $message }}
                                            </span>
                                        @enderror
                                    </div>
                                    <div class="mb-3">
                                        <label for="" class="form-label">Brand</label>
                                        <select class="form-control @error('brand') is-invalid @enderror" name="brand_id"
                                            id="brand" aria-describedby="helpId" placeholder="Please enter a brand*">
                                            @foreach ($brands as $brand)
                                                <option value="{{ $brand->id }}"
                                                    @if ($product->brand->id == $brand->id) selected @endif>{{ $brand->name }}
                                                </option>
                                            @endforeach
                                        </select>
                                        @error('brand')
                                            <span class="invalid-feedback">
                                                {{ $message }}
                                            </span>
                                        @enderror
                                    </div>
                                    <div class="mb-3">
                                        <label for="" class="form-label">Category</label>
                                        <select class="form-control @error('category') is-invalid @enderror"
                                            name="category_id" id="category" aria-describedby="helpId"
                                            placeholder="Please enter a category*">
                                            @foreach ($categories as $category)
                                                <option value="{{ $category->id }}"
                                                    @if ($product->category->id == $category->id) selected @endif>{{ $category->name }}
                                                </option>
                                            @endforeach
                                        </select>
                                        @error('brand')
                                            <span class="invalid-feedback">
                                                {{ $message }}
                                            </span>
                                        @enderror
                                    </div>
                                    <div class="mb-3">
                                        <label for="" class="form-label">Description</label>
                                        <textarea class="form-control @error('description') is-invalid @enderror" name="description" id="description"
                                            aria-describedby="helpId" placeholder="Please enter a description*">{{ old('description', $product->description) }}</textarea>
                                        @error('description')
                                            <span class="invalid-feedback">
                                                {{ $message }}
                                            </span>
                                        @enderror
                                    </div>
                                    <div class="mb-3">
                                        <label for="" class="form-label">Colors</label>
                                        <select multiple class="form-select form-select-sm" name="color_id[]"
                                            id="color_id">
                                            @foreach ($colors as $color)
                                                <option value="{{ $color->id }}"
                                                    @if ($product->colors->contains($color->id)) selected @endif>{{ $color->name }}
                                                </option>
                                            @endforeach
                                        </select>
                                    </div>
                                    <div class="mb-3">
                                        <label for="" class="form-label">Sizes</label>
                                        <select multiple class="form-select form-select-sm" name="size_id[]" id="size_id">
                                            @foreach ($sizes as $size)
                                                <option value="{{ $size->id }}"
                                                    @if ($product->sizes->contains($size->id)) selected @endif>{{ $size->name }}
                                                </option>
                                            @endforeach
                                        </select>
                                    </div>
                                    <div class="mb-3">
                                        <label for="" class="form-label">Thumbnail</label>
                                        <input type="file" class="form-control @error('thumbnail') is-invalid @enderror"
                                            name="thumbnail" id="Thumbnail" placeholder="Thumbnail"
                                            aria-describedby="fileHelpId" />
                                        @error('thumbnail')
                                            <span class="invalid-feedback">
                                                {{ $message }}
                                            </span>
                                        @enderror
                                    </div>

                                    <div class="mb-3 text-end">
                                        <button class="btn btn-sm btn-success" type="submit">
                                            <i class="bi bi-arrow-clockwise"></i> Update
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
