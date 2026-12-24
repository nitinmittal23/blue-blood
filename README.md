# Blue blood

Live transactions on Base, falling as thick blue drops into a pool you can stir. The liquid is written in [Blood](https://github.com/anomalyco/blood) and compiled to WebAssembly.

- Move the pointer to push the liquid, hold to gather it, and click a drop to see its transaction
- Click the big drop to burst it
- Bigger amounts make bigger drops. ETH is pale and new contracts are white

## Files

- `index.html`: the whole page in one file, made by the build
- `main.blood`: the liquid
- `main_tests.blood`: random tests, run with `blood test --seeds 1000`
- `web/page.html`: the page, the live feed and the lighting
- `web/build.sh`: builds `index.html`. It needs Blood 0.0.22, Clang and Node

## Good to know

The feed comes from public Base nodes, called from your own browser. The page only reads public data and has no wallet.

A failed transaction still falls as a drop, and a USDC amount is the largest single transfer in its transaction. The free nodes may slow down a browser that asks too often.
