# Blood Bath

Solana, Base, Polygon, Optimism and Arbitrum, live, as five colours of rain filling one pool. Pick any mix of chains. They all start counting from zero at the same moment, so you can see how much each one does in the same time. It opens with Base. The liquid is written in [Blood](https://github.com/anomalyco/blood) and compiled to WebAssembly.

- One drop of rain stands for the same number of transactions on every chain, so the pool's colours match their real shares
- The biggest transfers fly into the big drop, which is split by the money sent on each chain
- Click a drop to see a transaction behind it, or the big drop to burst it
- Drag through the pool to push the liquid, or hold to gather it
- The address remembers the chains, such as `#solana,base`

The earlier, Base-only version is at the tag `base-blood`.

## Files

- `index.html`: the whole page in one file, made by the build
- `main.blood`: the liquid
- `main_tests.blood`: random tests, run with `blood test --seeds 1000`
- `web/page.html`: the page, the live feed and the lighting
- `web/build.sh`: builds `index.html`. It needs Blood 0.0.22, Clang and Node


## Good to know

The data comes from public nodes, called from your own browser. The page only reads public data and has no wallet. The free nodes may slow down a browser that asks too often.

- Counts include failed transactions and leave out the chains' own system transactions
- Money is the largest USDC transfer in a transaction or, if there is none, the ETH, POL or SOL it sent. Other tokens aren't counted, so it is not a chain's full volume. Bots that borrow and return large sums count too
- Solana is too busy to load in full in a browser. Its count runs at the speed the network reported for its latest minute, and its money is estimated from about one block in 20 (one in 40 on phones)
- A very small share of the big drop is drawn a little larger, so it can be seen

This is an unofficial project. It isn't made or endorsed by any of these chains. Their names and logos belong to them.
