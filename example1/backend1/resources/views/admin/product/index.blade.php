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
                            <div class="col-md-12">
                                <div class="card-header">
                                    <h3>Product</h3>
                                </div>
                                <div class="card-body">
                                    <div class="table-responsive">
                                        <table class="table table-bordered table-hover">
                                            <thead>
                                                <tr>
                                                    <th class="text-end" colspan="10">
                                                        <a href="{{ route('admin.product.create') }}"
                                                            class="btn btn-success btn-sm">
                                                            <i class="bi bi-plus"></i> Add
                                                        </a>
                                                    </th>
                                                </tr>
                                                <tr>
                                                    <td>*</td>
                                                    <td>Id</td>
                                                    <td>Slug</td>
                                                    <td>Name</td>
                                                    <td>Category</td>
                                                    <td>Colors</td>
                                                    <td>Sizes</td>
                                                    <td>Price</td>
                                                    <td>Edit</td>
                                                    <td>Delete</td>
                                                </tr>
                                            </thead>
                                            <tbody>
                                                @foreach ($products as $product)
                                                    <tr>
                                                        <td>
                                                            <img src="{{ asset($product->thumbnail) }}" width="60">
                                                        </td>
                                                        <td>{{ $product->id }}</td>
                                                        <td>{{ $product->slug }}</td>
                                                        <td>{{ $product->name }}</td>
                                                        <td>{{ $product->category->name }}</td>
                                                        <td>
                                                            @foreach ($product->colors as $color)
                                                                <div
                                                                    style="width:30px;height:30px;border-radius:30px;background-color:{{ $color->name }};display:inline-block;margin-right:10px">
                                                                </div>
                                                            @endforeach
                                                        </td>
                                                        <td>
                                                            @foreach ($product->sizes as $size)
                                                                <span
                                                                    class="badge bg-info text-black">{{ $size->name }}</span>
                                                            @endforeach
                                                        </td>
                                                        <td>{{ $product->price }}</td>
                                                        <td>
                                                            <a href="{{ route('admin.product.edit', $product->slug) }}"
                                                                class="btn btn-warning btn-sm">
                                                                <i class="bi bi-pencil"></i>
                                                            </a>
                                                        </td>
                                                        <td>
                                                            <button onclick="deleteItem({{ $product->id }}) "
                                                                class="btn btn-danger btn-sm">
                                                                <i class="bi bi-trash"></i>
                                                            </button>
                                                            <form id="{{ $product->id }}"
                                                                action="{{ route('admin.product.destroy', $product->slug) }}"
                                                                method="POST">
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
