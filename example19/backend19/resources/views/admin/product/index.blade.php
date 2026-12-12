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
                            <div class="col-md-12 border">
                                <div class="card-header">
                                    <h3>Products</h3>
                                </div>
                                <div class="card-body">
                                    <div class="table-responsive">
                                        <table class="table table-bordered table-hover">
                                            <thead>
                                                <tr>
                                                    <th colspan="10" class="text-end">
                                                        <a href="{{ route('admin.product.create') }}">
                                                            <button class="btn btn-success btn-sm">
                                                                <i class="bi bi-plus"></i> Add
                                                            </button>
                                                        </a>
                                                    </th>
                                                </tr>
                                                <tr>
                                                    <th>*</th>
                                                    <th>Id</th>
                                                    <th>Slug</th>
                                                    <th>Category</th>
                                                    <th>Brand</th>
                                                    <th>Colors</th>
                                                    <th>Sizes</th>
                                                    <th>Name</th>
                                                    <th>Edit</th>
                                                    <th>Delete</th>
                                                </tr>
                                            </thead>
                                            <tbody>
                                                @foreach ($products as $product)
                                                    <tr>
                                                        <td><img src="{{ asset($product->thumbnail) }}" width="60"></td>
                                                        <td>{{ $product->id }}</td>
                                                        <td>{{ $product->slug }}</td>
                                                        <td>{{ $product->category->name }}</td>
                                                        <td>{{ $product->brand->name }}</td>
                                                        <td>
                                                            @foreach ($product->colors as $color)
                                                                <div
                                                                    style="background-color:{{ $color->name }};width:20px;height:20px;margin-right:3px;border-radius:20px;display:inline-block">
                                                                </div>
                                                            @endforeach
                                                        </td>
                                                        <td>
                                                            @foreach ($product->sizes as $size)
                                                                <span
                                                                    class="badge bg-info text-black">{{ $size->name }}</span>
                                                            @endforeach
                                                        </td>
                                                        <td>{{ $product->name }}</td>
                                                        <td>
                                                            <a href="{{ route('admin.product.edit', $product->slug) }}"
                                                                class="btn btn-warning btn-sm"><i
                                                                    class="bi bi-pencil"></i></a>
                                                        </td>
                                                        <td>
                                                            <a href="#" class="btn btn-danger btn-sm"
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
