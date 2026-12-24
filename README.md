# Base Blood

Base, live, as blue liquid. Each drop is one real transaction. USDC and ETH flow into the big drop, which shows how much was sent in the last minute. Everything else falls into the pool. The liquid is written in [Blood](https://github.com/anomalyco/blood) and compiled to WebAssembly.

- Click a drop to see its transaction. Falling drops slow down under the pointer
- Point at the big drop to see what flowed in, and click it to burst it
- Drag through the pool to push the liquid, or hold to gather it
- Bigger amounts make bigger drops. ETH is pale and new contracts are white

## Files

- `index.html`: the whole page in one file, made by the build
- `main.blood`: the liquid
- `main_tests.blood`: random tests, run with `blood test --seeds 1000`
- `web/page.html`: the page, the live feed and the lighting
- `web/build.sh`: builds `index.html`. It needs Blood 0.0.22, Clang and Node

## Good to know

The feed comes from public Base nodes, called from your own browser. The page only reads public data and has no wallet.

A failed transaction still falls as a drop, and a USDC amount is the largest single transfer in its transaction. The total counts only that largest transfer, so it is a floor and not an exact figure. The free nodes may slow down a browser that asks too often.

This is an unofficial project. It isn't made or endorsed by Base or Coinbase. The Base logo comes from [Base's brand kit](https://github.com/base/brand-kit) and belongs to them.
