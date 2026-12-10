using ProjectRoot
using Test

@testset "ProjectRoot.jl" begin
    project_root = @projectroot()

    @test endswith(project_root, "ProjectRoot") || endswith(project_root, "ProjectRoot.jl")

    @testset "Search starting directory" begin
        mktempdir() do dir
            scripts = mkpath(joinpath(dir, "project", "scripts"))
            project = dirname(scripts)
            touch(joinpath(dir, ".projectroot"))
            touch(joinpath(project, ".projectroot"))
            script = joinpath(scripts, "script.jl")
            write(script, "using ProjectRoot; print(@projectroot())")

            environment = dirname(Base.active_project())
            julia = Cmd(`$(Base.julia_cmd()) --startup-file=no --project=$environment`; dir = dir)
            @test read(`$julia $script`, String) == project

            repl = `$julia -i --banner=no --color=no --history-file=no`
            include_input = IOBuffer("include($(repr(script))); exit()\n")
            @test read(pipeline(repl; stdin = include_input), String) == project

            command = "root() = @projectroot(); cd($(repr(scripts))); print(root())"
            repl_input = IOBuffer("using ProjectRoot\n$command; exit()\n")
            @test read(pipeline(repl; stdin = repl_input), String) == project

            eval_command = "using ProjectRoot; $command"
            @test read(`$julia -e $eval_command`, String) == project
        end
    end

    # Check that the macro works with expressions
    a = @projectroot("dirfile")
    b = @projectroot("dir" * "file")
    @test a == b

    # Check that string interpolation works
    file = "plot.png"
    c = @projectroot("plot.png")
    d = @projectroot("$(file)")
    @test c == d
end

include(@projectroot("test", "aqua.jl"))
