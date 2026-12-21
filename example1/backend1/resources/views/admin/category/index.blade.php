    @extends('layouts.adminlayout')
    @section('title')
        Category
    @endsection
    @section('content')
        <main class="p-4">
            <div class="container-fluid">
                <div class="row">
                    <div class="col-md-12 mb-4">
                        <div class="card p-3">
                            <div class="col-md-4">
                                <div class="card-header">
                                    <h3>Category</h3>
                                </div>
                                <div class="card-body">
                                    <div class="table-responsive">
                                        <table class="table table-bordered table-hover">
                                            <thead>
                                                <tr>
                                                    <th class="text-end" colspan="5">
                                                        <a href="{{ route('admin.category.create') }}"
                                                            class="btn btn-success btn-sm">
                                                            <i class="bi bi-plus"></i> Add
                                                        </a>
                                                    </th>
                                                </tr>
                                                <tr>
                                                    <td>Id</td>
                                                    <td>Slug</td>
                                                    <td>Name</td>
                                                    <td>Edit</td>
                                                    <td>Delete</td>
                                                </tr>
                                            </thead>
                                            <tbody>
                                                @foreach ($categories as $category)
                                                    <tr>
                                                        <td>{{ $category->id }}</td>
                                                        <td>{{ $category->slug }}</td>
                                                        <td>{{ $category->name }}</td>
                                                        <td>
                                                            <a href="{{ route('admin.category.edit', $category->slug) }}"
                                                                class="btn btn-warning btn-sm">
                                                                <i class="bi bi-pencil"></i>
                                                            </a>
                                                        </td>
                                                        <td>
                                                            <button onclick="deleteItem({{ $category->id }}) "
                                                                class="btn btn-danger btn-sm">
                                                                <i class="bi bi-trash"></i>
                                                            </button>
                                                            <form id="{{ $category->id }}"
                                                                action="{{ route('admin.category.destroy', $category->slug) }}"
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
