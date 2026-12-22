default:
    @just --list

build:
    cargo build --locked

run *args:
    cargo run -- {{args}}

test:
    cargo test --locked

fmt:
    cargo fmt --all

fmt-check:
    cargo fmt --all -- --check

clippy:
    cargo clippy --all-targets --locked -- -D warnings

audit:
    cargo audit --color never --quiet -D warnings

check: fmt-check clippy test

clean:
    cargo clean
