# Learning Julia

A small sandbox for trying out [Julia](https://julialang.org).

## Setup

Julia is installed with [Juliaup](https://github.com/JuliaLang/juliaup), the official version manager:

```bash
./setup.sh          # install Juliaup + latest stable Julia
./setup.sh --lts    # also install the Long-Term Support release
source ~/.bashrc    # or open a new terminal
julia --version
```

Everything goes in your home directory: `~/.juliaup/bin` holds the launcher, and `~/.julia` holds the Julia versions and packages. To remove it all, run `juliaup self uninstall`, then delete `~/.julia`.

## Hello, world

### In the REPL

Run `julia`, then type:

```julia
julia> println("Hello, world!")
Hello, world!
```

### As a script

Save this as `hello.jl`:

```julia
# hello.jl
function greet(name::String)
    return "Hello, $(name)!"    # $(...) interpolates a value into a string
end

println(greet("world"))

# Julia functions work on whole collections with "dot" broadcasting
names = ["Julia", "Ada", "Grace"]
println.(greet.(names))
```

Run it:

```bash
julia hello.jl
```

Output:

```
Hello, world!
Hello, Julia!
Hello, Ada!
Hello, Grace!
```

### As a one-liner

```bash
julia -e 'println("Hello, world!")'
```

## REPL modes

Press these keys at the `julia>` prompt to switch modes. Backspace takes you back.

| Key | Mode | Example |
|-----|------|---------|
| `]` | Package manager | `add Example`, `status` |
| `?` | Help | `?println` |
| `;` | Shell | `ls` |

Press `Ctrl-D` or type `exit()` to quit.

## Next steps

- Docs: <https://docs.julialang.org>
- Learning resources: <https://julialang.org/learning/>
- Editor: VS Code with the [Julia extension](https://www.julia-vscode.org)
- Install [Revise.jl](https://timholy.github.io/Revise.jl/stable/) so code changes reload without restarting Julia: `julia -e 'using Pkg; Pkg.add("Revise")'`
