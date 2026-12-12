# penguin-bot

A UCI-compatible chess engine written in C++20. It uses bitboards for move
generation, alpha-beta negamax search with move ordering, piece-square tables,
and basic UCI protocol support.

## Project structure

```
penguin-bot/
├── CMakeLists.txt     # Canonical build system
├── Makefile           # Lightweight alternative build
├── README.md
├── include/           # Public headers
│   ├── Board.hpp
│   ├── CastlingRights.hpp
│   ├── Engine.hpp
│   ├── EngineFactory.hpp
│   ├── Evaluate.h
│   ├── Fen.hpp
│   ├── Move.hpp
│   ├── MoveGenerator.h
│   ├── Piece.hpp
│   ├── PrincipalVariation.hpp
│   ├── Square.hpp
│   ├── TimeInfo.hpp
│   └── Uci.hpp
├── src/               # Implementation sources
│   ├── Board.cpp
│   ├── CastlingRights.cpp
│   ├── Engine.cpp
│   ├── EngineFactory.cpp
│   ├── Evaluate.cpp
│   ├── Fen.cpp
│   ├── Main.cpp
│   ├── Move.cpp
│   ├── MoveGenerator.cpp
│   ├── Piece.cpp
│   ├── PrincipalVariation.cpp
│   ├── Square.cpp
│   └── Uci.cpp
├── Tests/             # Catch2 test suite (submodule required)
│   └── Catch2/        # git submodule (not checked out by default)
├── build/             # Build output (gitignored)
├── lichess_db_puzzle.csv*   # Puzzle database (not included in repo)
├── penguin            # Built engine binary (gitignored)
└── uci-log.txt        # UCI session log
```

## Features

- Bitboard-based move generation (sliding pieces, knights, kings, pawns)
- Castling and en passant handling
- Pawn promotion (all four piece types)
- FEN parsing (`position fen ...` / `position startpos`)
- Alpha-beta negamax search with iterative deepening
- Move ordering by capture score (MVV/LVA-style)
- Piece-square table evaluation
- UCI protocol (`uci`, `isready`, `ucinewgame`, `position`, `go`, `quit`)

## Build

### With CMake (recommended)

```bash
cmake -S . -B build -DCMAKE_BUILD_TYPE=Release
cmake --build build -j
```

The engine binary is produced at `build/penguin`.

### With the Makefile

```bash
make
make run          # build and run in UCI mode
make clean
```

The engine binary is produced at `./penguin`.

### Tests

The Catch2 test suite lives under `Tests/`. It requires the `Catch2` git
submodule:

```bash
git submodule update --init --recursive
cmake -S . -B build -DCMAKE_BUILD_TYPE=Debug
cmake --build build --target tests
./build/tests
```

## Usage

### UCI mode (default)

Run the engine and speak UCI over stdin/stdout:

```bash
./penguin
```

Example session:

```
uci
id name penguin 19.8.4
id author c0mplex
uciok
position startpos
go wtime 1000 btime 1000
info score cp -300 pv e2e4
bestmove e2e4
quit
```

### Single-position analysis (command line)

Pass a FEN string to analyse one position and print the best line:

```bash
./penguin "rnbqkbnr/pppppppp/8/8/8/8/PPPPPPPP/RNBQKBNR w KQkq - 0 1"
PV: e2e4
```

### Supported UCI commands

| Command | Meaning |
|---------|---------|
| `uci` | Identify engine and advertise options |
| `isready` | Synchronisation (`readyok`) |
| `ucinewgame` | Start a new game |
| `position fen <fen>` / `position startpos [moves ...]` | Set up a position |
| `go [wtime X] [btime X] [winc X] [binc X] [movestogo X]` | Search and return `bestmove` |
| `quit` | Exit the engine |

## Requirements

- C++20-compatible compiler (g++, clang, MSVC)
- CMake 3.16+ (optional; the Makefile works standalone)

## License

Not specified. Check the repository for licensing details.