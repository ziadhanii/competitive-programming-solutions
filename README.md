# Competitive Programming Solutions

My solutions to competitive programming problems, in C#. One small console project per problem: the problem's code lives in `Program.cs`, and the project file is what makes it runnable on its own.

## What is here

| Source | Problem | Folder |
| --- | --- | --- |
| Codeforces | A - Say Hello | [`Codeforces/A_Say Hello`](Codeforces/A_Say%20Hello) |
| Codeforces | B - Basic Data Types | [`Codeforces/B _Basic Data Types`](Codeforces/B%20_Basic%20Data%20Types) |
| Codeforces | C - Simple Calculator | [`Codeforces/C_Simple%20Calculator`](Codeforces/C_Simple%20Calculator) |
| LeetCode | 66 - Plus One | [`LeetCode/Arrays/Plus One`](LeetCode/Arrays/Plus%20One) |

Two solution files group the Codeforces sheet and the LeetCode folder, so you can build or open a whole group at once:

```
Codeforces/Sheet#1.slnx
LeetCode/Arrays/Plus One.slnx
```

## Run a solution

The Codeforces problems read their input from standard input, the way the judge feeds it, so pipe it in:

```bash
dotnet run --project "Codeforces/C_Simple Calculator/C_Simple Calculator.csproj"
# then type: 4 6
```

The LeetCode ones run a fixed example in `Main` and print the result:

```bash
dotnet run --project "LeetCode/Arrays/Plus One/Plus One.csproj"
```

Build everything in a group with its solution file:

```bash
dotnet build "Codeforces/Sheet#1.slnx"
```

## Run one in Docker

Each solution can be built into its own small image; nothing is installed on the host but Docker. Pick the project with a build argument:

```bash
docker build --build-arg PROJECT="Codeforces/A_Say Hello/A_Say Hello.csproj" -t cp-solution .
echo "Ziad" | docker run --rm -i cp-solution
```

Or through compose, which keeps stdin attached for the interactive problems:

```bash
PROBLEM="LeetCode/Arrays/Plus One/Plus One.csproj" docker compose run --rm solution
```

There is no `docker compose up` here: a solution is one program with nothing behind it, so there are no services to start.

## Built with

C# on .NET, one console project per problem, plain `dotnet` with no packages.

## Adding a problem

Create a folder next to the others, add a console project (`dotnet new console`), put the solution in `Program.cs`, and add the project to the group's solution file. Then add a row to the table above.
