[![Binance](https://github.com/Open-Markets-Initiative/Open-Markets-Initiative/raw/main/Organizations/Binance/Images/Logo.png)](https://www.binance.com/en)


## Binance

### Market Data

| Division | [Protocol][Omi.Binance.Protocol.Definitions] | [Encoding][Omi.Encoding.Definitions] | Version | Date | Size | [Deployment][Omi.Glossary.Deployment] | [Testing][Omi.Glossary.Testing] | [Documentation][Omi.Binance.Specifications] |
| --- | --- | --- | --- | ---: | ---: | --- | --- | --- |
| [BinanceSpot][BinanceSpot.Exchange] | [MarketData][Binance.BinanceSpot.MarketData] | [Sbe][Omi.Encoding.Sbe] | [1.0][Binance.BinanceSpot.MarketData.Sbe.v1.0.Dissector] | 9/18/2026 | 2374 | [Active][Omi.Glossary.Deployment.Active] | [Untested][Omi.Glossary.Testing.Untested] | [url][Binance.BinanceSpot.MarketData.Sbe.v1.0.Url] |


### Order Entry

| Division | [Protocol][Omi.Binance.Protocol.Definitions] | [Encoding][Omi.Encoding.Definitions] | Version | Date | Size | [Deployment][Omi.Glossary.Deployment] | [Testing][Omi.Glossary.Testing] | [Documentation][Omi.Binance.Specifications] |
| --- | --- | --- | --- | ---: | ---: | --- | --- | --- |
| [BinanceSpot][BinanceSpot.Exchange] | [FixApi][Binance.BinanceSpot.FixApi] | [Sbe][Omi.Encoding.Sbe] | [1.1][Binance.BinanceSpot.FixApi.Sbe.v1.1.Dissector] | 3/25/2026 | 14188 | [Active][Omi.Glossary.Deployment.Active] | [Untested][Omi.Glossary.Testing.Untested] | [url][Binance.BinanceSpot.FixApi.Sbe.v1.1.Md] |
| [BinanceSpot][BinanceSpot.Exchange] | [FixApi][Binance.BinanceSpot.FixApi] | [Sbe][Omi.Encoding.Sbe] | [1.2][Binance.BinanceSpot.FixApi.Sbe.v1.2.Dissector] | 11/11/2026 | 14360 | [Pending][Omi.Glossary.Deployment.Pending] | [Untested][Omi.Glossary.Testing.Untested] | [url][Binance.BinanceSpot.FixApi.Sbe.v1.2.Md] |


<p align="center"><a href="https://www.binance.com/en" title="Binance Website"><img src="https://github.com/Open-Markets-Initiative/Open-Markets-Initiative/raw/main/About/Icons/Website.png" alt="Website" width="32" height="32"></a></p>


[Omi.Glossary.Deployment]: https://github.com/Open-Markets-Initiative/Open-Markets-Initiative/blob/main/Glossary/Deployment.md "Protocol Deployment"
[Omi.Glossary.Deployment.Active]: https://github.com/Open-Markets-Initiative/Open-Markets-Initiative/blob/main/Glossary/Deployment.md "Deployment: Protocol is in active production"
[Omi.Glossary.Deployment.Deprecated]: https://github.com/Open-Markets-Initiative/Open-Markets-Initiative/blob/main/Glossary/Deployment.md "Deployment: Protocol is no longer in active use"
[Omi.Glossary.Deployment.Pending]: https://github.com/Open-Markets-Initiative/Open-Markets-Initiative/blob/main/Glossary/Deployment.md "Deployment: Protocol is not yet deployed to an active production environment"
[Omi.Glossary.Deployment.Observability]: https://github.com/Open-Markets-Initiative/Open-Markets-Initiative/blob/main/Glossary/Deployment.md "Deployment: Protocol is carried for observability rather than trading"
[Omi.Glossary.Deployment.Header]: https://github.com/Open-Markets-Initiative/Open-Markets-Initiative/blob/main/Glossary/Deployment.md "Deployment: Header only protocol provided for debugging"
[Omi.Glossary.Deployment.Unknown]: https://github.com/Open-Markets-Initiative/Open-Markets-Initiative/blob/main/Glossary/Deployment.md "Deployment: Protocol deployment is unknown"
[Omi.Glossary.Testing]: https://github.com/Open-Markets-Initiative/Open-Markets-Initiative/blob/main/Glossary/Testing.md "Protocol Testing Status"
[Omi.Glossary.Testing.Verified]: https://github.com/Open-Markets-Initiative/Open-Markets-Initiative/blob/main/Glossary/Testing.md "Testing Status: Protocol has been tested on live data"
[Omi.Glossary.Testing.Incomplete]: https://github.com/Open-Markets-Initiative/Open-Markets-Initiative/blob/main/Glossary/Testing.md "Testing Status: Protocol has been tested on live data but contains known issues"
[Omi.Glossary.Testing.Beta]: https://github.com/Open-Markets-Initiative/Open-Markets-Initiative/blob/main/Glossary/Testing.md "Testing Status: Protocol has not been tested and structure is speculative"
[Omi.Glossary.Testing.Untested]: https://github.com/Open-Markets-Initiative/Open-Markets-Initiative/blob/main/Glossary/Testing.md "Testing Status: Protocol has not been tested on live data"
[Omi.Glossary.Testing.Unavailable]: https://github.com/Open-Markets-Initiative/Open-Markets-Initiative/blob/main/Glossary/Testing.md "Testing Status: Protocol does not state a testing status"
[Omi.Encoding.Definitions]: https://github.com/Open-Markets-Initiative/Open-Markets-Initiative/blob/main/Protocols/ReadMe.md "Encoding Directory"
[Omi.Binance.Protocol.Definitions]: https://github.com/Open-Markets-Initiative/Open-Markets-Initiative/tree/main/Organizations/Binance/Protocols "Binance Protocol Directory"
[Omi.Binance.Specifications]: https://github.com/Open-Markets-Initiative/Open-Markets-Initiative/tree/main/Organizations/Binance/Specifications "Binance Specifications Directory"
[Omi.Encoding.Sbe]: https://github.com/Open-Markets-Initiative/Open-Markets-Initiative/blob/main/Protocols/Sbe.md "Sbe Encoding"
[BinanceSpot.Exchange]: https://github.com/Open-Markets-Initiative/Open-Markets-Initiative/tree/main/Organizations/Binance/Protocols/BinanceSpot "Binance BinanceSpot"
[Binance.BinanceSpot.FixApi]: https://github.com/Open-Markets-Initiative/Open-Markets-Initiative/blob/main/Organizations/Binance/Protocols/BinanceSpot/FixApi.md "Fix Api"
[Binance.BinanceSpot.MarketData]: https://github.com/Open-Markets-Initiative/Open-Markets-Initiative/blob/main/Organizations/Binance/Protocols/BinanceSpot/MarketData.md "Market Data"

[Binance.BinanceSpot.FixApi.Sbe.v1.1.Dissector]: https://github.com/Open-Markets-Initiative/omi-wireshark-lua/blob/main/Binance/BinanceSpot/FixApi/Binance_BinanceSpot_FixApi_Sbe_v1_1_Dissector.lua "Binance BinanceSpot FixApi Sbe v1.1 Wireshark Dissector"
[Binance.BinanceSpot.FixApi.Sbe.v1.1.Md]: https://developers.binance.com/en/docs/products/spot "Binance 1.1 Md"
[Binance.BinanceSpot.FixApi.Sbe.v1.2.Dissector]: https://github.com/Open-Markets-Initiative/omi-wireshark-lua/blob/main/Binance/BinanceSpot/FixApi/Binance_BinanceSpot_FixApi_Sbe_v1_2_Dissector.lua "Binance BinanceSpot FixApi Sbe v1.2 Wireshark Dissector"
[Binance.BinanceSpot.FixApi.Sbe.v1.2.Md]: https://developers.binance.com/en/docs/products/spot "Binance 1.2 Md"
[Binance.BinanceSpot.MarketData.Sbe.v1.0.Dissector]: https://github.com/Open-Markets-Initiative/omi-wireshark-lua/blob/main/Binance/BinanceSpot/MarketData/Binance_BinanceSpot_MarketData_Sbe_v1_0_Dissector.lua "Binance BinanceSpot MarketData Sbe v1.0 Wireshark Dissector"
[Binance.BinanceSpot.MarketData.Sbe.v1.0.Url]: https://developers.binance.com/en/docs/products/spot "Binance 1.0 Url"
