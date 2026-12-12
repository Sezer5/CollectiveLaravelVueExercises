    @extends('layouts.adminlayout')
    @section('title')
        Product
    @endsection
    @section('content')
        <main class="p-4">
            <div class="container-fluid">
                <div class="row">
                    <div class="col-md-12 mb-4">
                        <div class="card p-3">
                            <div class="col-md-6 border">
                                <div class="card-header">
                                    <h3>Product</h3>
                                </div>
                                <div class="card-body">
                                    <form action="{{ route('admin.product.update', $product->slug) }}" method="post"
                                        enctype="multipart/form-data">
                                        @csrf
                                        @method('PUT')
                                        <div class="mb-3">
                                            <label for="" class="form-label">Name</label>
                                            <input type="text" class="form-control @error('name') is-invalid @enderror"
                                                name="name" id="name" aria-describedby="helpId"
                                                placeholder="Please enter a name*"
                                                value="{{ old('name', $product->name) }}" />
                                            @error('name')
                                                <span class="invalid-feedback">{{ $message }}</span>
                                            @enderror
                                        </div>
                                        <div class="mb-3">
                                            <label for="" class="form-label">Quantity</label>
                                            <input type="number"
                                                class="form-control @error('quantity') is-invalid @enderror" name="quantity"
                                                id="quantity" aria-describedby="helpId"
                                                placeholder="Please enter a quantity*"
                                                value="{{ old('quantity', $product->quantity) }}" />
                                            @error('quantity')
                                                <span class="invalid-feedback">{{ $message }}</span>
                                            @enderror
                                        </div>
                                        <div class="mb-3">
                                            <label for="" class="form-label">Price</label>
                                            <input type="text" class="form-control @error('price') is-invalid @enderror"
                                                name="price" id="price" aria-describedby="helpId"
                                                placeholder="Please enter a price*"
                                                value="{{ old('price', $product->price) }}" />
                                            @error('price')
                                                <span class="invalid-feedback">{{ $message }}</span>
                                            @enderror
                                        </div>
                                        <div class="mb-3">
                                            <label for="" class="form-label">Description</label>
                                            <textarea type="text" class="form-control @error('description') is-invalid @enderror" name="description"
                                                id="description" aria-describedby="helpId" placeholder="Please enter a description*">{{ $product->description }}</textarea>
                                            @error('description')
                                                <span class="invalid-feedback">{{ $message }}</span>
                                            @enderror
                                        </div>
                                        <div class="mb-3">
                                            <label for="" class="form-label">Brands</label>
                                            <select class="form-select form-select-sm" name="brand_id" id="brand_id">
                                                @foreach ($brands as $brand)
                                                    <option value="{{ $brand->id }}"
                                                        @if ($product->brand_id == $brand->id) selected @endif>
                                                        {{ $brand->name }}</option>
                                                @endforeach
                                            </select>
                                            @error('brand_id')
                                                <span class="invalid-feedback">{{ $message }}</span>
                                            @enderror
                                        </div>
                                        <div class="mb-3">
                                            <label for="" class="form-label">Categories</label>
                                            <select class="form-select form-select-sm" name="category_id" id="category_id">
                                                @foreach ($categories as $category)
                                                    <option value="{{ $category->id }}"
                                                        @if ($product->category_id == $category->id) selected @endif>
                                                        {{ $category->name }}</option>
                                                @endforeach
                                            </select>
                                            @error('category_id')
                                                <span class="invalid-feedback">{{ $message }}</span>
                                            @enderror
                                        </div>
                                        <div class="mb-3">
                                            <label for="" class="form-label">Colors</label>
                                            <select multiple class="form-select form-select-sm" name="color_id[]"
                                                id="color_id">
                                                @foreach ($colors as $color)
                                                    <option value="{{ $color->id }}"
                                                        @if ($product->colors->contains($color->id)) selected @endif>
                                                        {{ $color->name }}</option>
                                                @endforeach

                                            </select>
                                        </div>
                                        <div class="mb-3">
                                            <label for="" class="form-label">Sizes</label>
                                            <select multiple class="form-select form-select-sm" name="size_id[]"
                                                id="size_id">
                                                @foreach ($sizes as $size)
                                                    <option value="{{ $size->id }}"
                                                        @if ($product->sizes->contains($size->id)) selected @endif>
                                                        {{ $size->name }}</option>
                                                @endforeach

                                            </select>
                                        </div>
                                        <div class="mb-3">
                                            <label for="" class="form-label">Thumbnail</label>
                                            <input type="file"
                                                class="form-control @error('thumbnail') is-invalid @enderror"
                                                name="thumbnail" id="thumbnail" aria-describedby="helpId"
                                                placeholder="Please enter a thumbnail*" value="{{ old('thumbnail') }}" />
                                            @error('thumbnail')
                                                <span class="invalid-feedback">{{ $message }}</span>
                                            @enderror
                                        </div>

                                        <div class="mb-3 text-end">
                                            <button class="btn btn-sm btn-success" type="submit">
                                                <i class="bi bi-upload"></i> Update
                                            </button>
                                        </div>
                                    </form>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </main>
    @endsection
