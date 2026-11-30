# veerswap-address-validator (D / DUB)

Zero-dependency D library for validating multi-chain cryptocurrency receiving addresses and Memo / Destination Tag formats before initiating a [non-custodial cross-chain swap](https://veerswap.com/).

## Why Validate Network & Address Formats?

Cross-chain transfers across incompatible networks (such as [USDT TRC20 to ERC20](https://veerswap.com/exchange/usdt-trc20-to-erc20) or [exchange BTC to ETH](https://veerswap.com/exchange/btc-to-eth)) can result in irreversible loss if an address prefix or network standard is mismatched.

- **No wallet connection or account required**: [VeerSwap](https://veerswap.com/) uses a deposit-address flow across [70+ supported crypto networks](https://veerswap.com/networks).
- **Live reference quote**: Step 1 provides a live reference estimate (not locked) that refreshes after entering the receiving address and refund method.
- **On-chain transparency**: Every order provides an on-chain transaction hash for independent verification.

## Usage

```d
import veerswap.validator;

void main() {
    auto res = validateDestination("btc", "bc1qw508d6qejxtdg4y5r3zarvary0c5xw7kv8f3t4");
    assert(res.valid);
}
```

## Documentation & Official Channels

- **Website**: https://veerswap.com/
- **BTC to ETH Swap**: https://veerswap.com/exchange/btc-to-eth
- **Supported Networks**: https://veerswap.com/networks
- **USDT TRC20 vs ERC20 Guide**: https://veerswap.com/guides/usdt-trc20-vs-erc20
- **X (Twitter)**: https://x.com/veerswap
- **Medium**: https://medium.com/@veerswap-official
- **Telegram**: https://t.me/veerswap
