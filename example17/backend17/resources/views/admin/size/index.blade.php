    @extends('layouts.adminlayout')
    @section('title')
        Sizes
    @endsection
    @section('content')
        <main class="p-4">
            <div class="container-fluid">
                <div class="row">
                    <div class="col-md-12 mb-4">
                        <div class="card border p-3">
                            <div class="card-header">
                                <h3>Sizes</h3>
                            </div>
                            <div class="card-body">
                                <div class="col-md-4">
                                    <div class="table-responsive">
                                        <table class="table table-bordered table-hover">
                                            <thead>
                                                <tr>
                                                    <th colspan="5" class="text-end">
                                                        <a href="{{ route('admin.size.create') }}">
                                                            <button class="btn btn-sm btn-success">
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
                                                @foreach ($sizes as $size)
                                                    <tr>
                                                        <td>{{ $size->id }}</td>
                                                        <td>{{ $size->slug }}</td>
                                                        <td>{{ $size->name }}</td>
                                                        <td>
                                                            <a href="{{ route('admin.size.edit', $size->slug) }}">
                                                                <button class="btn btn-sm btn-warning">
                                                                    <i class="bi bi-pencil"></i>
                                                                </button>
                                                            </a>
                                                        </td>
                                                        <td>
                                                            <a href="#" class="btn btn-sm btn-danger"
                                                                onclick="deleteItem({{ $size->id }})">
                                                                <i class="bi bi-trash"></i>
                                                            </a>

                                                            <form id="{{ $size->id }}"
                                                                action="{{ route('admin.size.destroy', $size->slug) }}"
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
