# ProjectRoot

A package for Julia that provides easy file-referencing for project-oriented
workflows.

## Installation

You can install the package using the Julia package manager:

```julia
]add ProjectRoot
```

Alternatively, you can also install the latest development version of the
package from the source code on GitHub by calling

```julia
using Pkg
Pkg.add(url = "https://github.com/jolars/ProjectRoot.jl")
```

## Getting Started

The package provides a single macro, `@projectroot`, that can be used to
reference files in your project. The idea is to in some file `A.jl` be able to
reference another file `B.jl` somewhere else in your project without having to
care where file `A.jl` is or need to update the reference if you move `A.jl`
somewhere else.

Take this example project:

```tree
MyProject
├── scripts
│   └── A.jl
├── src
│   └── B.jl
└── Project.toml
```

If you want to include `B.jl` from `A.jl`, all you need to do is this:

```julia
include(@projectroot("src", "B.jl"))
```

Now, calling `A.jl` from anywhere in your project will work as expected. And if
you move `A.jl` to another folder, say `scripts/subfolder`, the import will
still work.

The same reference works if you load `A.jl` from the REPL.

## How Does it Work?

The `@projectroot` macro searches the starting directory and its ancestors for
one of the following:

1. A `.projectroot` file
2. A `Project.toml` file
3. A `JuliaProject.toml` file
4. A `Manifest.toml` file
5. A `.git` directory or file, as used in Git worktrees and submodules
6. A `.svn` folder

The `.projectroot` file is just a file that allows you to manually specify the
root of your project and its contents will be ignored.

Calls in a source file start in that file's directory. Calls typed directly
into the REPL or passed to `julia -e` start in the current working directory
(`pwd()`). The macro uses the nearest directory with a marker. If it finds no
marker, it uses the starting directory.

!!! note "Differences from the R Package here"
    There is a slight difference in behavior with respect to the R package
    [here](https://here.r-lib.org/) when `@projectroot` is used in a script.
    **ProjectRoot** will start its search from the directory of the file
    within which the macro is located, but **here** will instead start its
    search from the current working directory (of the shell through which the
    script is invoked).

## Acknowledgments

This package is inspired by similar packages for other languages, such as the R
package [here](https://here.r-lib.org/) and the Python package
[pyprojroot](https://pypi.org/project/pyprojroot/).

The logo is a modified version of an
[image by macrovector on Freepik](https://www.freepik.com/free-vector/old-dark-trees-with-roots-dead-forest-trees-black-silhouette-dead-tree-illustration_13422920.htm#query=roots&position=1&from_view=keyword&track=sph&uuid=3396f5e2-c3d2-416a-bc83-c88226ba85a7).

## Alternatives

The excellent [DrWatson.jl](https://github.com/JuliaDynamics/DrWatson.jl)
package provides the same functionality as **ProjectRoot** but also much more.
The motivation for this package was to provide a simpler alternative for those
who do not need all the bells and whistles.
