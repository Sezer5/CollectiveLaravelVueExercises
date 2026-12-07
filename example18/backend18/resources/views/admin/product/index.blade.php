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
                            <h3>Products</h3>
                        </div>
                        <div class="card-body">
                            <div class="col-md-12">
                                <div class="table-responsive">
                                    <table class="table table-bordered table-hover">
                                        <thead>
                                            <tr>
                                                <th colspan="9" class="text-end">
                                                    <a href="{{ route('admin.product.create') }}">
                                                        <button class="btn btn-sm btn-success">
                                                            <i class="bi bi-plus"></i> Add
                                                        </button>
                                                    </a>
                                                </th>
                                            </tr>
                                            <tr>
                                                <th>*</th>
                                                <th>Id</th>
                                                <th>Slug</th>
                                                <th>Name</th>
                                                <th>Category</th>
                                                <th>Brand</th>
                                                <th>Sizes</th>
                                                <th>Colors</th>
                                                <th>Edit</th>
                                                <th>Delete</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            @foreach ($products as $product)
                                                <tr>
                                                    <td><img src="{{ asset($product->thumbnail) }}" width="30"></td>
                                                    <td>{{ $product->id }}</td>
                                                    <td>{{ $product->slug }}</td>
                                                    <td>{{ $product->name }}</td>
                                                    <td>{{ $product->category->name }}</td>
                                                    <td>{{ $product->brand->name }}</td>
                                                    <td>
                                                        @foreach ($product->sizes as $size)
                                                            <span class="badge bg-dark">{{ $size->name }}</span>
                                                        @endforeach
                                                    </td>
                                                    <td>
                                                        @foreach ($product->colors as $color)
                                                            <span class="badge bg-primary">{{ $color->name }}</span>
                                                        @endforeach
                                                    </td>
                                                    <td>
                                                        <a href="{{ route('admin.product.edit', $product->slug) }}">
                                                            <button class="btn btn-warning btn-sm">
                                                                <i class="bi bi-pencil"></i>
                                                            </button>
                                                        </a>
                                                    </td>
                                                    <td>
                                                        <a href="#" onclick="deleteItem({{ $product->id }})">
                                                            <button class="btn btn-danger btn-sm">
                                                                <i class="bi bi-trash"></i>
                                                            </button>
                                                        </a>

                                                        <form id="{{ $product->id }}"
                                                            action="{{ route('admin.product.destroy', $product->slug) }}"
                                                            method="post">
                                                            @csrf
                                                            @method('DELETE')
                                                        </form>
                                                    </td>
                                                </tr>
                                            @endforeach
                                        </tbody>
                                    </table>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </main>
    @endsection
