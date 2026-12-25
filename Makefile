.PHONY: build test lint fmt fmt-check check ci-tools release-patch release-minor release-major

build:
	cargo build

test:
	cargo nextest run

lint:
	cargo clippy --all-targets -- -D warnings

fmt:
	cargo fmt

fmt-check:
	cargo fmt --check

check: fmt-check lint test

# Install the Rust toolchain and the pinned test runner on a bare runner.
ci-tools:
	rustup toolchain install
	cargo install cargo-nextest --version 0.9.143 --locked

release-patch:
	vership bump patch

release-minor:
	vership bump minor

release-major:
	vership bump major
