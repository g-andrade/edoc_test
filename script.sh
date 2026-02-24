#!/usr/bin/env bash

set -eux

INSTALL_PATH="$HOME/tmp/temporary_otp_install"
[[ -d "$INSTALL_PATH" ]] && rm -rf "$INSTALL_PATH"
mkdir -p "$INSTALL_PATH"
pushd "$HOME/code/forks/otp"
./configure --prefix="$INSTALL_PATH" --without-javac
make -j$(nproc)
make -j$(nproc) install
popd

[[ -d "_build" ]] && rm -rf _build;
[[ -d "doc" ]] && rm -rf doc;

REBAR_PATH="$HOME/tmp/old_rebar"

PATH="$INSTALL_PATH/bin:$REBAR_PATH:$PATH" rebar3 --version

PATH="$INSTALL_PATH/bin:$REBAR_PATH:$PATH" rebar3 ex_doc;

grep --color -C5 "private_type" doc/edoc_test.html
