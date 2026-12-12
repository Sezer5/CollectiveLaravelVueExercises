    @extends('layouts.adminlayout')
    @section('title')
        Brand
    @endsection
    @section('content')
        <main class="p-4">
            <div class="container-fluid">
                <div class="row">
                    <div class="col-md-12 mb-4">
                        <div class="card p-3">
                            <div class="col-md-6 border">
                                <div class="card-header">
                                    <h3>Brands</h3>
                                </div>
                                <div class="card-body">
                                    <div class="table-responsive">
                                        <table class="table table-bordered table-hover">
                                            <thead>
                                                <tr>
                                                    <th colspan="5" class="text-end">
                                                        <a href="{{ route('admin.brand.create') }}">
                                                            <button class="btn btn-success btn-sm">
                                                                <i class="bi bi-plus"></i> Add
                                                            </button>
                                                        </a>
                                                    </th>
                                                </tr>
                                                <tr>
                                                    <th>Id</th>
                                                    <th>Slug</th>
                                                    <th>Name</th>
                                                    <th>Edit</th>
                                                    <th>Delete</th>
                                                </tr>
                                            </thead>
                                            <tbody>
                                                @foreach ($brands as $brand)
                                                    <tr>
                                                        <td>{{ $brand->id }}</td>
                                                        <td>{{ $brand->slug }}</td>
                                                        <td>{{ $brand->name }}</td>
                                                        <td>
                                                            <a href="{{ route('admin.brand.edit', $brand->slug) }}"
                                                                class="btn btn-warning btn-sm"><i
                                                                    class="bi bi-pencil"></i></a>
                                                        </td>
                                                        <td>
                                                            <a href="#" class="btn btn-danger btn-sm"
                                                                onclick="deleteItem({{ $brand->id }})">
                                                                <i class="bi bi-trash"></i>
                                                            </a>
                                                            <form id="{{ $brand->id }}"
                                                                action="{{ route('admin.brand.destroy', $brand->slug) }}"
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
