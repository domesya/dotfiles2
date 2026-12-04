#!/bin/sh

export PATH="$PATH:${HOME}/.local/bin"


# Pass grim capture through slurp region selection into satty
grim - | satty --filename -
