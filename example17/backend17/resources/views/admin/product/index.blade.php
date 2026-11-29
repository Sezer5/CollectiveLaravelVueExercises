    @extends('layouts.adminlayout')
    @section('title')
        Products
    @endsection
    @section('content')
        <main class="p-4">
            <div class="container-fluid">
                <div class="row">
                    <div class="col-md-12 mb-4">
                        <div class="card border p-3">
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
                                                    <th>Thumbnail</th>
                                                    <th>Id</th>
                                                    <th>Slug</th>
                                                    <th>Name</th>
                                                    <th>Category</th>
                                                    <th>Colors</th>
                                                    <th>Sizes</th>
                                                    <th>Edit</th>
                                                    <th>Delete</th>
                                                </tr>
                                            </thead>
                                            <tbody>
                                                @foreach ($products as $product)
                                                    <tr>
                                                        <td><img src="{{ asset($product->thumbnail) }}" width="60">
                                                        </td>
                                                        <td>{{ $product->id }}</td>
                                                        <td>{{ $product->slug }}</td>
                                                        <td>{{ $product->name }}</td>
                                                        <td>{{ $product->category->name }}</td>
                                                        <td>
                                                            @foreach ($product->colors as $color)
                                                                {{ $color->name }}
                                                            @endforeach
                                                        </td>
                                                        <td>
                                                            @foreach ($product->sizes as $size)
                                                                {{ $size->name }}
                                                            @endforeach
                                                        </td>
                                                        <td>
                                                            <a href="{{ route('admin.product.edit', $product->slug) }}">
                                                                <button class="btn btn-sm btn-warning">
                                                                    <i class="bi bi-pencil"></i>
                                                                </button>
                                                            </a>
                                                        </td>
                                                        <td>
                                                            <a href="#" class="btn btn-sm btn-danger"
                                                                onclick="deleteItem({{ $product->id }})">
                                                                <i class="bi bi-trash"></i>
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
            </div>
        </main>
    @endsection
