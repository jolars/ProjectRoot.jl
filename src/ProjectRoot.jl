"""
    module ProjectRoot

This module provides a macro to build paths relative to the root directory of
the project.
"""
module ProjectRoot

function find_root(dir::String)
    file_markers = (".projectroot", "Project.toml", "JuliaProject.toml", "Manifest.toml", ".git")
    directory_markers = (".git", ".svn")

    base_dir = dir

    while true
        prev_dir = dir

        for marker in file_markers
            if isfile(joinpath(dir, marker))
                return dir
            end
        end
        for marker in directory_markers
            if isdir(joinpath(dir, marker))
                return dir
            end
        end

        # Go to parent directory
        dir = dirname(dir)

        if dir == prev_dir
            # Cannot go up any further; must be file system root. Return the base directory
            return base_dir
        end
    end
end

"""
    @projectroot(args...)

This macro returns a path relative to the root directory of the project.

```julia
using ProjectRoot

@projectroot("dir", "file")
```

In a source file, the search starts in that file's directory, including when
you load the file from the REPL. Calls typed directly into the REPL or passed
to `julia -e` start the search from the current working directory.
"""
macro projectroot(args::Union{AbstractString, Expr, Symbol}...)
    path_segments = map(esc, args)
    source_file = __source__.file
    source_dir = source_file === nothing ? "" : dirname(String(source_file))
    if isempty(source_dir)
        return :(joinpath(find_root(pwd()), $(path_segments...)))
    end

    base_dir = find_root(abspath(source_dir))
    return :(joinpath($base_dir, $(path_segments...)))
end

export @projectroot

end
