-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Bme BmeEquities MarketAndOrder BmeGate 1.6 Protocol
local omi_bme_bmeequities_marketandorder_bmegate_v1_6 = Proto("Omi.Bme.BmeEquities.MarketAndOrder.BmeGate.v1.6", "Bme BmeEquities MarketAndOrder BmeGate 1.6")

-- Protocol table
local bme_bmeequities_marketandorder_bmegate_v1_6 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Bme BmeEquities MarketAndOrder BmeGate 1.6 Fields
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.account = ProtoField.new("Account", "bme.bmeequities.marketandorder.bmegate.v1.6.account", ftypes.STRING)
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.account_2 = ProtoField.new("Account 2", "bme.bmeequities.marketandorder.bmegate.v1.6.account2", ftypes.STRING, nil, nil, nil, "Account")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.account_bolsa = ProtoField.new("Account Bolsa", "bme.bmeequities.marketandorder.bmegate.v1.6.accountbolsa", ftypes.STRING, nil, nil, nil, "Client code")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.account_bolsa_2 = ProtoField.new("Account Bolsa 2", "bme.bmeequities.marketandorder.bmegate.v1.6.accountbolsa2", ftypes.STRING, nil, nil, nil, "Client code")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.account_type = ProtoField.new("Account Type", "bme.bmeequities.marketandorder.bmegate.v1.6.accounttype", ftypes.STRING, nil, nil, nil, "Capacity Indicator")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.account_type_2 = ProtoField.new("Account Type 2", "bme.bmeequities.marketandorder.bmegate.v1.6.accounttype2", ftypes.STRING, nil, nil, nil, "Capacity Indicator")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.admission_requested_by_issuer = ProtoField.new("Admission Requested By Issuer", "bme.bmeequities.marketandorder.bmegate.v1.6.admissionrequestedbyissuer", ftypes.UINT8, nil, nil, nil, "Security request for admission to trading by the issuer")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.adnt = ProtoField.new("Adnt", "bme.bmeequities.marketandorder.bmegate.v1.6.adnt", ftypes.DOUBLE, nil, nil, nil, "Average Daily Number of Trades")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.adt = ProtoField.new("Adt", "bme.bmeequities.marketandorder.bmegate.v1.6.adt", ftypes.DOUBLE, nil, nil, nil, "Average Daily Turnover")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.aggressor_indicator = ProtoField.new("Aggressor Indicator", "bme.bmeequities.marketandorder.bmegate.v1.6.aggressorindicator", ftypes.STRING, nil, nil, nil, "Passive or aggressive indicator")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.aggressor_indicator_2 = ProtoField.new("Aggressor Indicator 2", "bme.bmeequities.marketandorder.bmegate.v1.6.aggressorindicator2", ftypes.STRING, nil, nil, nil, "Passive or aggressive indicator")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.algo_flag = ProtoField.new("Algo Flag", "bme.bmeequities.marketandorder.bmegate.v1.6.algoflag", ftypes.UINT8, nil, nil, nil, "Algorithmic flag indicator")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.algorithmic_trade_indicator = ProtoField.new("Algorithmic Trade Indicator", "bme.bmeequities.marketandorder.bmegate.v1.6.algorithmictradeindicator", ftypes.UINT8, nil, nil, nil, "Algorithmic flag indicator")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.algorithmic_trade_indicator_2 = ProtoField.new("Algorithmic Trade Indicator 2", "bme.bmeequities.marketandorder.bmegate.v1.6.algorithmictradeindicator2", ftypes.UINT8, nil, nil, nil, "Algorithmic flag indicator")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.alloc_text = ProtoField.new("Alloc Text", "bme.bmeequities.marketandorder.bmegate.v1.6.alloctext", ftypes.STRING)
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.alloc_text_2 = ProtoField.new("Alloc Text 2", "bme.bmeequities.marketandorder.bmegate.v1.6.alloctext2", ftypes.STRING)
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.amended_trade_date = ProtoField.new("Amended Trade Date", "bme.bmeequities.marketandorder.bmegate.v1.6.amendedtradedate", ftypes.INT32, nil, nil, nil, "Date of the amended/cancelled trade")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.amended_trade_type = ProtoField.new("Amended Trade Type", "bme.bmeequities.marketandorder.bmegate.v1.6.amendedtradetype", ftypes.STRING, nil, nil, nil, "Trade type of the amended/cancelled trade")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.ask_orders_1 = ProtoField.new("Ask Orders 1", "bme.bmeequities.marketandorder.bmegate.v1.6.askorders1", ftypes.UINT16, nil, nil, nil, "Sell number of orders")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.ask_px_1 = ProtoField.new("Ask Px 1", "bme.bmeequities.marketandorder.bmegate.v1.6.askpx1", ftypes.DOUBLE, nil, nil, nil, "Sell price")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.ask_size_1 = ProtoField.new("Ask Size 1", "bme.bmeequities.marketandorder.bmegate.v1.6.asksize1", ftypes.UINT32, nil, nil, nil, "Sell volume")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.auction_end_time_utc = ProtoField.new("Auction End Time", "bme.bmeequities.marketandorder.bmegate.v1.6.auctionendtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Actual UTC time for the end of the auction")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.auction_end_time = ProtoField.new("Auction End Time", "bme.bmeequities.marketandorder.bmegate.v1.6.auctionendtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Actual UTC time for the end of the auction")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.auction_origin = ProtoField.new("Auction Origin", "bme.bmeequities.marketandorder.bmegate.v1.6.auctionorigin", ftypes.UINT8, nil, nil, nil, "Auction type")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.auction_trigger_price = ProtoField.new("Auction Trigger Price", "bme.bmeequities.marketandorder.bmegate.v1.6.auctiontriggerprice", ftypes.DOUBLE)
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.automatic_expiration = ProtoField.new("Automatic Expiration", "bme.bmeequities.marketandorder.bmegate.v1.6.automaticexpiration", ftypes.UINT8)
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.automatic_order_filter_flag = ProtoField.new("Automatic Order Filter Flag", "bme.bmeequities.marketandorder.bmegate.v1.6.automaticorderfilterflag", ftypes.STRING)
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.automatic_order_filter_flag_2 = ProtoField.new("Automatic Order Filter Flag 2", "bme.bmeequities.marketandorder.bmegate.v1.6.automaticorderfilterflag2", ftypes.STRING)
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.average_quarterly_turnover = ProtoField.new("Average Quarterly Turnover", "bme.bmeequities.marketandorder.bmegate.v1.6.averagequarterlyturnover", ftypes.DOUBLE)
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.barrier = ProtoField.new("Barrier", "bme.bmeequities.marketandorder.bmegate.v1.6.barrier", ftypes.DOUBLE)
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.barrier_2 = ProtoField.new("Barrier 2", "bme.bmeequities.marketandorder.bmegate.v1.6.barrier2", ftypes.DOUBLE, nil, nil, nil, "Second Barrier")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.barrier_return = ProtoField.new("Barrier Return", "bme.bmeequities.marketandorder.bmegate.v1.6.barrierreturn", ftypes.DOUBLE)
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.base_product = ProtoField.new("Base Product", "bme.bmeequities.marketandorder.bmegate.v1.6.baseproduct", ftypes.STRING)
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.benc_rfpt_flag = ProtoField.new("Benc Rfpt Flag", "bme.bmeequities.marketandorder.bmegate.v1.6.bencrfptflag", ftypes.STRING, nil, nil, nil, "Benchmark or Reference Price Indicator MMT")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.bid_orders_1 = ProtoField.new("Bid Orders 1", "bme.bmeequities.marketandorder.bmegate.v1.6.bidorders1", ftypes.UINT16, nil, nil, nil, "Buy number of orders")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.bid_px_1 = ProtoField.new("Bid Px 1", "bme.bmeequities.marketandorder.bmegate.v1.6.bidpx1", ftypes.DOUBLE, nil, nil, nil, "Buy price")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.bid_size_1 = ProtoField.new("Bid Size 1", "bme.bmeequities.marketandorder.bmegate.v1.6.bidsize1", ftypes.UINT32, nil, nil, nil, "Buy volume")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.block_oscilation_percentage = ProtoField.new("Block Oscilation Percentage", "bme.bmeequities.marketandorder.bmegate.v1.6.blockoscilationpercentage", ftypes.DOUBLE, nil, nil, nil, "Price fluctuation on bid/ask spread midpoint for agreed blocks")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.block_static_range = ProtoField.new("Block Static Range", "bme.bmeequities.marketandorder.bmegate.v1.6.blockstaticrange", ftypes.DOUBLE, nil, nil, nil, "Static range for parametrised blocks")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.bolsa_code = ProtoField.new("Bolsa Code", "bme.bmeequities.marketandorder.bmegate.v1.6.bolsacode", ftypes.STRING, nil, nil, nil, "Bolsa code (Madrid, Barcelona, Bilbao, Valencia)")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.bolsa_code_2 = ProtoField.new("Bolsa Code 2", "bme.bmeequities.marketandorder.bmegate.v1.6.bolsacode2", ftypes.STRING, nil, nil, nil, "Bolsa code (Madrid, Barcelona, Bilbao, Valencia)")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.bonus_warrants_with_active_bonus = ProtoField.new("Bonus Warrants With Active Bonus", "bme.bmeequities.marketandorder.bmegate.v1.6.bonuswarrantswithactivebonus", ftypes.UINT8, nil, nil, nil, "Indicates whether the bonus is active or not (bonus)")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.business_reject_reason = ProtoField.new("Business Reject Reason", "bme.bmeequities.marketandorder.bmegate.v1.6.businessrejectreason", ftypes.UINT8, nil, nil, nil, "Reason for rejection")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.buyer_bolsa_code = ProtoField.new("Buyer Bolsa Code", "bme.bmeequities.marketandorder.bmegate.v1.6.buyerbolsacode", ftypes.STRING, nil, nil, nil, "Stock Exchange code of the buyer")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.ccp_code = ProtoField.new("Ccp Code", "bme.bmeequities.marketandorder.bmegate.v1.6.ccpcode", ftypes.STRING)
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.ccp_code_2 = ProtoField.new("Ccp Code 2", "bme.bmeequities.marketandorder.bmegate.v1.6.ccpcode2", ftypes.STRING, nil, nil, nil, "CCP Code")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.ccv = ProtoField.new("Ccv", "bme.bmeequities.marketandorder.bmegate.v1.6.ccv", ftypes.STRING, nil, nil, nil, "Securities Account code in CSD")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.ccv_2 = ProtoField.new("Ccv 2", "bme.bmeequities.marketandorder.bmegate.v1.6.ccv2", ftypes.STRING, nil, nil, nil, "Securities Account code in CSD")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.cfi_code = ProtoField.new("Cfi Code", "bme.bmeequities.marketandorder.bmegate.v1.6.cficode", ftypes.STRING, nil, nil, nil, "CFICode")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.client_data_id = ProtoField.new("Client Data Id", "bme.bmeequities.marketandorder.bmegate.v1.6.clientdataid", ftypes.UINT16, nil, nil, nil, "Client Data ID (to be used as a shortcode in orders and quotes). Valid values: 1-65535 (in response messages, 0 means no ClientDataID used)")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.client_data_id_2 = ProtoField.new("Client Data Id 2", "bme.bmeequities.marketandorder.bmegate.v1.6.clientdataid2", ftypes.UINT16, nil, nil, nil, "Client Data ID (to be used as a shortcode in orders and quotes). Valid values: 1-65535 (in response messages, 0 means no ClientDataID used)")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.client_data_reference = ProtoField.new("Client Data Reference", "bme.bmeequities.marketandorder.bmegate.v1.6.clientdatareference", ftypes.STRING, nil, nil, nil, "Free to use by clients")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.client_id = ProtoField.new("Client Id", "bme.bmeequities.marketandorder.bmegate.v1.6.clientid", ftypes.UINT32, nil, nil, nil, "Mifid II ClientID")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.client_id_2 = ProtoField.new("Client Id 2", "bme.bmeequities.marketandorder.bmegate.v1.6.clientid2", ftypes.UINT32, nil, nil, nil, "Mifid II ClientID")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.commodity_derivative_indicator = ProtoField.new("Commodity Derivative Indicator", "bme.bmeequities.marketandorder.bmegate.v1.6.commodityderivativeindicator", ftypes.STRING)
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.contract_multiplier = ProtoField.new("Contract Multiplier", "bme.bmeequities.marketandorder.bmegate.v1.6.contractmultiplier", ftypes.DOUBLE, nil, nil, nil, "Conversion factor between price units and monetary units")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.cp_reg_type = ProtoField.new("Cp Reg Type", "bme.bmeequities.marketandorder.bmegate.v1.6.cpregtype", ftypes.UINT8, nil, nil, nil, "Indicates if it is an institutional security or not")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.cross_id = ProtoField.new("Cross Id", "bme.bmeequities.marketandorder.bmegate.v1.6.crossid", ftypes.UINT32, nil, nil, nil, "Cross Trade Unique Identifier")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.cross_id_2 = ProtoField.new("Cross Id 2", "bme.bmeequities.marketandorder.bmegate.v1.6.crossid2", ftypes.UINT32, nil, nil, nil, "Cross Trade Unique Identifier")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.csdbic = ProtoField.new("Csdbic", "bme.bmeequities.marketandorder.bmegate.v1.6.csdbic", ftypes.STRING, nil, nil, nil, "BIC of the Central Securities Depositary")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.csdbic_2 = ProtoField.new("Csdbic 2", "bme.bmeequities.marketandorder.bmegate.v1.6.csdbic2", ftypes.STRING, nil, nil, nil, "BIC of the Central Securities Depositary")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.cta_liq = ProtoField.new("Cta Liq", "bme.bmeequities.marketandorder.bmegate.v1.6.ctaliq", ftypes.STRING, nil, nil, nil, "Securities Account code in CSD")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.cta_liq_2 = ProtoField.new("Cta Liq 2", "bme.bmeequities.marketandorder.bmegate.v1.6.ctaliq2", ftypes.STRING, nil, nil, nil, "Securities Account code in CSD")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.currency = ProtoField.new("Currency", "bme.bmeequities.marketandorder.bmegate.v1.6.currency", ftypes.STRING, nil, nil, nil, "Currency code")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.cxl_rej_reason = ProtoField.new("Cxl Rej Reason", "bme.bmeequities.marketandorder.bmegate.v1.6.cxlrejreason", ftypes.STRING, nil, nil, nil, "Rejection motive")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.cxl_rej_response_to = ProtoField.new("Cxl Rej Response To", "bme.bmeequities.marketandorder.bmegate.v1.6.cxlrejresponseto", ftypes.STRING, nil, nil, nil, "Type of message responded to")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.data_code = ProtoField.new("Data Code", "bme.bmeequities.marketandorder.bmegate.v1.6.datacode", ftypes.STRING, nil, nil, nil, "Data field code")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.data_count = ProtoField.new("Data Count", "bme.bmeequities.marketandorder.bmegate.v1.6.datacount", ftypes.UINT8, nil, nil, nil, "Number of data values")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.data_value = ProtoField.new("Data Value", "bme.bmeequities.marketandorder.bmegate.v1.6.datavalue", ftypes.INT64, nil, nil, nil, "Data field value. Its type follows DataCode: P (price, 6 implicit decimals) for D, d, G, H, h, M, Q, Z, z, j, k and n; V (volume, 6 implicit decimals) for J, V, v and W; A (amount, 4 implicit decimals) for E and e; R (rate, 4 implicit decimals) for l, m and R; U (unsigned integer) for f (0 if not end of session) and N")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.dea_flag = ProtoField.new("Dea Flag", "bme.bmeequities.marketandorder.bmegate.v1.6.deaflag", ftypes.UINT8, nil, nil, nil, "Direct Electronic Access indicator")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.dea_flag_2 = ProtoField.new("Dea Flag 2", "bme.bmeequities.marketandorder.bmegate.v1.6.deaflag2", ftypes.UINT8, nil, nil, nil, "Direct Electronic Access indicator")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.decisor_id = ProtoField.new("Decisor Id", "bme.bmeequities.marketandorder.bmegate.v1.6.decisorid", ftypes.UINT32, nil, nil, nil, "MIFID II DecisorID")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.decisor_id_2 = ProtoField.new("Decisor Id 2", "bme.bmeequities.marketandorder.bmegate.v1.6.decisorid2", ftypes.UINT32, nil, nil, nil, "MIFID II DecisorID")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.deferral_waiver = ProtoField.new("Deferral Waiver", "bme.bmeequities.marketandorder.bmegate.v1.6.deferralwaiver", ftypes.STRING)
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.designation = ProtoField.new("Designation", "bme.bmeequities.marketandorder.bmegate.v1.6.designation", ftypes.STRING, nil, nil, nil, "Trade situation")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.display_qty = ProtoField.new("Display Qty", "bme.bmeequities.marketandorder.bmegate.v1.6.displayqty", ftypes.UINT32, nil, nil, nil, "Visible pending volume")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.display_qty_2 = ProtoField.new("Display Qty 2", "bme.bmeequities.marketandorder.bmegate.v1.6.displayqty2", ftypes.UINT32, nil, nil, nil, "Visible pending volume")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.double_volume_cap_reached = ProtoField.new("Double Volume Cap Reached", "bme.bmeequities.marketandorder.bmegate.v1.6.doublevolumecapreached", ftypes.UINT8)
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.dynamic_price_oscilation_percentage = ProtoField.new("Dynamic Price Oscilation Percentage", "bme.bmeequities.marketandorder.bmegate.v1.6.dynamicpriceoscilationpercentage", ftypes.DOUBLE, nil, nil, nil, "Percentage of dynamic range")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.dynamic_range_multiplier = ProtoField.new("Dynamic Range Multiplier", "bme.bmeequities.marketandorder.bmegate.v1.6.dynamicrangemultiplier", ftypes.UINT8)
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.effective_amount_filters_routed_orders = ProtoField.new("Effective Amount Filters Routed Orders", "bme.bmeequities.marketandorder.bmegate.v1.6.effectiveamountfiltersroutedorders", ftypes.DOUBLE, nil, nil, nil, "Effective amount for filters for routed orders")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.entry_date = ProtoField.new("Entry Date", "bme.bmeequities.marketandorder.bmegate.v1.6.entrydate", ftypes.INT32, nil, nil, nil, "System order entry date (when System Order Number was assigned)")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.entry_date_2 = ProtoField.new("Entry Date 2", "bme.bmeequities.marketandorder.bmegate.v1.6.entrydate2", ftypes.INT32, nil, nil, nil, "System order entry date (when System Order Number was assigned)")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.environment_code = ProtoField.new("Environment Code", "bme.bmeequities.marketandorder.bmegate.v1.6.environmentcode", ftypes.STRING)
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.exec_ref_id = ProtoField.new("Exec Ref Id", "bme.bmeequities.marketandorder.bmegate.v1.6.execrefid", ftypes.UINT32, nil, nil, nil, "System Trade Number of the amended/cancelled trade")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.exec_type = ProtoField.new("Exec Type", "bme.bmeequities.marketandorder.bmegate.v1.6.exectype", ftypes.STRING, nil, nil, nil, "Confirmation type")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.exec_type_2 = ProtoField.new("Exec Type 2", "bme.bmeequities.marketandorder.bmegate.v1.6.exectype2", ftypes.STRING, nil, nil, nil, "Confirmation type")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.executor_id = ProtoField.new("Executor Id", "bme.bmeequities.marketandorder.bmegate.v1.6.executorid", ftypes.UINT32, nil, nil, nil, "Mifid II ExecutorID")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.executor_id_2 = ProtoField.new("Executor Id 2", "bme.bmeequities.marketandorder.bmegate.v1.6.executorid2", ftypes.UINT32, nil, nil, nil, "Mifid II ExecutorID")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.exemption_situation = ProtoField.new("Exemption Situation", "bme.bmeequities.marketandorder.bmegate.v1.6.exemptionsituation", ftypes.STRING, nil, nil, nil, "Type of exemption")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.exercise_style = ProtoField.new("Exercise Style", "bme.bmeequities.marketandorder.bmegate.v1.6.exercisestyle", ftypes.STRING)
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.expected_sequence_number = ProtoField.new("Expected Sequence Number", "bme.bmeequities.marketandorder.bmegate.v1.6.expectedsequencenumber", ftypes.UINT32, nil, nil, nil, "Requested sequence number")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.external_member = ProtoField.new("External Member", "bme.bmeequities.marketandorder.bmegate.v1.6.externalmember", ftypes.STRING)
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.external_member_2 = ProtoField.new("External Member 2", "bme.bmeequities.marketandorder.bmegate.v1.6.externalmember2", ftypes.STRING)
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.fee_type = ProtoField.new("Fee Type", "bme.bmeequities.marketandorder.bmegate.v1.6.feetype", ftypes.STRING)
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.firm_mnemonic = ProtoField.new("Firm Mnemonic", "bme.bmeequities.marketandorder.bmegate.v1.6.firmmnemonic", ftypes.STRING)
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.firm_mnemonic_2 = ProtoField.new("Firm Mnemonic 2", "bme.bmeequities.marketandorder.bmegate.v1.6.firmmnemonic2", ftypes.STRING)
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.first_trading_date = ProtoField.new("First Trading Date", "bme.bmeequities.marketandorder.bmegate.v1.6.firsttradingdate", ftypes.INT32)
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.fisn = ProtoField.new("Fisn", "bme.bmeequities.marketandorder.bmegate.v1.6.fisn", ftypes.STRING)
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.further_sub_product = ProtoField.new("Further Sub Product", "bme.bmeequities.marketandorder.bmegate.v1.6.furthersubproduct", ftypes.STRING, nil, nil, nil, "Further SubProduct")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.give_in_member = ProtoField.new("Give In Member", "bme.bmeequities.marketandorder.bmegate.v1.6.giveinmember", ftypes.STRING, nil, nil, nil, "Give-in member")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.give_in_member_2 = ProtoField.new("Give In Member 2", "bme.bmeequities.marketandorder.bmegate.v1.6.giveinmember2", ftypes.STRING, nil, nil, nil, "Give-in member")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.gross_trade_amt = ProtoField.new("Gross Trade Amt", "bme.bmeequities.marketandorder.bmegate.v1.6.grosstradeamt", ftypes.DOUBLE, nil, nil, nil, "Premium / Trade amount")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.heart_bt_int = ProtoField.new("Heart Bt Int", "bme.bmeequities.marketandorder.bmegate.v1.6.heartbtint", ftypes.UINT8, nil, nil, nil, "Interval at which messages are sent to verify the connection (Heartbeat message) expressed in seconds")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.high_limit_price = ProtoField.new("High Limit Price", "bme.bmeequities.marketandorder.bmegate.v1.6.highlimitprice", ftypes.DOUBLE)
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.investment_fund_category = ProtoField.new("Investment Fund Category", "bme.bmeequities.marketandorder.bmegate.v1.6.investmentfundcategory", ftypes.STRING)
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.investment_fund_class = ProtoField.new("Investment Fund Class", "bme.bmeequities.marketandorder.bmegate.v1.6.investmentfundclass", ftypes.UINT8)
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.investment_fund_cut_off_time_utc = ProtoField.new("Investment Fund Cut Off Time", "bme.bmeequities.marketandorder.bmegate.v1.6.investmentfundcutofftime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC)
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.investment_fund_cut_off_time = ProtoField.new("Investment Fund Cut Off Time", "bme.bmeequities.marketandorder.bmegate.v1.6.investmentfundcutofftime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL)
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.investment_fund_depository = ProtoField.new("Investment Fund Depository", "bme.bmeequities.marketandorder.bmegate.v1.6.investmentfunddepository", ftypes.STRING, nil, nil, nil, "Investment Fund Depository Entity Name")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.investment_fund_management_company = ProtoField.new("Investment Fund Management Company", "bme.bmeequities.marketandorder.bmegate.v1.6.investmentfundmanagementcompany", ftypes.STRING, nil, nil, nil, "Investment Fund Management Company Name")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.investment_fund_manager = ProtoField.new("Investment Fund Manager", "bme.bmeequities.marketandorder.bmegate.v1.6.investmentfundmanager", ftypes.STRING, nil, nil, nil, "Investment Fund Manager Denomination")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.investment_fund_minimum_maintenance_amount = ProtoField.new("Investment Fund Minimum Maintenance Amount", "bme.bmeequities.marketandorder.bmegate.v1.6.investmentfundminimummaintenanceamount", ftypes.DOUBLE)
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.investment_fund_minimum_subscription_amount = ProtoField.new("Investment Fund Minimum Subscription Amount", "bme.bmeequities.marketandorder.bmegate.v1.6.investmentfundminimumsubscriptionamount", ftypes.DOUBLE)
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.investment_fund_number_of_decimals = ProtoField.new("Investment Fund Number Of Decimals", "bme.bmeequities.marketandorder.bmegate.v1.6.investmentfundnumberofdecimals", ftypes.UINT8)
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.issue_date = ProtoField.new("Issue Date", "bme.bmeequities.marketandorder.bmegate.v1.6.issuedate", ftypes.INT32, nil, nil, nil, "Date security issued")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.issuer = ProtoField.new("Issuer", "bme.bmeequities.marketandorder.bmegate.v1.6.issuer", ftypes.STRING)
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.issuer_lei = ProtoField.new("Issuer Lei", "bme.bmeequities.marketandorder.bmegate.v1.6.issuerlei", ftypes.STRING)
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.last_admission_date = ProtoField.new("Last Admission Date", "bme.bmeequities.marketandorder.bmegate.v1.6.lastadmissiondate", ftypes.INT32, nil, nil, nil, "Last Trading Date")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.last_capacity = ProtoField.new("Last Capacity", "bme.bmeequities.marketandorder.bmegate.v1.6.lastcapacity", ftypes.STRING)
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.last_capacity_2 = ProtoField.new("Last Capacity 2", "bme.bmeequities.marketandorder.bmegate.v1.6.lastcapacity2", ftypes.STRING)
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.last_change_flag = ProtoField.new("Last Change Flag", "bme.bmeequities.marketandorder.bmegate.v1.6.lastchangeflag", ftypes.UINT8, nil, nil, nil, "Indicates if this trade changes the instrument Last price")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.last_px = ProtoField.new("Last Px", "bme.bmeequities.marketandorder.bmegate.v1.6.lastpx", ftypes.DOUBLE, nil, nil, nil, "Trade price")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.last_qty = ProtoField.new("Last Qty", "bme.bmeequities.marketandorder.bmegate.v1.6.lastqty", ftypes.UINT32, nil, nil, nil, "Current trade volume")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.last_trading_day = ProtoField.new("Last Trading Day", "bme.bmeequities.marketandorder.bmegate.v1.6.lasttradingday", ftypes.INT32)
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.li_spost = ProtoField.new("Li Spost", "bme.bmeequities.marketandorder.bmegate.v1.6.lispost", ftypes.DOUBLE, nil, nil, nil, "LIS posttransparency threshold")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.li_spre = ProtoField.new("Li Spre", "bme.bmeequities.marketandorder.bmegate.v1.6.lispre", ftypes.DOUBLE, nil, nil, nil, "LIS pretransparency threshold")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.liquid_instrument = ProtoField.new("Liquid Instrument", "bme.bmeequities.marketandorder.bmegate.v1.6.liquidinstrument", ftypes.UINT8)
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.liquidative_value = ProtoField.new("Liquidative Value", "bme.bmeequities.marketandorder.bmegate.v1.6.liquidativevalue", ftypes.DOUBLE, nil, nil, nil, "Net Asset Value")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.liquidative_value_date = ProtoField.new("Liquidative Value Date", "bme.bmeequities.marketandorder.bmegate.v1.6.liquidativevaluedate", ftypes.INT32, nil, nil, nil, "Date of the Net Asset Value")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.liquidity_provision_activity = ProtoField.new("Liquidity Provision Activity", "bme.bmeequities.marketandorder.bmegate.v1.6.liquidityprovisionactivity", ftypes.UINT8, nil, nil, nil, "Liquidity Provision Activity Flag")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.liquidity_provision_activity_2 = ProtoField.new("Liquidity Provision Activity 2", "bme.bmeequities.marketandorder.bmegate.v1.6.liquidityprovisionactivity2", ftypes.UINT8, nil, nil, nil, "Liquidity Provision Activity Flag")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.logout_reason = ProtoField.new("Logout Reason", "bme.bmeequities.marketandorder.bmegate.v1.6.logoutreason", ftypes.UINT8)
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.low_limit_price = ProtoField.new("Low Limit Price", "bme.bmeequities.marketandorder.bmegate.v1.6.lowlimitprice", ftypes.DOUBLE)
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.market_id = ProtoField.new("Market Id", "bme.bmeequities.marketandorder.bmegate.v1.6.marketid", ftypes.STRING, nil, nil, nil, "Operating MIC Code")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.market_mechanism = ProtoField.new("Market Mechanism", "bme.bmeequities.marketandorder.bmegate.v1.6.marketmechanism", ftypes.STRING)
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.market_segment_id = ProtoField.new("Market Segment Id", "bme.bmeequities.marketandorder.bmegate.v1.6.marketsegmentid", ftypes.STRING, nil, nil, nil, "Segment MIC Code")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.mass_cancel_reject_reason = ProtoField.new("Mass Cancel Reject Reason", "bme.bmeequities.marketandorder.bmegate.v1.6.masscancelrejectreason", ftypes.STRING, nil, nil, nil, "Rejection motive")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.master_fund_name = ProtoField.new("Master Fund Name", "bme.bmeequities.marketandorder.bmegate.v1.6.masterfundname", ftypes.STRING)
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.maturity_date = ProtoField.new("Maturity Date", "bme.bmeequities.marketandorder.bmegate.v1.6.maturitydate", ftypes.INT32, nil, nil, nil, "Expiration date")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.maturity_month_year = ProtoField.new("Maturity Month Year", "bme.bmeequities.marketandorder.bmegate.v1.6.maturitymonthyear", ftypes.STRING, nil, nil, nil, "Maturity")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.member = ProtoField.new("Member", "bme.bmeequities.marketandorder.bmegate.v1.6.member", ftypes.STRING)
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.member_2 = ProtoField.new("Member 2", "bme.bmeequities.marketandorder.bmegate.v1.6.member2", ftypes.STRING, nil, nil, nil, "Member")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.message_size = ProtoField.new("Message Size", "bme.bmeequities.marketandorder.bmegate.v1.6.messagesize", ftypes.UINT16, nil, nil, nil, "Length of message, including this field")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.message_type = ProtoField.new("Message Type", "bme.bmeequities.marketandorder.bmegate.v1.6.messagetype", ftypes.UINT8, nil, nil, nil, "Message type. Section 3.3 assigns the message code of the equivalent Fix protocol message where there is one, so Logon is 0x41, and gives the rest a hexadecimal value below 0x20 or at or above 0x80")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.min_trade_vol = ProtoField.new("Min Trade Vol", "bme.bmeequities.marketandorder.bmegate.v1.6.mintradevol", ftypes.UINT32, nil, nil, nil, "Minimum Tradeable Volume")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.minimum_authorized_shares = ProtoField.new("Minimum Authorized Shares", "bme.bmeequities.marketandorder.bmegate.v1.6.minimumauthorizedshares", ftypes.UINT32)
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.minimum_capital = ProtoField.new("Minimum Capital", "bme.bmeequities.marketandorder.bmegate.v1.6.minimumcapital", ftypes.DOUBLE)
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.minimum_display_qty = ProtoField.new("Minimum Display Qty", "bme.bmeequities.marketandorder.bmegate.v1.6.minimumdisplayqty", ftypes.UINT32, nil, nil, nil, "Minimum Display Volume")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.modality_mask_b_4 = ProtoField.new("Modality Mask B 4", "bme.bmeequities.marketandorder.bmegate.v1.6.modalitymaskb4", ftypes.UINT32, nil, nil, nil, "Modality mask ∑ 2^(ModalityCode - 100) ModalityCode valid values are the TradingSessionID values listed in Table 25 - TradingSessionID in “BMEGate Codification Tables”")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.msg_rejected_reference = ProtoField.new("Msg Rejected Reference", "bme.bmeequities.marketandorder.bmegate.v1.6.msgrejectedreference", ftypes.BYTES, nil, nil, nil, "Provides the seven first bytes of the message being rejected")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.nav_communication_term = ProtoField.new("Nav Communication Term", "bme.bmeequities.marketandorder.bmegate.v1.6.navcommunicationterm", ftypes.STRING, nil, nil, nil, "Net Asset Value Communication Term")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.net_asset_value_identifier = ProtoField.new("Net Asset Value Identifier", "bme.bmeequities.marketandorder.bmegate.v1.6.netassetvalueidentifier", ftypes.STRING)
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.net_asset_value_indicator = ProtoField.new("Net Asset Value Indicator", "bme.bmeequities.marketandorder.bmegate.v1.6.netassetvalueindicator", ftypes.UINT8)
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.network_status_value = ProtoField.new("Network Status Value", "bme.bmeequities.marketandorder.bmegate.v1.6.networkstatusvalue", ftypes.UINT8, nil, nil, nil, "Connection status")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.news_text = ProtoField.new("News Text", "bme.bmeequities.marketandorder.bmegate.v1.6.newstext", ftypes.STRING)
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.non_availability_reason = ProtoField.new("Non Availability Reason", "bme.bmeequities.marketandorder.bmegate.v1.6.nonavailabilityreason", ftypes.UINT8, nil, nil, nil, "Reason security halted")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.nt_position_limit = ProtoField.new("Nt Position Limit", "bme.bmeequities.marketandorder.bmegate.v1.6.ntpositionlimit", ftypes.UINT64, nil, nil, nil, "Volume of listed securities (Near Term Position Limit)")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.number_of_decimals = ProtoField.new("Number Of Decimals", "bme.bmeequities.marketandorder.bmegate.v1.6.numberofdecimals", ftypes.UINT8)
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.number_of_holders = ProtoField.new("Number Of Holders", "bme.bmeequities.marketandorder.bmegate.v1.6.numberofholders", ftypes.UINT32)
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.ord_rej_reason = ProtoField.new("Ord Rej Reason", "bme.bmeequities.marketandorder.bmegate.v1.6.ordrejreason", ftypes.STRING, nil, nil, nil, "When OrdStatus = 4/8 it contains the reason for Cancellation/Reject. When OrdStatus # 4/8 it may contain additional information on the status of the order")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.ord_rej_reason_2 = ProtoField.new("Ord Rej Reason 2", "bme.bmeequities.marketandorder.bmegate.v1.6.ordrejreason2", ftypes.STRING, nil, nil, nil, "When OrdStatus = 4/8 it contains the reason for Cancellation/Reject. When OrdStatus # 4/8 it may contain additional information on the status of the order")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.ord_status = ProtoField.new("Ord Status", "bme.bmeequities.marketandorder.bmegate.v1.6.ordstatus", ftypes.STRING, nil, nil, nil, "Order Status")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.ord_status_2 = ProtoField.new("Ord Status 2", "bme.bmeequities.marketandorder.bmegate.v1.6.ordstatus2", ftypes.STRING, nil, nil, nil, "Order Status")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.order_id = ProtoField.new("Order Id", "bme.bmeequities.marketandorder.bmegate.v1.6.orderid", ftypes.UINT32, nil, nil, nil, "Application Order ID (unique at security level)")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.order_id_2 = ProtoField.new("Order Id 2", "bme.bmeequities.marketandorder.bmegate.v1.6.orderid2", ftypes.UINT32, nil, nil, nil, "Application Order ID (unique at security level)")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.order_number_of_decimals = ProtoField.new("Order Number Of Decimals", "bme.bmeequities.marketandorder.bmegate.v1.6.ordernumberofdecimals", ftypes.UINT8, nil, nil, nil, "Number of Decimals in Order Entry")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.order_or_quote_cancel = ProtoField.new("Order Or Quote Cancel", "bme.bmeequities.marketandorder.bmegate.v1.6.orderorquotecancel", ftypes.STRING, nil, nil, nil, "Cancellation of orders and/or quotes indicator")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.order_placement = ProtoField.new("Order Placement", "bme.bmeequities.marketandorder.bmegate.v1.6.orderplacement", ftypes.UINT8, nil, nil, nil, "Routing Instruction")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.order_qty = ProtoField.new("Order Qty", "bme.bmeequities.marketandorder.bmegate.v1.6.orderqty", ftypes.UINT32, nil, nil, nil, "Total order volume")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.order_qty_2 = ProtoField.new("Order Qty 2", "bme.bmeequities.marketandorder.bmegate.v1.6.orderqty2", ftypes.UINT32, nil, nil, nil, "Total order volume")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.order_security_code = ProtoField.new("Order Security Code", "bme.bmeequities.marketandorder.bmegate.v1.6.ordersecuritycode", ftypes.UINT32, nil, nil, nil, "Order instrument (or Book) code")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.order_security_code_2 = ProtoField.new("Order Security Code 2", "bme.bmeequities.marketandorder.bmegate.v1.6.ordersecuritycode2", ftypes.UINT32, nil, nil, nil, "Order instrument (or Book) code")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.order_static_range = ProtoField.new("Order Static Range", "bme.bmeequities.marketandorder.bmegate.v1.6.orderstaticrange", ftypes.DOUBLE, nil, nil, nil, "Percentage of static range")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.outstanding_capital = ProtoField.new("Outstanding Capital", "bme.bmeequities.marketandorder.bmegate.v1.6.outstandingcapital", ftypes.DOUBLE)
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.outstanding_shares = ProtoField.new("Outstanding Shares", "bme.bmeequities.marketandorder.bmegate.v1.6.outstandingshares", ftypes.UINT32, nil, nil, nil, "Outstanding Number of Shares")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.participant = ProtoField.new("Participant", "bme.bmeequities.marketandorder.bmegate.v1.6.participant", ftypes.STRING)
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.participant_2 = ProtoField.new("Participant 2", "bme.bmeequities.marketandorder.bmegate.v1.6.participant2", ftypes.STRING, nil, nil, nil, "Participant")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.password = ProtoField.new("Password", "bme.bmeequities.marketandorder.bmegate.v1.6.password", ftypes.STRING, nil, nil, nil, "User password")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.persistence = ProtoField.new("Persistence", "bme.bmeequities.marketandorder.bmegate.v1.6.persistence", ftypes.STRING, nil, nil, nil, "Persistence type")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.persistence_2 = ProtoField.new("Persistence 2", "bme.bmeequities.marketandorder.bmegate.v1.6.persistence2", ftypes.STRING, nil, nil, nil, "Persistence type")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.position_limit = ProtoField.new("Position Limit", "bme.bmeequities.marketandorder.bmegate.v1.6.positionlimit", ftypes.DOUBLE, nil, nil, nil, "Capital of listed securities")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.pre_trade_transparency_waiver = ProtoField.new("Pre Trade Transparency Waiver", "bme.bmeequities.marketandorder.bmegate.v1.6.pretradetransparencywaiver", ftypes.STRING, nil, nil, nil, "Pre-trade transparency waiver")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.price = ProtoField.new("Price", "bme.bmeequities.marketandorder.bmegate.v1.6.price", ftypes.DOUBLE, nil, nil, nil, "Limit price")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.price_2 = ProtoField.new("Price 2", "bme.bmeequities.marketandorder.bmegate.v1.6.price2", ftypes.DOUBLE, nil, nil, nil, "Limit price")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.price_tick_rule = ProtoField.new("Price Tick Rule", "bme.bmeequities.marketandorder.bmegate.v1.6.pricetickrule", ftypes.UINT8, nil, nil, nil, "Price Tick rules for security")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.priority = ProtoField.new("Priority", "bme.bmeequities.marketandorder.bmegate.v1.6.priority", ftypes.UINT32)
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.priority_2 = ProtoField.new("Priority 2", "bme.bmeequities.marketandorder.bmegate.v1.6.priority2", ftypes.UINT32, nil, nil, nil, "Priority")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.protocol_version = ProtoField.new("Protocol Version", "bme.bmeequities.marketandorder.bmegate.v1.6.protocolversion", ftypes.STRING, nil, nil, nil, "Identification of the binary protocol version")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.publish_date_and_time_utc = ProtoField.new("Publish Date And Time", "bme.bmeequities.marketandorder.bmegate.v1.6.publishdateandtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Publication Date and Time in nanoseconds since 1-jan-1970 UTC")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.publish_date_and_time = ProtoField.new("Publish Date And Time", "bme.bmeequities.marketandorder.bmegate.v1.6.publishdateandtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Publication Date and Time in nanoseconds since 1-jan-1970 UTC")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.put_or_call = ProtoField.new("Put Or Call", "bme.bmeequities.marketandorder.bmegate.v1.6.putorcall", ftypes.STRING, nil, nil, nil, "Indicates whether the contract is a put or a call")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.received_dept_id = ProtoField.new("Received Dept Id", "bme.bmeequities.marketandorder.bmegate.v1.6.receiveddeptid", ftypes.STRING)
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.received_dept_id_2 = ProtoField.new("Received Dept Id 2", "bme.bmeequities.marketandorder.bmegate.v1.6.receiveddeptid2", ftypes.STRING)
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.ref_msg_type = ProtoField.new("Ref Msg Type", "bme.bmeequities.marketandorder.bmegate.v1.6.refmsgtype", ftypes.UINT8, nil, nil, nil, "Type of message responded to")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.reference_price = ProtoField.new("Reference Price", "bme.bmeequities.marketandorder.bmegate.v1.6.referenceprice", ftypes.DOUBLE)
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.reference_trading_venue = ProtoField.new("Reference Trading Venue", "bme.bmeequities.marketandorder.bmegate.v1.6.referencetradingvenue", ftypes.STRING)
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.request_id = ProtoField.new("Request Id", "bme.bmeequities.marketandorder.bmegate.v1.6.requestid", ftypes.UINT32, nil, nil, nil, "Request ID (for application feedback)")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.request_id_2 = ProtoField.new("Request Id 2", "bme.bmeequities.marketandorder.bmegate.v1.6.requestid2", ftypes.UINT32, nil, nil, nil, "Request ID (for application feedback)")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.retail_flag = ProtoField.new("Retail Flag", "bme.bmeequities.marketandorder.bmegate.v1.6.retailflag", ftypes.UINT8, nil, nil, nil, "Order/Quote only for retailers")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.retail_flag_2 = ProtoField.new("Retail Flag 2", "bme.bmeequities.marketandorder.bmegate.v1.6.retailflag2", ftypes.UINT8, nil, nil, nil, "Order/Quote only for retailers")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.retail_service_flag = ProtoField.new("Retail Service Flag", "bme.bmeequities.marketandorder.bmegate.v1.6.retailserviceflag", ftypes.UINT8, nil, nil, nil, "Availability of Retail Service for the security")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.round_lot = ProtoField.new("Round Lot", "bme.bmeequities.marketandorder.bmegate.v1.6.roundlot", ftypes.UINT32, nil, nil, nil, "Lot Size")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.secondary_exec_id = ProtoField.new("Secondary Exec Id", "bme.bmeequities.marketandorder.bmegate.v1.6.secondaryexecid", ftypes.UINT32, nil, nil, nil, "History number")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.secondary_exec_id_2 = ProtoField.new("Secondary Exec Id 2", "bme.bmeequities.marketandorder.bmegate.v1.6.secondaryexecid2", ftypes.UINT32, nil, nil, nil, "History number")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.secondary_order_id = ProtoField.new("Secondary Order Id", "bme.bmeequities.marketandorder.bmegate.v1.6.secondaryorderid", ftypes.UINT32, nil, nil, nil, "System Order Number")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.secondary_order_id_2 = ProtoField.new("Secondary Order Id 2", "bme.bmeequities.marketandorder.bmegate.v1.6.secondaryorderid2", ftypes.UINT32, nil, nil, nil, "System Order Number")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.security_code = ProtoField.new("Security Code", "bme.bmeequities.marketandorder.bmegate.v1.6.securitycode", ftypes.UINT32, nil, nil, nil, "Instrument (or Book) code")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.security_description = ProtoField.new("Security Description", "bme.bmeequities.marketandorder.bmegate.v1.6.securitydescription", ftypes.STRING)
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.security_group = ProtoField.new("Security Group", "bme.bmeequities.marketandorder.bmegate.v1.6.securitygroup", ftypes.STRING)
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.security_name = ProtoField.new("Security Name", "bme.bmeequities.marketandorder.bmegate.v1.6.securityname", ftypes.STRING)
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.security_status = ProtoField.new("Security Status", "bme.bmeequities.marketandorder.bmegate.v1.6.securitystatus", ftypes.STRING)
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.security_sub_type = ProtoField.new("Security Sub Type", "bme.bmeequities.marketandorder.bmegate.v1.6.securitysubtype", ftypes.STRING, nil, nil, nil, "Subtype")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.security_trading_status = ProtoField.new("Security Trading Status", "bme.bmeequities.marketandorder.bmegate.v1.6.securitytradingstatus", ftypes.UINT8)
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.security_type = ProtoField.new("Security Type", "bme.bmeequities.marketandorder.bmegate.v1.6.securitytype", ftypes.STRING)
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.self_match_prevention = ProtoField.new("Self Match Prevention", "bme.bmeequities.marketandorder.bmegate.v1.6.selfmatchprevention", ftypes.UINT8, nil, nil, nil, "Indicates whether the security admits self- match prevention")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.self_match_prevention_id = ProtoField.new("Self Match Prevention Id", "bme.bmeequities.marketandorder.bmegate.v1.6.selfmatchpreventionid", ftypes.UINT16)
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.self_match_prevention_id_2 = ProtoField.new("Self Match Prevention Id 2", "bme.bmeequities.marketandorder.bmegate.v1.6.selfmatchpreventionid2", ftypes.UINT16)
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.self_match_prevention_type = ProtoField.new("Self Match Prevention Type", "bme.bmeequities.marketandorder.bmegate.v1.6.selfmatchpreventiontype", ftypes.STRING)
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.self_match_prevention_type_2 = ProtoField.new("Self Match Prevention Type 2", "bme.bmeequities.marketandorder.bmegate.v1.6.selfmatchpreventiontype2", ftypes.STRING)
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.sequence_number = ProtoField.new("Sequence Number", "bme.bmeequities.marketandorder.bmegate.v1.6.sequencenumber", ftypes.UINT32, nil, nil, nil, "Message sequence number")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.sequence_number_to = ProtoField.new("Sequence Number To", "bme.bmeequities.marketandorder.bmegate.v1.6.sequencenumberto", ftypes.UINT32, nil, nil, nil, "Actual sequence number corresponding to the Snapshot")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.session_date = ProtoField.new("Session Date", "bme.bmeequities.marketandorder.bmegate.v1.6.sessiondate", ftypes.INT32)
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.session_reject_reason = ProtoField.new("Session Reject Reason", "bme.bmeequities.marketandorder.bmegate.v1.6.sessionrejectreason", ftypes.UINT8, nil, nil, nil, "Code indicating the rejection motive")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.settl_date = ProtoField.new("Settl Date", "bme.bmeequities.marketandorder.bmegate.v1.6.settldate", ftypes.INT32, nil, nil, nil, "Settlement date")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.settlement_system = ProtoField.new("Settlement System", "bme.bmeequities.marketandorder.bmegate.v1.6.settlementsystem", ftypes.STRING)
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.sicav_counterparty_member = ProtoField.new("Sicav Counterparty Member", "bme.bmeequities.marketandorder.bmegate.v1.6.sicavcounterpartymember", ftypes.STRING, nil, nil, nil, "SICAV/Fund Counterparty Member")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.sicav_fund_counterparty_side = ProtoField.new("Sicav Fund Counterparty Side", "bme.bmeequities.marketandorder.bmegate.v1.6.sicavfundcounterpartyside", ftypes.STRING, nil, nil, nil, "Indicates the side of the Counterparty member in a SICAV or Mutual Fund")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.side = ProtoField.new("Side", "bme.bmeequities.marketandorder.bmegate.v1.6.side", ftypes.STRING)
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.software_name = ProtoField.new("Software Name", "bme.bmeequities.marketandorder.bmegate.v1.6.softwarename", ftypes.STRING, nil, nil, nil, "Descriptive string of the software name used")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.sst_ipost = ProtoField.new("Sst Ipost", "bme.bmeequities.marketandorder.bmegate.v1.6.sstipost", ftypes.DOUBLE, nil, nil, nil, "SSTI posttransparency threshold")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.sst_ipre = ProtoField.new("Sst Ipre", "bme.bmeequities.marketandorder.bmegate.v1.6.sstipre", ftypes.DOUBLE, nil, nil, nil, "SSTI pretransparency threshold")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.static_price = ProtoField.new("Static Price", "bme.bmeequities.marketandorder.bmegate.v1.6.staticprice", ftypes.DOUBLE)
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.static_range_type = ProtoField.new("Static Range Type", "bme.bmeequities.marketandorder.bmegate.v1.6.staticrangetype", ftypes.STRING)
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.statistics_repeating_group = ProtoField.new("Statistics Repeating Group", "bme.bmeequities.marketandorder.bmegate.v1.6.statisticsrepeatinggroup", ftypes.STRING, nil, nil, nil, "Repeating group of the Statistics message, one entry per data value, DataCount entries")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.status = ProtoField.new("Status", "bme.bmeequities.marketandorder.bmegate.v1.6.status", ftypes.UINT8, nil, nil, nil, "Request accepted or rejected")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.strike_price = ProtoField.new("Strike Price", "bme.bmeequities.marketandorder.bmegate.v1.6.strikeprice", ftypes.DOUBLE, nil, nil, nil, "Exercise price. Only present for warrants")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.strike_value = ProtoField.new("Strike Value", "bme.bmeequities.marketandorder.bmegate.v1.6.strikevalue", ftypes.DOUBLE, nil, nil, nil, "Trading Unit. Number of shares for each security")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.sub_member = ProtoField.new("Sub Member", "bme.bmeequities.marketandorder.bmegate.v1.6.submember", ftypes.STRING, nil, nil, nil, "Submember code")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.sub_member_2 = ProtoField.new("Sub Member 2", "bme.bmeequities.marketandorder.bmegate.v1.6.submember2", ftypes.STRING, nil, nil, nil, "Submember code")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.sub_product = ProtoField.new("Sub Product", "bme.bmeequities.marketandorder.bmegate.v1.6.subproduct", ftypes.STRING, nil, nil, nil, "SubProduct")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.subscriptions = ProtoField.new("Subscriptions", "bme.bmeequities.marketandorder.bmegate.v1.6.subscriptions", ftypes.UINT8, nil, nil, nil, "Bit mask: 0: Snapshot mode (only relevant in the Market and Order channel) 1: Public orders (only relevant in the Market & Order channel) 2: Public trades (only relevant in the Market & Order channel) 3: RFQ information (only relevant in the Market & Order channel) and Indications of Interest (relevant in the Market & Order channel and in the Order channel) 4: Security List (only relevant in the Order channel) 5: Trading Session Status and News (only relevant in the Order channel) 6: Security Status / Family Status (only relevant in the Order channel) 7: Statistics (only relevant in the Order channel)")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.symbol = ProtoField.new("Symbol", "bme.bmeequities.marketandorder.bmegate.v1.6.symbol", ftypes.STRING)
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.symbol_isin = ProtoField.new("Symbol Isin", "bme.bmeequities.marketandorder.bmegate.v1.6.symbolisin", ftypes.STRING, nil, nil, nil, "Instrument ISIN")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.test_production_ind = ProtoField.new("Test Production Ind", "bme.bmeequities.marketandorder.bmegate.v1.6.testproductionind", ftypes.STRING, nil, nil, nil, "T: Test P: Production")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.text_c_58 = ProtoField.new("Text C 58", "bme.bmeequities.marketandorder.bmegate.v1.6.textc58", ftypes.STRING, nil, nil, nil, "Explanation of rejection")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.text_c_65 = ProtoField.new("Text C 65", "bme.bmeequities.marketandorder.bmegate.v1.6.textc65", ftypes.STRING, nil, nil, nil, "Explanation of rejection. When BusinessRejectReason = 31, the first two characters of this string will contain the specific sponsored access reject code as specified in \"Sponsored Access User Manual\"")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.time_in_force = ProtoField.new("Time In Force", "bme.bmeequities.marketandorder.bmegate.v1.6.timeinforce", ftypes.STRING, nil, nil, nil, "GTD orders are not supported")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.trad_ses_status = ProtoField.new("Trad Ses Status", "bme.bmeequities.marketandorder.bmegate.v1.6.tradsesstatus", ftypes.UINT8, nil, nil, nil, "Trading session status")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.trade_date_utc = ProtoField.new("Trade Date", "bme.bmeequities.marketandorder.bmegate.v1.6.tradedate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Trade date and time")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.trade_date = ProtoField.new("Trade Date", "bme.bmeequities.marketandorder.bmegate.v1.6.tradedate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Trade date and time")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.trade_price_condition = ProtoField.new("Trade Price Condition", "bme.bmeequities.marketandorder.bmegate.v1.6.tradepricecondition", ftypes.STRING, nil, nil, nil, "MMT 3.8")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.trade_session_date = ProtoField.new("Trade Session Date", "bme.bmeequities.marketandorder.bmegate.v1.6.tradesessiondate", ftypes.INT32)
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.trade_type = ProtoField.new("Trade Type", "bme.bmeequities.marketandorder.bmegate.v1.6.tradetype", ftypes.STRING)
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.trader = ProtoField.new("Trader", "bme.bmeequities.marketandorder.bmegate.v1.6.trader", ftypes.STRING)
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.trader_2 = ProtoField.new("Trader 2", "bme.bmeequities.marketandorder.bmegate.v1.6.trader2", ftypes.STRING, nil, nil, nil, "Trader")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.trading_obligation = ProtoField.new("Trading Obligation", "bme.bmeequities.marketandorder.bmegate.v1.6.tradingobligation", ftypes.UINT8, nil, nil, nil, "Trading obligation. Indicates whether the security has to be traded in a regulated exchange")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.trading_scope = ProtoField.new("Trading Scope", "bme.bmeequities.marketandorder.bmegate.v1.6.tradingscope", ftypes.UINT8)
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.trading_session_id = ProtoField.new("Trading Session Id", "bme.bmeequities.marketandorder.bmegate.v1.6.tradingsessionid", ftypes.UINT8, nil, nil, nil, "Trading mode")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.trading_session_sub_id = ProtoField.new("Trading Session Sub Id", "bme.bmeequities.marketandorder.bmegate.v1.6.tradingsessionsubid", ftypes.UINT8, nil, nil, nil, "Session phase")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.trading_unit = ProtoField.new("Trading Unit", "bme.bmeequities.marketandorder.bmegate.v1.6.tradingunit", ftypes.UINT8, nil, nil, nil, "Trading unit ID in the central systems")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.transaction_category = ProtoField.new("Transaction Category", "bme.bmeequities.marketandorder.bmegate.v1.6.transactioncategory", ftypes.STRING)
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.transaction_date_and_time_utc = ProtoField.new("Transaction Date And Time", "bme.bmeequities.marketandorder.bmegate.v1.6.transactiondateandtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Transaction Date and Time in nanoseconds since 1-jan-1970 UTC")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.transaction_date_and_time = ProtoField.new("Transaction Date And Time", "bme.bmeequities.marketandorder.bmegate.v1.6.transactiondateandtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Transaction Date and Time in nanoseconds since 1-jan-1970 UTC")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.trd_match_id = ProtoField.new("Trd Match Id", "bme.bmeequities.marketandorder.bmegate.v1.6.trdmatchid", ftypes.UINT32, nil, nil, nil, "System Trade Number")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.trigger_barrier = ProtoField.new("Trigger Barrier", "bme.bmeequities.marketandorder.bmegate.v1.6.triggerbarrier", ftypes.DOUBLE, nil, nil, nil, "Trigger Lower Barrier")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.trigger_upper_barrier = ProtoField.new("Trigger Upper Barrier", "bme.bmeequities.marketandorder.bmegate.v1.6.triggerupperbarrier", ftypes.DOUBLE)
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.underlying_currency = ProtoField.new("Underlying Currency", "bme.bmeequities.marketandorder.bmegate.v1.6.underlyingcurrency", ftypes.STRING, nil, nil, nil, "Underlying Strike Currency")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.underlying_isin = ProtoField.new("Underlying Isin", "bme.bmeequities.marketandorder.bmegate.v1.6.underlyingisin", ftypes.STRING, nil, nil, nil, "Underlying ISIN Code")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.underlying_symbol = ProtoField.new("Underlying Symbol", "bme.bmeequities.marketandorder.bmegate.v1.6.underlyingsymbol", ftypes.STRING)
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.username = ProtoField.new("Username", "bme.bmeequities.marketandorder.bmegate.v1.6.username", ftypes.STRING, nil, nil, nil, "Identifier of the user as assigned by BME")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.volume_float = ProtoField.new("Volume Float", "bme.bmeequities.marketandorder.bmegate.v1.6.volumefloat", ftypes.DOUBLE, nil, nil, nil, "Volume with decimal places")

-- Bme BmeEquities MarketAndOrder BmeGate 1.6 Framing
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.message = ProtoField.new("Message", "bme.bmeequities.marketandorder.bmegate.v1.6.message", ftypes.STRING, nil, nil, nil, "Bme BmeGate Message")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.message_header = ProtoField.new("Message Header", "bme.bmeequities.marketandorder.bmegate.v1.6.messageheader", ftypes.STRING, nil, nil, nil, "What every message carries, in either direction: its length and its type. Section 2.1 gives a published message a third field, the sequence number that lets a listener continue an interrupted session without gaps and without repeated messages, and the message tables state it as the message's own first field - which is where it is declared, since a client's Logon, Replay Request and Logout do not carry one")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.packet = ProtoField.new("Packet", "bme.bmeequities.marketandorder.bmegate.v1.6.packet", ftypes.STRING, nil, nil, nil, "A Bme binary feed carries no packet header of its own: section 2.1 states that every feed is a series of sequenced messages, each stating its own length, so a segment holds whole messages to its end")

-- Bme BmeEquities MarketAndOrder 1.6 Application Messages
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.business_message_reject_message = ProtoField.new("Business Message Reject Message", "bme.bmeequities.marketandorder.bmegate.v1.6.businessmessagerejectmessage", ftypes.STRING, nil, nil, nil, "It may be sent by the server to inform about the rejection of a supported message that is syntactically correct in an unsupported situation")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.execution_private_information_1_leg_buy_market_order_message = ProtoField.new("Execution Private Information 1 Leg Buy Market Order Message", "bme.bmeequities.marketandorder.bmegate.v1.6.executionprivateinformation1legbuymarketordermessage", ftypes.STRING, nil, nil, nil, "Sent by the server to inform about a trade where the user is involved as Buyer. In the order where the member is not involved, only the market information is sent, so that the application can update the books")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.execution_private_information_1_leg_sell_market_order_message = ProtoField.new("Execution Private Information 1 Leg Sell Market Order Message", "bme.bmeequities.marketandorder.bmegate.v1.6.executionprivateinformation1legsellmarketordermessage", ftypes.STRING, nil, nil, nil, "Sent by the server to inform about a trade where the user is involved as Seller. In the order where the member is not involved, only the market information is sent, so that the application can update the books")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.execution_private_information_2_legs_message = ProtoField.new("Execution Private Information 2 Legs Message", "bme.bmeequities.marketandorder.bmegate.v1.6.executionprivateinformation2legsmessage", ftypes.STRING, nil, nil, nil, "Sent by the server to inform about a trade where two orders of the user are involved both as Buyer and Seller")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.heartbeat_message = ProtoField.new("Heartbeat Message", "bme.bmeequities.marketandorder.bmegate.v1.6.heartbeatmessage", ftypes.STRING, nil, nil, nil, "The Heartbeat message is used by the Server to indicate that the communication is active. In the Heartbeat message, the SequenceNumber of the previously received message will be repeated")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.logon_message = ProtoField.new("Logon Message", "bme.bmeequities.marketandorder.bmegate.v1.6.logonmessage", ftypes.STRING, nil, nil, nil, "The Logon message is used to start a session by the client application")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.logon_response_message = ProtoField.new("Logon Response Message", "bme.bmeequities.marketandorder.bmegate.v1.6.logonresponsemessage", ftypes.STRING, nil, nil, nil, "The Logon Response message is used by the Server to accept a new session. In this message the sequence number will always be 0")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.logout_message = ProtoField.new("Logout Message", "bme.bmeequities.marketandorder.bmegate.v1.6.logoutmessage", ftypes.BYTES, nil, nil, nil, "The Logout message is used by the client application to request the end of a session")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.logout_response_message = ProtoField.new("Logout Response Message", "bme.bmeequities.marketandorder.bmegate.v1.6.logoutresponsemessage", ftypes.STRING, nil, nil, nil, "The Logout message is used by the Server to notify the end of a session, whether it is solicited or unsolicited. It may also be the answer to a failed logon attempt (see Logon message)")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.mass_orderquote_cancellation_completion_message = ProtoField.new("Mass Orderquote Cancellation Completion Message", "bme.bmeequities.marketandorder.bmegate.v1.6.massorderquotecancellationcompletionmessage", ftypes.STRING, nil, nil, nil, "Message reporting the completion of a valid mass order cancellation request. More than one message may be sent for a single RequestID")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.mass_orderquote_cancellation_message = ProtoField.new("Mass Orderquote Cancellation Message", "bme.bmeequities.marketandorder.bmegate.v1.6.massorderquotecancellationmessage", ftypes.STRING, nil, nil, nil, "Message sent by the client to request the cancellation of multiple orders and or quotes, based on the specified selection criteria")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.mass_orderquote_cancellation_reject_message = ProtoField.new("Mass Orderquote Cancellation Reject Message", "bme.bmeequities.marketandorder.bmegate.v1.6.massorderquotecancellationrejectmessage", ftypes.STRING, nil, nil, nil, "Message reporting the rejection of a mass order cancellation request. More than one message may be sent for a single RequestID")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.network_status_message = ProtoField.new("Network Status Message", "bme.bmeequities.marketandorder.bmegate.v1.6.networkstatusmessage", ftypes.STRING, nil, nil, nil, "Message sent by the server with information about the connectivity between the Server and the central systems. In the Network Status message, the SequenceNumber of the previously received message will be repeated")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.new_quote_message = ProtoField.new("New Quote Message", "bme.bmeequities.marketandorder.bmegate.v1.6.newquotemessage", ftypes.STRING, nil, nil, nil, "Message sent by the client application to create a new quote. A new quote by the same user on the same SecurityCode and with the same ClientDataID cancels the previous one")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.news_message = ProtoField.new("News Message", "bme.bmeequities.marketandorder.bmegate.v1.6.newsmessage", ftypes.STRING, nil, nil, nil, "Used by the Server to communicate a Market Surveillance or system-wide text message")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.order_and_quote_client_data_message = ProtoField.new("Order And Quote Client Data Message", "bme.bmeequities.marketandorder.bmegate.v1.6.orderandquoteclientdatamessage", ftypes.STRING, nil, nil, nil, "Sent by the client to set default attributes for subsequent orders and quotes. Please note that in Fixed Income it is possible to enter orders on behalf of other members (AccountMember), based on the corresponding brokerage permissions")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.order_and_quote_client_data_parameters_ack_nack_message = ProtoField.new("Order And Quote Client Data Parameters Ack Nack Message", "bme.bmeequities.marketandorder.bmegate.v1.6.orderandquoteclientdataparametersacknackmessage", ftypes.STRING, nil, nil, nil, "Sent by the server to confirm an Order and Quote Client Data Parameters message")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.order_book_clear_message = ProtoField.new("Order Book Clear Message", "bme.bmeequities.marketandorder.bmegate.v1.6.orderbookclearmessage", ftypes.STRING, nil, nil, nil, "Message sent by the UDP full-depth server whenever the information about order prices must be reset. In particular, it is sent by the server when the trading mode changes from auction to open market and vice versa")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.order_cancel_reject_message = ProtoField.new("Order Cancel Reject Message", "bme.bmeequities.marketandorder.bmegate.v1.6.ordercancelrejectmessage", ftypes.STRING, nil, nil, nil, "Sent by the server to inform about the rejection of a Simple order modification (MsgType = 0x47) or an Order cancellation request (MsgType = 0x46)")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.order_cancellation_market_member_message = ProtoField.new("Order Cancellation Market Member Message", "bme.bmeequities.marketandorder.bmegate.v1.6.ordercancellationmarketmembermessage", ftypes.STRING, nil, nil, nil, "Used by the Server to communicate information order cancellation. The same message is used in Full-Depth data feeds (for order cancellations of any user), in the Order Entry Server (for cancellations of user orders) and in the Market & Order Server (for order cancellations of any user)")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.order_cancellation_request_message = ProtoField.new("Order Cancellation Request Message", "bme.bmeequities.marketandorder.bmegate.v1.6.ordercancellationrequestmessage", ftypes.STRING, nil, nil, nil, "Message sent by the client to cancel an order. The field OrderID must contain a reference to the order that is to be cancelled")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.order_market_pre_transparency_information_message = ProtoField.new("Order Market Pre Transparency Information Message", "bme.bmeequities.marketandorder.bmegate.v1.6.ordermarketpretransparencyinformationmessage", ftypes.STRING, nil, nil, nil, "Used by the Server to communicate information about all active visible orders. During a session, any order is uniquely identified by the SecondaryOrderID")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.quote_cancellation_market_member_message = ProtoField.new("Quote Cancellation Market Member Message", "bme.bmeequities.marketandorder.bmegate.v1.6.quotecancellationmarketmembermessage", ftypes.STRING, nil, nil, nil, "Used by the Server to communicate information about quote cancellation. The same message is used in Full-Depth data feeds (for quote cancellations of any user), in the Order Entry Server (for cancellations of user quotes) and in the Market & Order Server (for quote cancellations of any user)")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.quote_cancellation_request_message = ProtoField.new("Quote Cancellation Request Message", "bme.bmeequities.marketandorder.bmegate.v1.6.quotecancellationrequestmessage", ftypes.STRING, nil, nil, nil, "Message sent by the client to cancel a quote")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.quote_market_pre_transparency_information_message = ProtoField.new("Quote Market Pre Transparency Information Message", "bme.bmeequities.marketandorder.bmegate.v1.6.quotemarketpretransparencyinformationmessage", ftypes.STRING, nil, nil, nil, "Used by the Server to communicate information about active quotes. In a session, a Quote is univoquely identified by its two orders: SecurityCode and SecondaryOrderID (buy order) and SecondaryOrderID2 (sell order)")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.quote_modification_request_message = ProtoField.new("Quote Modification Request Message", "bme.bmeequities.marketandorder.bmegate.v1.6.quotemodificationrequestmessage", ftypes.STRING, nil, nil, nil, "Message sent by the client to modify a quote. Field ClientDataID is required in RF to identify a quote")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.quote_status_message = ProtoField.new("Quote Status Message", "bme.bmeequities.marketandorder.bmegate.v1.6.quotestatusmessage", ftypes.STRING, nil, nil, nil, "Sent by the server to inform about the status of a Quote")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.reject_message = ProtoField.new("Reject Message", "bme.bmeequities.marketandorder.bmegate.v1.6.rejectmessage", ftypes.STRING, nil, nil, nil, "It may be sent by the server to inform about the rejection of an unsupported or syntactically incorrect message. In the Reject message, the SequenceNumber of the previously received message will be repeated")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.security_list_cancellation_report_message = ProtoField.new("Security List Cancellation Report Message", "bme.bmeequities.marketandorder.bmegate.v1.6.securitylistcancellationreportmessage", ftypes.STRING, nil, nil, nil, "Message sent by the server for cancelling previously defined securities")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.security_list_message = ProtoField.new("Security List Message", "bme.bmeequities.marketandorder.bmegate.v1.6.securitylistmessage", ftypes.STRING, nil, nil, nil, "Message sent by the server to provide the definition of one security. It shares the same layout as the Security List Update Report message, but with a different Message Type")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.security_list_update_report_message = ProtoField.new("Security List Update Report Message", "bme.bmeequities.marketandorder.bmegate.v1.6.securitylistupdatereportmessage", ftypes.STRING, nil, nil, nil, "Message sent by the server for reporting updates, during the session, to the security definition")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.security_status_message = ProtoField.new("Security Status Message", "bme.bmeequities.marketandorder.bmegate.v1.6.securitystatusmessage", ftypes.STRING, nil, nil, nil, "Message sent by the server to inform on the status of one security")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.simple_new_order_message = ProtoField.new("Simple New Order Message", "bme.bmeequities.marketandorder.bmegate.v1.6.simplenewordermessage", ftypes.STRING, nil, nil, nil, "Message sent by the client to enter a new order")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.simple_new_order_with_client_data_message = ProtoField.new("Simple New Order With Client Data Message", "bme.bmeequities.marketandorder.bmegate.v1.6.simpleneworderwithclientdatamessage", ftypes.STRING, nil, nil, nil, "Message sent by the client to enter a new order and, at the same time, the values for the Client Data parmeters. Note that no ClientDataID may be assigned")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.simple_order_modification_message = ProtoField.new("Simple Order Modification Message", "bme.bmeequities.marketandorder.bmegate.v1.6.simpleordermodificationmessage", ftypes.STRING, nil, nil, nil, "Message sent by the client to modify an order. The field OrderID must contain the client reference of the order that is to be modified")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.simple_order_modification_with_client_data_message = ProtoField.new("Simple Order Modification With Client Data Message", "bme.bmeequities.marketandorder.bmegate.v1.6.simpleordermodificationwithclientdatamessage", ftypes.STRING, nil, nil, nil, "Message sent by the client to modify an order. The field OrderID must contain the client reference of the order that is to be modified")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.simple_order_status_message = ProtoField.new("Simple Order Status Message", "bme.bmeequities.marketandorder.bmegate.v1.6.simpleorderstatusmessage", ftypes.STRING, nil, nil, nil, "Sent by the server to inform about the order status. Please note that the first fields of this message are the same as the ones for Order Market Pre- Transparency Information (Msg Type = 0x03) (see section 5.4.12)")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.statistics_message = ProtoField.new("Statistics Message", "bme.bmeequities.marketandorder.bmegate.v1.6.statisticsmessage", ftypes.STRING, nil, nil, nil, "Message sent by the server to inform about closing prices and other statistics")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.top_of_book_message = ProtoField.new("Top Of Book Message", "bme.bmeequities.marketandorder.bmegate.v1.6.topofbookmessage", ftypes.STRING, nil, nil, nil, "Used by the UDP Servers to communicate Top-of-book price information during auctions. When there is an indicative match price, the fields BidPx1 and AskPx1 will have the same value")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.trade_market_post_transparency_information_full_depth_message = ProtoField.new("Trade Market Post Transparency Information Full Depth Message", "bme.bmeequities.marketandorder.bmegate.v1.6.trademarketposttransparencyinformationfulldepthmessage", ftypes.STRING, nil, nil, nil, "Used by the server to communicate trade information related to trades resulting from order matching. The message also contains the situation in which the relevant orders will remain in the books")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.trade_market_post_transparency_information_top_of_book_message = ProtoField.new("Trade Market Post Transparency Information Top Of Book Message", "bme.bmeequities.marketandorder.bmegate.v1.6.trademarketposttransparencyinformationtopofbookmessage", ftypes.STRING, nil, nil, nil, "Used by the server to communicate trade information related to trades resulting from order matching in channels C/D and E/F. It is also used in channels A/B when the trade is the result of order matching at the end of an auction period (where only top-of-book information is shown)")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.trade_trade_amendment_or_cancellation_1_leg_buy_private_information_message = ProtoField.new("Trade Trade Amendment Or Cancellation 1 Leg Buy Private Information Message", "bme.bmeequities.marketandorder.bmegate.v1.6.tradetradeamendmentorcancellation1legbuyprivateinformationmessage", ftypes.STRING, nil, nil, nil, "Sent by the server to inform about a trade produced due to any reason other than order matching, also to inform about trades produced due to order matching in a Dark pool. The user is involved in the trade as Buyer. It is also sent to inform about the amendment or cancellation of whatever origin trade where the user is involved as Buyer. Shares the same layout as the next message")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.trade_trade_amendment_or_cancellation_1_leg_sell_private_information_message = ProtoField.new("Trade Trade Amendment Or Cancellation 1 Leg Sell Private Information Message", "bme.bmeequities.marketandorder.bmegate.v1.6.tradetradeamendmentorcancellation1legsellprivateinformationmessage", ftypes.STRING, nil, nil, nil, "Sent by the server to inform about a trade produced due to any reason other than order matching, also to inform about trades produced due to order matching in a Dark pool. The user is involved in the trade as Seller")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.trade_trade_amendment_or_cancellation_2_legs_private_information_message = ProtoField.new("Trade Trade Amendment Or Cancellation 2 Legs Private Information Message", "bme.bmeequities.marketandorder.bmegate.v1.6.tradetradeamendmentorcancellation2legsprivateinformationmessage", ftypes.STRING, nil, nil, nil, "Sent by the server to inform about a trade produced due to any reason other than order matching, also to inform about trades produced due to order matching in a Dark pool. The user is involved in the trade both as Buyer and Seller")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.trade_trade_amendment_or_cancellation_message = ProtoField.new("Trade Trade Amendment Or Cancellation Message", "bme.bmeequities.marketandorder.bmegate.v1.6.tradetradeamendmentorcancellationmessage", ftypes.STRING, nil, nil, nil, "Sent by the server to inform about a trade produced due to any reason other than order matching, also to inform about trades produced due to order matching in a Dark pool. In this message, all fields with the suffix 2 refer to the sell order, and the ones without the suffix refer either to both legs or the buy order")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.trading_session_status_message = ProtoField.new("Trading Session Status Message", "bme.bmeequities.marketandorder.bmegate.v1.6.tradingsessionstatusmessage", ftypes.STRING, nil, nil, nil, "Sent by the server to inform about the session status in each Trading Mode")

-- Bme BmeEquities MarketAndOrder BmeGate 1.6 Generated Fields
omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.statistics_repeating_group_index = ProtoField.new("Statistics Repeating Group Index", "bme.bmeequities.marketandorder.bmegate.v1.6.statisticsrepeatinggroupindex", ftypes.UINT16)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_bme_bmeequities_marketandorder_bmegate_v1_6.experts.undecoded = ProtoExpert.new("bme.bmeequities.marketandorder.bmegate.v1.6.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_bme_bmeequities_marketandorder_bmegate_v1_6.experts.trailing_bytes = ProtoExpert.new("bme.bmeequities.marketandorder.bmegate.v1.6.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_bme_bmeequities_marketandorder_bmegate_v1_6.experts.message_size_too_small = ProtoExpert.new("bme.bmeequities.marketandorder.bmegate.v1.6.messagesizetoosmall", "Message Size too small to reach the end of its Message Header", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Bme BmeEquities MarketAndOrder BmeGate 1.6 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
bme_bmeequities_marketandorder_bmegate_v1_6.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Bme BmeEquities MarketAndOrder BmeGate 1.6 Element Dissection Options
show.application_messages = true
show.structs = true
show.headers = true
show.indexes = true

-- Register Bme BmeEquities MarketAndOrder BmeGate 1.6 Show Options
omi_bme_bmeequities_marketandorder_bmegate_v1_6.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_bme_bmeequities_marketandorder_bmegate_v1_6.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

omi_bme_bmeequities_marketandorder_bmegate_v1_6.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_bme_bmeequities_marketandorder_bmegate_v1_6.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_bme_bmeequities_marketandorder_bmegate_v1_6.prefs.show_application_messages then
    show.application_messages = omi_bme_bmeequities_marketandorder_bmegate_v1_6.prefs.show_application_messages
  end
  if show.headers ~= omi_bme_bmeequities_marketandorder_bmegate_v1_6.prefs.show_headers then
    show.headers = omi_bme_bmeequities_marketandorder_bmegate_v1_6.prefs.show_headers
  end
  if show.structs ~= omi_bme_bmeequities_marketandorder_bmegate_v1_6.prefs.show_structs then
    show.structs = omi_bme_bmeequities_marketandorder_bmegate_v1_6.prefs.show_structs
  end
  if show.indexes ~= omi_bme_bmeequities_marketandorder_bmegate_v1_6.prefs.show_indexes then
    show.indexes = omi_bme_bmeequities_marketandorder_bmegate_v1_6.prefs.show_indexes
  end
  if bme_bmeequities_marketandorder_bmegate_v1_6.timestamp_format ~= omi_bme_bmeequities_marketandorder_bmegate_v1_6.prefs.timestamp_format then
    bme_bmeequities_marketandorder_bmegate_v1_6.timestamp_format = omi_bme_bmeequities_marketandorder_bmegate_v1_6.prefs.timestamp_format
  end
end


-----------------------------------------------------------------------
-- Declare Tree Item Methods
-----------------------------------------------------------------------

-- Fetched once, so a call skips looking its method up on the item
local tree = {
  add = TreeItem.add,
  add_le = TreeItem.add_le,
  set_len = TreeItem.set_len,
  append_text = TreeItem.append_text,
  set_generated = TreeItem.set_generated,
}


-----------------------------------------------------------------------
-- Protocol Functions
-----------------------------------------------------------------------


-- Mark a sized group whose fields read past its end; raise any other failure as it was
local function undecoded(failure, parent, expert, text)
  if not string.find(tostring(failure), "Range is out of bounds", 1, true) then
    error(failure, 0)
  end

  parent:add_proto_expert_info(expert, text)
end
-----------------------------------------------------------------------
-- Bme BmeEquities MarketAndOrder BmeGate 1.6 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Account

bme_bmeequities_marketandorder_bmegate_v1_6.account = {}

-- Size: Account
bme_bmeequities_marketandorder_bmegate_v1_6.account.size = 5

-- Display: Account
bme_bmeequities_marketandorder_bmegate_v1_6.account.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Account: No Value"
  end

  return "Account: "..value
end

-- Dissect: Account
bme_bmeequities_marketandorder_bmegate_v1_6.account.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.account.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz()
  else
    value = range:string()
  end

  local display = bme_bmeequities_marketandorder_bmegate_v1_6.account.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.account, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Account 2: Account

bme_bmeequities_marketandorder_bmegate_v1_6.account_2 = {}

-- Size: Account 2
bme_bmeequities_marketandorder_bmegate_v1_6.account_2.size = 5

-- Display: Account 2
bme_bmeequities_marketandorder_bmegate_v1_6.account_2.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Account 2: No Value"
  end

  return "Account 2: "..value
end

-- Dissect: Account 2
bme_bmeequities_marketandorder_bmegate_v1_6.account_2.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.account_2.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz()
  else
    value = range:string()
  end

  local display = bme_bmeequities_marketandorder_bmegate_v1_6.account_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.account_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Account Bolsa: Client code

bme_bmeequities_marketandorder_bmegate_v1_6.account_bolsa = {}

-- Size: Account Bolsa
bme_bmeequities_marketandorder_bmegate_v1_6.account_bolsa.size = 16

-- Display: Account Bolsa
bme_bmeequities_marketandorder_bmegate_v1_6.account_bolsa.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Account Bolsa: Not Specified"
  end

  return "Account Bolsa: "..value
end

-- Dissect: Account Bolsa
bme_bmeequities_marketandorder_bmegate_v1_6.account_bolsa.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.account_bolsa.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz()
  else
    value = range:string()
  end

  local display = bme_bmeequities_marketandorder_bmegate_v1_6.account_bolsa.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.account_bolsa, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Account Bolsa 2: Client code

bme_bmeequities_marketandorder_bmegate_v1_6.account_bolsa_2 = {}

-- Size: Account Bolsa 2
bme_bmeequities_marketandorder_bmegate_v1_6.account_bolsa_2.size = 16

-- Display: Account Bolsa 2
bme_bmeequities_marketandorder_bmegate_v1_6.account_bolsa_2.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Account Bolsa 2: No Value"
  end

  return "Account Bolsa 2: "..value
end

-- Dissect: Account Bolsa 2
bme_bmeequities_marketandorder_bmegate_v1_6.account_bolsa_2.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.account_bolsa_2.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz()
  else
    value = range:string()
  end

  local display = bme_bmeequities_marketandorder_bmegate_v1_6.account_bolsa_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.account_bolsa_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Account Type: Capacity Indicator

bme_bmeequities_marketandorder_bmegate_v1_6.account_type = {}

-- Size: Account Type
bme_bmeequities_marketandorder_bmegate_v1_6.account_type.size = 1

-- Parse: Account Type
bme_bmeequities_marketandorder_bmegate_v1_6.account_type.parse = TvbRange.string

-- Display: Account Type
bme_bmeequities_marketandorder_bmegate_v1_6.account_type.labels = {
  ["9"] = "Account Type: Retail Service Specialist (9)",
  ["8"] = "Account Type: Retail Customer Supported For Compatibility (8)",
  ["A"] = "Account Type: On Behalf Of Third Parties (A)",
  ["P"] = "Account Type: House Trader (P)",
  ["E"] = "Account Type: Specialist (E)",
}

bme_bmeequities_marketandorder_bmegate_v1_6.account_type.display = function(value)
  return bme_bmeequities_marketandorder_bmegate_v1_6.account_type.labels[value] or "Account Type: Unknown("..value..")"
end

-- Dissect: Account Type
bme_bmeequities_marketandorder_bmegate_v1_6.account_type.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.account_type.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.account_type.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.account_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.account_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Account Type 2: Capacity Indicator

bme_bmeequities_marketandorder_bmegate_v1_6.account_type_2 = {}

-- Size: Account Type 2
bme_bmeequities_marketandorder_bmegate_v1_6.account_type_2.size = 1

-- Parse: Account Type 2
bme_bmeequities_marketandorder_bmegate_v1_6.account_type_2.parse = TvbRange.string

-- Display: Account Type 2
bme_bmeequities_marketandorder_bmegate_v1_6.account_type_2.labels = {
  ["9"] = "Account Type 2: Retail Service Specialist (9)",
  ["A"] = "Account Type 2: On Behalf Of Third Parties (A)",
  ["P"] = "Account Type 2: House Trader (P)",
  ["E"] = "Account Type 2: Specialist (E)",
  ["8"] = "Account Type 2: Retail Customer Supported For Compatibility (8)",
}

bme_bmeequities_marketandorder_bmegate_v1_6.account_type_2.display = function(value)
  return bme_bmeequities_marketandorder_bmegate_v1_6.account_type_2.labels[value] or "Account Type 2: Unknown("..value..")"
end

-- Dissect: Account Type 2
bme_bmeequities_marketandorder_bmegate_v1_6.account_type_2.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.account_type_2.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.account_type_2.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.account_type_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.account_type_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Admission Requested By Issuer: Security request for admission to trading by the issuer

bme_bmeequities_marketandorder_bmegate_v1_6.admission_requested_by_issuer = {}

-- Size: Admission Requested By Issuer
bme_bmeequities_marketandorder_bmegate_v1_6.admission_requested_by_issuer.size = 1

-- Parse: Admission Requested By Issuer
bme_bmeequities_marketandorder_bmegate_v1_6.admission_requested_by_issuer.parse = TvbRange.uint

-- Display: Admission Requested By Issuer
bme_bmeequities_marketandorder_bmegate_v1_6.admission_requested_by_issuer.display = function(value)
  if value == 0 then
    return "Admission Requested By Issuer: False (0)"
  end
  if value == 1 then
    return "Admission Requested By Issuer: True (1)"
  end
  if value == 255 then
    return "Admission Requested By Issuer: No Value"
  end

  return "Admission Requested By Issuer: Unknown("..value..")"
end

-- Dissect: Admission Requested By Issuer
bme_bmeequities_marketandorder_bmegate_v1_6.admission_requested_by_issuer.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.admission_requested_by_issuer.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.admission_requested_by_issuer.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.admission_requested_by_issuer.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.admission_requested_by_issuer, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Adnt: Average Daily Number of Trades

bme_bmeequities_marketandorder_bmegate_v1_6.adnt = {}

-- Size: Adnt
bme_bmeequities_marketandorder_bmegate_v1_6.adnt.size = 8

-- Parse: Adnt
bme_bmeequities_marketandorder_bmegate_v1_6.adnt.parse = TvbRange.le_int64

-- Display: Adnt
bme_bmeequities_marketandorder_bmegate_v1_6.adnt.display = function(value)
  return "Adnt: "..value
end

-- Translate: Adnt
bme_bmeequities_marketandorder_bmegate_v1_6.adnt.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Adnt
bme_bmeequities_marketandorder_bmegate_v1_6.adnt.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.adnt.size
  local range = buffer(offset, length)
  local raw = bme_bmeequities_marketandorder_bmegate_v1_6.adnt.parse(range)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.adnt.translate(raw)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.adnt.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.adnt, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Adt: Average Daily Turnover

bme_bmeequities_marketandorder_bmegate_v1_6.adt = {}

-- Size: Adt
bme_bmeequities_marketandorder_bmegate_v1_6.adt.size = 8

-- Parse: Adt
bme_bmeequities_marketandorder_bmegate_v1_6.adt.parse = TvbRange.le_int64

-- Display: Adt
bme_bmeequities_marketandorder_bmegate_v1_6.adt.display = function(value)
  return "Adt: "..value
end

-- Translate: Adt
bme_bmeequities_marketandorder_bmegate_v1_6.adt.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Adt
bme_bmeequities_marketandorder_bmegate_v1_6.adt.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.adt.size
  local range = buffer(offset, length)
  local raw = bme_bmeequities_marketandorder_bmegate_v1_6.adt.parse(range)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.adt.translate(raw)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.adt.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.adt, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Aggressor Indicator: Passive or aggressive indicator

bme_bmeequities_marketandorder_bmegate_v1_6.aggressor_indicator = {}

-- Size: Aggressor Indicator
bme_bmeequities_marketandorder_bmegate_v1_6.aggressor_indicator.size = 1

-- Display: Aggressor Indicator
bme_bmeequities_marketandorder_bmegate_v1_6.aggressor_indicator.display = function(value)
  if value == "P" then
    return "Aggressor Indicator: Passive (P)"
  end
  if value == "A" then
    return "Aggressor Indicator: Aggresive (A)"
  end
  if value == " " then
    return "Aggressor Indicator: Not Applicable (<whitespace>)"
  end

  return "Aggressor Indicator: Unknown("..value..")"
end

-- Dissect: Aggressor Indicator
bme_bmeequities_marketandorder_bmegate_v1_6.aggressor_indicator.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.aggressor_indicator.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = bme_bmeequities_marketandorder_bmegate_v1_6.aggressor_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.aggressor_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Aggressor Indicator 2: Passive or aggressive indicator

bme_bmeequities_marketandorder_bmegate_v1_6.aggressor_indicator_2 = {}

-- Size: Aggressor Indicator 2
bme_bmeequities_marketandorder_bmegate_v1_6.aggressor_indicator_2.size = 1

-- Display: Aggressor Indicator 2
bme_bmeequities_marketandorder_bmegate_v1_6.aggressor_indicator_2.display = function(value)
  if value == "P" then
    return "Aggressor Indicator 2: Passive (P)"
  end
  if value == "A" then
    return "Aggressor Indicator 2: Aggressive (A)"
  end
  if value == " " then
    return "Aggressor Indicator 2: Not Applicable (<whitespace>)"
  end

  return "Aggressor Indicator 2: Unknown("..value..")"
end

-- Dissect: Aggressor Indicator 2
bme_bmeequities_marketandorder_bmegate_v1_6.aggressor_indicator_2.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.aggressor_indicator_2.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = bme_bmeequities_marketandorder_bmegate_v1_6.aggressor_indicator_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.aggressor_indicator_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Algo Flag: Algorithmic flag indicator

bme_bmeequities_marketandorder_bmegate_v1_6.algo_flag = {}

-- Size: Algo Flag
bme_bmeequities_marketandorder_bmegate_v1_6.algo_flag.size = 1

-- Parse: Algo Flag
bme_bmeequities_marketandorder_bmegate_v1_6.algo_flag.parse = TvbRange.uint

-- Display: Algo Flag
bme_bmeequities_marketandorder_bmegate_v1_6.algo_flag.display = function(value)
  if value == 0 then
    return "Algo Flag: False (0)"
  end
  if value == 1 then
    return "Algo Flag: True (1)"
  end
  if value == 255 then
    return "Algo Flag: No Value"
  end

  return "Algo Flag: Unknown("..value..")"
end

-- Dissect: Algo Flag
bme_bmeequities_marketandorder_bmegate_v1_6.algo_flag.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.algo_flag.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.algo_flag.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.algo_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.algo_flag, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Algorithmic Trade Indicator: Algorithmic flag indicator

bme_bmeequities_marketandorder_bmegate_v1_6.algorithmic_trade_indicator = {}

-- Size: Algorithmic Trade Indicator
bme_bmeequities_marketandorder_bmegate_v1_6.algorithmic_trade_indicator.size = 1

-- Parse: Algorithmic Trade Indicator
bme_bmeequities_marketandorder_bmegate_v1_6.algorithmic_trade_indicator.parse = TvbRange.uint

-- Display: Algorithmic Trade Indicator
bme_bmeequities_marketandorder_bmegate_v1_6.algorithmic_trade_indicator.display = function(value)
  if value == 0 then
    return "Algorithmic Trade Indicator: False (0)"
  end
  if value == 1 then
    return "Algorithmic Trade Indicator: True (1)"
  end
  if value == 255 then
    return "Algorithmic Trade Indicator: No Value"
  end

  return "Algorithmic Trade Indicator: Unknown("..value..")"
end

-- Dissect: Algorithmic Trade Indicator
bme_bmeequities_marketandorder_bmegate_v1_6.algorithmic_trade_indicator.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.algorithmic_trade_indicator.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.algorithmic_trade_indicator.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.algorithmic_trade_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.algorithmic_trade_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Algorithmic Trade Indicator 2: Algorithmic flag indicator

bme_bmeequities_marketandorder_bmegate_v1_6.algorithmic_trade_indicator_2 = {}

-- Size: Algorithmic Trade Indicator 2
bme_bmeequities_marketandorder_bmegate_v1_6.algorithmic_trade_indicator_2.size = 1

-- Parse: Algorithmic Trade Indicator 2
bme_bmeequities_marketandorder_bmegate_v1_6.algorithmic_trade_indicator_2.parse = TvbRange.uint

-- Display: Algorithmic Trade Indicator 2
bme_bmeequities_marketandorder_bmegate_v1_6.algorithmic_trade_indicator_2.display = function(value)
  if value == 0 then
    return "Algorithmic Trade Indicator 2: False (0)"
  end
  if value == 1 then
    return "Algorithmic Trade Indicator 2: True (1)"
  end
  if value == 255 then
    return "Algorithmic Trade Indicator 2: No Value"
  end

  return "Algorithmic Trade Indicator 2: Unknown("..value..")"
end

-- Dissect: Algorithmic Trade Indicator 2
bme_bmeequities_marketandorder_bmegate_v1_6.algorithmic_trade_indicator_2.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.algorithmic_trade_indicator_2.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.algorithmic_trade_indicator_2.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.algorithmic_trade_indicator_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.algorithmic_trade_indicator_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Alloc Text

bme_bmeequities_marketandorder_bmegate_v1_6.alloc_text = {}

-- Size: Alloc Text
bme_bmeequities_marketandorder_bmegate_v1_6.alloc_text.size = 18

-- Display: Alloc Text
bme_bmeequities_marketandorder_bmegate_v1_6.alloc_text.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Alloc Text: No Value"
  end

  return "Alloc Text: "..value
end

-- Dissect: Alloc Text
bme_bmeequities_marketandorder_bmegate_v1_6.alloc_text.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.alloc_text.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz()
  else
    value = range:string()
  end

  local display = bme_bmeequities_marketandorder_bmegate_v1_6.alloc_text.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.alloc_text, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Alloc Text 2

bme_bmeequities_marketandorder_bmegate_v1_6.alloc_text_2 = {}

-- Size: Alloc Text 2
bme_bmeequities_marketandorder_bmegate_v1_6.alloc_text_2.size = 18

-- Display: Alloc Text 2
bme_bmeequities_marketandorder_bmegate_v1_6.alloc_text_2.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Alloc Text 2: No Value"
  end

  return "Alloc Text 2: "..value
end

-- Dissect: Alloc Text 2
bme_bmeequities_marketandorder_bmegate_v1_6.alloc_text_2.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.alloc_text_2.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz()
  else
    value = range:string()
  end

  local display = bme_bmeequities_marketandorder_bmegate_v1_6.alloc_text_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.alloc_text_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Amended Trade Date: Date of the amended/cancelled trade

bme_bmeequities_marketandorder_bmegate_v1_6.amended_trade_date = {}

-- Size: Amended Trade Date
bme_bmeequities_marketandorder_bmegate_v1_6.amended_trade_date.size = 4

-- Parse: Amended Trade Date
bme_bmeequities_marketandorder_bmegate_v1_6.amended_trade_date.parse = TvbRange.le_int

-- Display: Amended Trade Date
bme_bmeequities_marketandorder_bmegate_v1_6.amended_trade_date.display = function(value)
  return string.format("Amended Trade Date: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: Amended Trade Date
bme_bmeequities_marketandorder_bmegate_v1_6.amended_trade_date.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.amended_trade_date.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.amended_trade_date.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.amended_trade_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.amended_trade_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Amended Trade Type: Trade type of the amended/cancelled trade

bme_bmeequities_marketandorder_bmegate_v1_6.amended_trade_type = {}

-- Size: Amended Trade Type
bme_bmeequities_marketandorder_bmegate_v1_6.amended_trade_type.size = 1

-- Parse: Amended Trade Type
bme_bmeequities_marketandorder_bmegate_v1_6.amended_trade_type.parse = TvbRange.string

-- Display: Amended Trade Type
bme_bmeequities_marketandorder_bmegate_v1_6.amended_trade_type.labels = {
  ["M"] = "Amended Trade Type: Market (M)",
  ["X"] = "Amended Trade Type: Cancellation (X)",
  ["T"] = "Amended Trade Type: Trade Amendment (T)",
  ["H"] = "Amended Trade Type: Block Trade (H)",
  ["1"] = "Amended Trade Type: Communicated Application (1)",
  ["2"] = "Amended Trade Type: Authorised Application Trades (2)",
  ["3"] = "Amended Trade Type: Authorised Application Corporate Interest (3)",
  ["4"] = "Amended Trade Type: Authorised Application Execution Of Contracts (4)",
  ["5"] = "Amended Trade Type: Authorised Application Other Causes (5)",
  ["6"] = "Amended Trade Type: Validation Communicated (6)",
  ["7"] = "Amended Trade Type: Authorised Validation Trades (7)",
  ["8"] = "Amended Trade Type: Authorised Validation Corporate Interest (8)",
  ["9"] = "Amended Trade Type: Authorised Validation Execution Of Contracts (9)",
  ["0"] = "Amended Trade Type: Authorised Validation Other Causes (0)",
  ["A"] = "Amended Trade Type: Transaction Between Members Communicated (A)",
  ["B"] = "Amended Trade Type: Transaction Between Members Trades (B)",
  ["C"] = "Amended Trade Type: Transaction Between Members Corporate Interest (C)",
  ["F"] = "Amended Trade Type: Transaction Between Members Execution Of Contracts (F)",
  ["G"] = "Amended Trade Type: Transaction Between Members Other Causes (G)",
  ["I"] = "Amended Trade Type: Application To Cater For A Linked Position (I)",
  ["J"] = "Amended Trade Type: Transaction To Cater For A Linked Position (J)",
  ["E"] = "Amended Trade Type: Transaction Of Exercise Of Options (E)",
  ["N"] = "Amended Trade Type: Public Share Bid Offer Type Transaction (N)",
  ["O"] = "Amended Trade Type: Public Share Ask Offer Type Transaction (O)",
  ["P"] = "Amended Trade Type: Public Share Subscription Offer Type Transaction (P)",
  ["L"] = "Amended Trade Type: Special Trades Delta Type (L)",
  ["a"] = "Amended Trade Type: Net Asset Value Special Trade D Plus 1 (a)",
  ["b"] = "Amended Trade Type: Net Asset Value Special Trade D Plus 2 (b)",
  ["c"] = "Amended Trade Type: Net Asset Value Special Trade D Plus 3 (c)",
  ["D"] = "Amended Trade Type: Application Without CCP (D)",
  ["K"] = "Amended Trade Type: Transaction Without CCP (K)",
  ["d"] = "Amended Trade Type: Investment Fund D Plus 1 (d)",
  ["e"] = "Amended Trade Type: Investment Fund D Plus 2 (e)",
  ["f"] = "Amended Trade Type: Investment Fund D Plus 3 (f)",
  ["W"] = "Amended Trade Type: VWAP (W)",
}

bme_bmeequities_marketandorder_bmegate_v1_6.amended_trade_type.display = function(value)
  return bme_bmeequities_marketandorder_bmegate_v1_6.amended_trade_type.labels[value] or "Amended Trade Type: Unknown("..value..")"
end

-- Dissect: Amended Trade Type
bme_bmeequities_marketandorder_bmegate_v1_6.amended_trade_type.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.amended_trade_type.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.amended_trade_type.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.amended_trade_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.amended_trade_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ask Orders 1: Sell number of orders

bme_bmeequities_marketandorder_bmegate_v1_6.ask_orders_1 = {}

-- Size: Ask Orders 1
bme_bmeequities_marketandorder_bmegate_v1_6.ask_orders_1.size = 2

-- Parse: Ask Orders 1
bme_bmeequities_marketandorder_bmegate_v1_6.ask_orders_1.parse = TvbRange.le_uint

-- Display: Ask Orders 1
bme_bmeequities_marketandorder_bmegate_v1_6.ask_orders_1.display = function(value)
  return "Ask Orders 1: "..value
end

-- Dissect: Ask Orders 1
bme_bmeequities_marketandorder_bmegate_v1_6.ask_orders_1.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.ask_orders_1.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.ask_orders_1.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.ask_orders_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.ask_orders_1, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ask Px 1: Sell price

bme_bmeequities_marketandorder_bmegate_v1_6.ask_px_1 = {}

-- Size: Ask Px 1
bme_bmeequities_marketandorder_bmegate_v1_6.ask_px_1.size = 8

-- Parse: Ask Px 1
bme_bmeequities_marketandorder_bmegate_v1_6.ask_px_1.parse = TvbRange.le_int64

-- Display: Ask Px 1
bme_bmeequities_marketandorder_bmegate_v1_6.ask_px_1.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Ask Px 1: Market Orders"
  end

  return "Ask Px 1: "..value
end

-- Translate: Ask Px 1
bme_bmeequities_marketandorder_bmegate_v1_6.ask_px_1.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/1000000
end

-- Dissect: Ask Px 1
bme_bmeequities_marketandorder_bmegate_v1_6.ask_px_1.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.ask_px_1.size
  local range = buffer(offset, length)
  local raw = bme_bmeequities_marketandorder_bmegate_v1_6.ask_px_1.parse(range)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.ask_px_1.translate(raw)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.ask_px_1.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.ask_px_1, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ask Size 1: Sell volume

bme_bmeequities_marketandorder_bmegate_v1_6.ask_size_1 = {}

-- Size: Ask Size 1
bme_bmeequities_marketandorder_bmegate_v1_6.ask_size_1.size = 4

-- Parse: Ask Size 1
bme_bmeequities_marketandorder_bmegate_v1_6.ask_size_1.parse = TvbRange.le_uint

-- Display: Ask Size 1
bme_bmeequities_marketandorder_bmegate_v1_6.ask_size_1.display = function(value)
  return "Ask Size 1: "..value
end

-- Dissect: Ask Size 1
bme_bmeequities_marketandorder_bmegate_v1_6.ask_size_1.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.ask_size_1.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.ask_size_1.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.ask_size_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.ask_size_1, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction End Time: Actual UTC time for the end of the auction

bme_bmeequities_marketandorder_bmegate_v1_6.auction_end_time = {}

-- Size: Auction End Time
bme_bmeequities_marketandorder_bmegate_v1_6.auction_end_time.size = 8

-- Parse: Auction End Time
bme_bmeequities_marketandorder_bmegate_v1_6.auction_end_time.parse = TvbRange.le_int64

-- Dissect: Auction End Time
bme_bmeequities_marketandorder_bmegate_v1_6.auction_end_time.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.auction_end_time.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.auction_end_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.auction_end_time
  if bme_bmeequities_marketandorder_bmegate_v1_6.timestamp_format == 3 then field = omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.auction_end_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Auction Origin: Auction type

bme_bmeequities_marketandorder_bmegate_v1_6.auction_origin = {}

-- Size: Auction Origin
bme_bmeequities_marketandorder_bmegate_v1_6.auction_origin.size = 1

-- Parse: Auction Origin
bme_bmeequities_marketandorder_bmegate_v1_6.auction_origin.parse = TvbRange.uint

-- Display: Auction Origin
bme_bmeequities_marketandorder_bmegate_v1_6.auction_origin.labels = {
  [0] = "Auction Origin: No Auction (0)",
  [100] = "Auction Origin: Manual Auction (100)",
  [101] = "Auction Origin: Opening Auction Is Extended (101)",
  [102] = "Auction Origin: Closing Auction Is Extended (102)",
  [103] = "Auction Origin: Volatility Auction (103)",
  [200] = "Auction Origin: Other (200)",
}

bme_bmeequities_marketandorder_bmegate_v1_6.auction_origin.display = function(value)
  return bme_bmeequities_marketandorder_bmegate_v1_6.auction_origin.labels[value] or "Auction Origin: Unknown("..value..")"
end

-- Dissect: Auction Origin
bme_bmeequities_marketandorder_bmegate_v1_6.auction_origin.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.auction_origin.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.auction_origin.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.auction_origin.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.auction_origin, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Trigger Price

bme_bmeequities_marketandorder_bmegate_v1_6.auction_trigger_price = {}

-- Size: Auction Trigger Price
bme_bmeequities_marketandorder_bmegate_v1_6.auction_trigger_price.size = 8

-- Parse: Auction Trigger Price
bme_bmeequities_marketandorder_bmegate_v1_6.auction_trigger_price.parse = TvbRange.le_int64

-- Display: Auction Trigger Price
bme_bmeequities_marketandorder_bmegate_v1_6.auction_trigger_price.display = function(value)
  return "Auction Trigger Price: "..value
end

-- Translate: Auction Trigger Price
bme_bmeequities_marketandorder_bmegate_v1_6.auction_trigger_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Auction Trigger Price
bme_bmeequities_marketandorder_bmegate_v1_6.auction_trigger_price.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.auction_trigger_price.size
  local range = buffer(offset, length)
  local raw = bme_bmeequities_marketandorder_bmegate_v1_6.auction_trigger_price.parse(range)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.auction_trigger_price.translate(raw)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.auction_trigger_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.auction_trigger_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Automatic Expiration

bme_bmeequities_marketandorder_bmegate_v1_6.automatic_expiration = {}

-- Size: Automatic Expiration
bme_bmeequities_marketandorder_bmegate_v1_6.automatic_expiration.size = 1

-- Parse: Automatic Expiration
bme_bmeequities_marketandorder_bmegate_v1_6.automatic_expiration.parse = TvbRange.uint

-- Display: Automatic Expiration
bme_bmeequities_marketandorder_bmegate_v1_6.automatic_expiration.display = function(value)
  if value == 0 then
    return "Automatic Expiration: False (0)"
  end
  if value == 1 then
    return "Automatic Expiration: True (1)"
  end
  if value == 255 then
    return "Automatic Expiration: No Value"
  end

  return "Automatic Expiration: Unknown("..value..")"
end

-- Dissect: Automatic Expiration
bme_bmeequities_marketandorder_bmegate_v1_6.automatic_expiration.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.automatic_expiration.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.automatic_expiration.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.automatic_expiration.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.automatic_expiration, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Automatic Order Filter Flag

bme_bmeequities_marketandorder_bmegate_v1_6.automatic_order_filter_flag = {}

-- Size: Automatic Order Filter Flag
bme_bmeequities_marketandorder_bmegate_v1_6.automatic_order_filter_flag.size = 1

-- Display: Automatic Order Filter Flag
bme_bmeequities_marketandorder_bmegate_v1_6.automatic_order_filter_flag.display = function(value)
  if value == "2" then
    return "Automatic Order Filter Flag: For Orders Entered By An Authorized Trader (2)"
  end
  if value == "g" then
    return "Automatic Order Filter Flag: For Authorized Arbitration Orders (g)"
  end
  if value == "C" then
    return "Automatic Order Filter Flag: For Orders Not Entered By An Authorized Trader (C)"
  end
  if value == " " then
    return "Automatic Order Filter Flag: Not Applicable (<whitespace>)"
  end

  return "Automatic Order Filter Flag: Unknown("..value..")"
end

-- Dissect: Automatic Order Filter Flag
bme_bmeequities_marketandorder_bmegate_v1_6.automatic_order_filter_flag.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.automatic_order_filter_flag.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = bme_bmeequities_marketandorder_bmegate_v1_6.automatic_order_filter_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.automatic_order_filter_flag, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Automatic Order Filter Flag 2

bme_bmeequities_marketandorder_bmegate_v1_6.automatic_order_filter_flag_2 = {}

-- Size: Automatic Order Filter Flag 2
bme_bmeequities_marketandorder_bmegate_v1_6.automatic_order_filter_flag_2.size = 1

-- Display: Automatic Order Filter Flag 2
bme_bmeequities_marketandorder_bmegate_v1_6.automatic_order_filter_flag_2.display = function(value)
  if value == "2" then
    return "Automatic Order Filter Flag 2: For Orders Entered By An Authorized Trader (2)"
  end
  if value == "g" then
    return "Automatic Order Filter Flag 2: For Authorized Arbitration Orders (g)"
  end
  if value == "C" then
    return "Automatic Order Filter Flag 2: For Orders Not Entered By An Authorized Trader (C)"
  end
  if value == " " then
    return "Automatic Order Filter Flag 2: Not Applicable (<whitespace>)"
  end

  return "Automatic Order Filter Flag 2: Unknown("..value..")"
end

-- Dissect: Automatic Order Filter Flag 2
bme_bmeequities_marketandorder_bmegate_v1_6.automatic_order_filter_flag_2.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.automatic_order_filter_flag_2.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = bme_bmeequities_marketandorder_bmegate_v1_6.automatic_order_filter_flag_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.automatic_order_filter_flag_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Average Quarterly Turnover

bme_bmeequities_marketandorder_bmegate_v1_6.average_quarterly_turnover = {}

-- Size: Average Quarterly Turnover
bme_bmeequities_marketandorder_bmegate_v1_6.average_quarterly_turnover.size = 8

-- Parse: Average Quarterly Turnover
bme_bmeequities_marketandorder_bmegate_v1_6.average_quarterly_turnover.parse = TvbRange.le_int64

-- Display: Average Quarterly Turnover
bme_bmeequities_marketandorder_bmegate_v1_6.average_quarterly_turnover.display = function(value)
  return "Average Quarterly Turnover: "..value
end

-- Translate: Average Quarterly Turnover
bme_bmeequities_marketandorder_bmegate_v1_6.average_quarterly_turnover.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Average Quarterly Turnover
bme_bmeequities_marketandorder_bmegate_v1_6.average_quarterly_turnover.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.average_quarterly_turnover.size
  local range = buffer(offset, length)
  local raw = bme_bmeequities_marketandorder_bmegate_v1_6.average_quarterly_turnover.parse(range)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.average_quarterly_turnover.translate(raw)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.average_quarterly_turnover.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.average_quarterly_turnover, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Barrier

bme_bmeequities_marketandorder_bmegate_v1_6.barrier = {}

-- Size: Barrier
bme_bmeequities_marketandorder_bmegate_v1_6.barrier.size = 8

-- Parse: Barrier
bme_bmeequities_marketandorder_bmegate_v1_6.barrier.parse = TvbRange.le_int64

-- Display: Barrier
bme_bmeequities_marketandorder_bmegate_v1_6.barrier.display = function(value)
  return "Barrier: "..value
end

-- Translate: Barrier
bme_bmeequities_marketandorder_bmegate_v1_6.barrier.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Barrier
bme_bmeequities_marketandorder_bmegate_v1_6.barrier.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.barrier.size
  local range = buffer(offset, length)
  local raw = bme_bmeequities_marketandorder_bmegate_v1_6.barrier.parse(range)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.barrier.translate(raw)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.barrier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.barrier, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Barrier 2: Second Barrier

bme_bmeequities_marketandorder_bmegate_v1_6.barrier_2 = {}

-- Size: Barrier 2
bme_bmeequities_marketandorder_bmegate_v1_6.barrier_2.size = 8

-- Parse: Barrier 2
bme_bmeequities_marketandorder_bmegate_v1_6.barrier_2.parse = TvbRange.le_int64

-- Display: Barrier 2
bme_bmeequities_marketandorder_bmegate_v1_6.barrier_2.display = function(value)
  return "Barrier 2: "..value
end

-- Translate: Barrier 2
bme_bmeequities_marketandorder_bmegate_v1_6.barrier_2.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Barrier 2
bme_bmeequities_marketandorder_bmegate_v1_6.barrier_2.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.barrier_2.size
  local range = buffer(offset, length)
  local raw = bme_bmeequities_marketandorder_bmegate_v1_6.barrier_2.parse(range)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.barrier_2.translate(raw)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.barrier_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.barrier_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Barrier Return

bme_bmeequities_marketandorder_bmegate_v1_6.barrier_return = {}

-- Size: Barrier Return
bme_bmeequities_marketandorder_bmegate_v1_6.barrier_return.size = 8

-- Parse: Barrier Return
bme_bmeequities_marketandorder_bmegate_v1_6.barrier_return.parse = TvbRange.le_int64

-- Display: Barrier Return
bme_bmeequities_marketandorder_bmegate_v1_6.barrier_return.display = function(value)
  return "Barrier Return: "..value
end

-- Translate: Barrier Return
bme_bmeequities_marketandorder_bmegate_v1_6.barrier_return.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Barrier Return
bme_bmeequities_marketandorder_bmegate_v1_6.barrier_return.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.barrier_return.size
  local range = buffer(offset, length)
  local raw = bme_bmeequities_marketandorder_bmegate_v1_6.barrier_return.parse(range)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.barrier_return.translate(raw)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.barrier_return.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.barrier_return, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Base Product

bme_bmeequities_marketandorder_bmegate_v1_6.base_product = {}

-- Size: Base Product
bme_bmeequities_marketandorder_bmegate_v1_6.base_product.size = 4

-- Display: Base Product
bme_bmeequities_marketandorder_bmegate_v1_6.base_product.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Base Product: No Value"
  end

  return "Base Product: "..value
end

-- Dissect: Base Product
bme_bmeequities_marketandorder_bmegate_v1_6.base_product.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.base_product.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz()
  else
    value = range:string()
  end

  local display = bme_bmeequities_marketandorder_bmegate_v1_6.base_product.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.base_product, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Benc Rfpt Flag: Benchmark or Reference Price Indicator MMT

bme_bmeequities_marketandorder_bmegate_v1_6.benc_rfpt_flag = {}

-- Size: Benc Rfpt Flag
bme_bmeequities_marketandorder_bmegate_v1_6.benc_rfpt_flag.size = 1

-- Parse: Benc Rfpt Flag
bme_bmeequities_marketandorder_bmegate_v1_6.benc_rfpt_flag.parse = TvbRange.string

-- Display: Benc Rfpt Flag
bme_bmeequities_marketandorder_bmegate_v1_6.benc_rfpt_flag.display = function(value)
  if value == " " then
    return "Benc Rfpt Flag: Normal Trade (<whitespace>)"
  end
  if value == "6" then
    return "Benc Rfpt Flag: Benchmark Trade Benc (6)"
  end
  if value == "3" then
    return "Benc Rfpt Flag: Reference Price Trade Rfpt (3)"
  end
  if value == "C" then
    return "Benc Rfpt Flag: Contingency Trade Cont (C)"
  end
  if value == "M" then
    return "Benc Rfpt Flag: Benc Cont (M)"
  end

  return "Benc Rfpt Flag: Unknown("..value..")"
end

-- Dissect: Benc Rfpt Flag
bme_bmeequities_marketandorder_bmegate_v1_6.benc_rfpt_flag.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.benc_rfpt_flag.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.benc_rfpt_flag.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.benc_rfpt_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.benc_rfpt_flag, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Orders 1: Buy number of orders

bme_bmeequities_marketandorder_bmegate_v1_6.bid_orders_1 = {}

-- Size: Bid Orders 1
bme_bmeequities_marketandorder_bmegate_v1_6.bid_orders_1.size = 2

-- Parse: Bid Orders 1
bme_bmeequities_marketandorder_bmegate_v1_6.bid_orders_1.parse = TvbRange.le_uint

-- Display: Bid Orders 1
bme_bmeequities_marketandorder_bmegate_v1_6.bid_orders_1.display = function(value)
  return "Bid Orders 1: "..value
end

-- Dissect: Bid Orders 1
bme_bmeequities_marketandorder_bmegate_v1_6.bid_orders_1.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.bid_orders_1.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.bid_orders_1.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.bid_orders_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.bid_orders_1, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Px 1: Buy price

bme_bmeequities_marketandorder_bmegate_v1_6.bid_px_1 = {}

-- Size: Bid Px 1
bme_bmeequities_marketandorder_bmegate_v1_6.bid_px_1.size = 8

-- Parse: Bid Px 1
bme_bmeequities_marketandorder_bmegate_v1_6.bid_px_1.parse = TvbRange.le_int64

-- Display: Bid Px 1
bme_bmeequities_marketandorder_bmegate_v1_6.bid_px_1.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Bid Px 1: Market Orders"
  end

  return "Bid Px 1: "..value
end

-- Translate: Bid Px 1
bme_bmeequities_marketandorder_bmegate_v1_6.bid_px_1.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/1000000
end

-- Dissect: Bid Px 1
bme_bmeequities_marketandorder_bmegate_v1_6.bid_px_1.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.bid_px_1.size
  local range = buffer(offset, length)
  local raw = bme_bmeequities_marketandorder_bmegate_v1_6.bid_px_1.parse(range)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.bid_px_1.translate(raw)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.bid_px_1.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.bid_px_1, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Size 1: Buy volume

bme_bmeequities_marketandorder_bmegate_v1_6.bid_size_1 = {}

-- Size: Bid Size 1
bme_bmeequities_marketandorder_bmegate_v1_6.bid_size_1.size = 4

-- Parse: Bid Size 1
bme_bmeequities_marketandorder_bmegate_v1_6.bid_size_1.parse = TvbRange.le_uint

-- Display: Bid Size 1
bme_bmeequities_marketandorder_bmegate_v1_6.bid_size_1.display = function(value)
  return "Bid Size 1: "..value
end

-- Dissect: Bid Size 1
bme_bmeequities_marketandorder_bmegate_v1_6.bid_size_1.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.bid_size_1.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.bid_size_1.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.bid_size_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.bid_size_1, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Block Oscilation Percentage: Price fluctuation on bid/ask spread midpoint for agreed blocks

bme_bmeequities_marketandorder_bmegate_v1_6.block_oscilation_percentage = {}

-- Size: Block Oscilation Percentage
bme_bmeequities_marketandorder_bmegate_v1_6.block_oscilation_percentage.size = 8

-- Parse: Block Oscilation Percentage
bme_bmeequities_marketandorder_bmegate_v1_6.block_oscilation_percentage.parse = TvbRange.le_int64

-- Display: Block Oscilation Percentage
bme_bmeequities_marketandorder_bmegate_v1_6.block_oscilation_percentage.display = function(value)
  return "Block Oscilation Percentage: "..value
end

-- Translate: Block Oscilation Percentage
bme_bmeequities_marketandorder_bmegate_v1_6.block_oscilation_percentage.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Block Oscilation Percentage
bme_bmeequities_marketandorder_bmegate_v1_6.block_oscilation_percentage.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.block_oscilation_percentage.size
  local range = buffer(offset, length)
  local raw = bme_bmeequities_marketandorder_bmegate_v1_6.block_oscilation_percentage.parse(range)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.block_oscilation_percentage.translate(raw)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.block_oscilation_percentage.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.block_oscilation_percentage, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Block Static Range: Static range for parametrised blocks

bme_bmeequities_marketandorder_bmegate_v1_6.block_static_range = {}

-- Size: Block Static Range
bme_bmeequities_marketandorder_bmegate_v1_6.block_static_range.size = 8

-- Parse: Block Static Range
bme_bmeequities_marketandorder_bmegate_v1_6.block_static_range.parse = TvbRange.le_int64

-- Display: Block Static Range
bme_bmeequities_marketandorder_bmegate_v1_6.block_static_range.display = function(value)
  return "Block Static Range: "..value
end

-- Translate: Block Static Range
bme_bmeequities_marketandorder_bmegate_v1_6.block_static_range.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Block Static Range
bme_bmeequities_marketandorder_bmegate_v1_6.block_static_range.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.block_static_range.size
  local range = buffer(offset, length)
  local raw = bme_bmeequities_marketandorder_bmegate_v1_6.block_static_range.parse(range)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.block_static_range.translate(raw)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.block_static_range.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.block_static_range, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bolsa Code: Bolsa code (Madrid, Barcelona, Bilbao, Valencia)

bme_bmeequities_marketandorder_bmegate_v1_6.bolsa_code = {}

-- Size: Bolsa Code
bme_bmeequities_marketandorder_bmegate_v1_6.bolsa_code.size = 1

-- Parse: Bolsa Code
bme_bmeequities_marketandorder_bmegate_v1_6.bolsa_code.parse = TvbRange.string

-- Display: Bolsa Code
bme_bmeequities_marketandorder_bmegate_v1_6.bolsa_code.labels = {
  ["3"] = "Bolsa Code: Valencia (3)",
  ["4"] = "Bolsa Code: Barcelona (4)",
  ["5"] = "Bolsa Code: Bilbao (5)",
  ["6"] = "Bolsa Code: Madrid (6)",
}

bme_bmeequities_marketandorder_bmegate_v1_6.bolsa_code.display = function(value)
  return bme_bmeequities_marketandorder_bmegate_v1_6.bolsa_code.labels[value] or "Bolsa Code: Unknown("..value..")"
end

-- Dissect: Bolsa Code
bme_bmeequities_marketandorder_bmegate_v1_6.bolsa_code.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.bolsa_code.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.bolsa_code.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.bolsa_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.bolsa_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bolsa Code 2: Bolsa code (Madrid, Barcelona, Bilbao, Valencia)

bme_bmeequities_marketandorder_bmegate_v1_6.bolsa_code_2 = {}

-- Size: Bolsa Code 2
bme_bmeequities_marketandorder_bmegate_v1_6.bolsa_code_2.size = 1

-- Parse: Bolsa Code 2
bme_bmeequities_marketandorder_bmegate_v1_6.bolsa_code_2.parse = TvbRange.string

-- Display: Bolsa Code 2
bme_bmeequities_marketandorder_bmegate_v1_6.bolsa_code_2.labels = {
  ["3"] = "Bolsa Code 2: Valencia (3)",
  ["4"] = "Bolsa Code 2: Barcelona (4)",
  ["5"] = "Bolsa Code 2: Bilbao (5)",
  ["6"] = "Bolsa Code 2: Madrid (6)",
}

bme_bmeequities_marketandorder_bmegate_v1_6.bolsa_code_2.display = function(value)
  return bme_bmeequities_marketandorder_bmegate_v1_6.bolsa_code_2.labels[value] or "Bolsa Code 2: Unknown("..value..")"
end

-- Dissect: Bolsa Code 2
bme_bmeequities_marketandorder_bmegate_v1_6.bolsa_code_2.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.bolsa_code_2.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.bolsa_code_2.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.bolsa_code_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.bolsa_code_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bonus Warrants With Active Bonus: Indicates whether the bonus is active or not (bonus)

bme_bmeequities_marketandorder_bmegate_v1_6.bonus_warrants_with_active_bonus = {}

-- Size: Bonus Warrants With Active Bonus
bme_bmeequities_marketandorder_bmegate_v1_6.bonus_warrants_with_active_bonus.size = 1

-- Parse: Bonus Warrants With Active Bonus
bme_bmeequities_marketandorder_bmegate_v1_6.bonus_warrants_with_active_bonus.parse = TvbRange.uint

-- Display: Bonus Warrants With Active Bonus
bme_bmeequities_marketandorder_bmegate_v1_6.bonus_warrants_with_active_bonus.display = function(value)
  if value == 0 then
    return "Bonus Warrants With Active Bonus: False (0)"
  end
  if value == 1 then
    return "Bonus Warrants With Active Bonus: True (1)"
  end
  if value == 255 then
    return "Bonus Warrants With Active Bonus: No Value"
  end

  return "Bonus Warrants With Active Bonus: Unknown("..value..")"
end

-- Dissect: Bonus Warrants With Active Bonus
bme_bmeequities_marketandorder_bmegate_v1_6.bonus_warrants_with_active_bonus.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.bonus_warrants_with_active_bonus.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.bonus_warrants_with_active_bonus.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.bonus_warrants_with_active_bonus.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.bonus_warrants_with_active_bonus, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Business Reject Reason: Reason for rejection

bme_bmeequities_marketandorder_bmegate_v1_6.business_reject_reason = {}

-- Size: Business Reject Reason
bme_bmeequities_marketandorder_bmegate_v1_6.business_reject_reason.size = 1

-- Parse: Business Reject Reason
bme_bmeequities_marketandorder_bmegate_v1_6.business_reject_reason.parse = TvbRange.uint

-- Display: Business Reject Reason
bme_bmeequities_marketandorder_bmegate_v1_6.business_reject_reason.labels = {
  [0] = "Business Reject Reason: Other (0)",
  [3] = "Business Reject Reason: Unsupported Message Type (3)",
  [30] = "Business Reject Reason: Invalid Client Data Id (30)",
  [31] = "Business Reject Reason: Sponsored Access (31)",
  [32] = "Business Reject Reason: Quote Operation Rejected (32)",
  [33] = "Business Reject Reason: Invalid Security (33)",
}

bme_bmeequities_marketandorder_bmegate_v1_6.business_reject_reason.display = function(value)
  return bme_bmeequities_marketandorder_bmegate_v1_6.business_reject_reason.labels[value] or "Business Reject Reason: Unknown("..value..")"
end

-- Dissect: Business Reject Reason
bme_bmeequities_marketandorder_bmegate_v1_6.business_reject_reason.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.business_reject_reason.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.business_reject_reason.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.business_reject_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.business_reject_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Buyer Bolsa Code: Stock Exchange code of the buyer

bme_bmeequities_marketandorder_bmegate_v1_6.buyer_bolsa_code = {}

-- Size: Buyer Bolsa Code
bme_bmeequities_marketandorder_bmegate_v1_6.buyer_bolsa_code.size = 1

-- Parse: Buyer Bolsa Code
bme_bmeequities_marketandorder_bmegate_v1_6.buyer_bolsa_code.parse = TvbRange.string

-- Display: Buyer Bolsa Code
bme_bmeequities_marketandorder_bmegate_v1_6.buyer_bolsa_code.labels = {
  ["3"] = "Buyer Bolsa Code: Valencia (3)",
  ["4"] = "Buyer Bolsa Code: Barcelona (4)",
  ["5"] = "Buyer Bolsa Code: Bilbao (5)",
  ["6"] = "Buyer Bolsa Code: Madrid (6)",
}

bme_bmeequities_marketandorder_bmegate_v1_6.buyer_bolsa_code.display = function(value)
  return bme_bmeequities_marketandorder_bmegate_v1_6.buyer_bolsa_code.labels[value] or "Buyer Bolsa Code: Unknown("..value..")"
end

-- Dissect: Buyer Bolsa Code
bme_bmeequities_marketandorder_bmegate_v1_6.buyer_bolsa_code.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.buyer_bolsa_code.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.buyer_bolsa_code.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.buyer_bolsa_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.buyer_bolsa_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ccp Code

bme_bmeequities_marketandorder_bmegate_v1_6.ccp_code = {}

-- Size: Ccp Code
bme_bmeequities_marketandorder_bmegate_v1_6.ccp_code.size = 1

-- Display: Ccp Code
bme_bmeequities_marketandorder_bmegate_v1_6.ccp_code.display = function(value)
  if value == "1" then
    return "Ccp Code: Bme Clearing… Others To Be Defined (1)"
  end
  if value == 0 or value == "0" then
    return "Ccp Code: Not Applicable"
  end

  return "Ccp Code: Unknown("..value..")"
end

-- Dissect: Ccp Code
bme_bmeequities_marketandorder_bmegate_v1_6.ccp_code.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.ccp_code.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = bme_bmeequities_marketandorder_bmegate_v1_6.ccp_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.ccp_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ccp Code 2: CCP Code

bme_bmeequities_marketandorder_bmegate_v1_6.ccp_code_2 = {}

-- Size: Ccp Code 2
bme_bmeequities_marketandorder_bmegate_v1_6.ccp_code_2.size = 1

-- Display: Ccp Code 2
bme_bmeequities_marketandorder_bmegate_v1_6.ccp_code_2.display = function(value)
  if value == "1" then
    return "Ccp Code 2: Bme Clearing… Others To Be Defined (1)"
  end
  if value == 0 or value == "0" then
    return "Ccp Code 2: Not Applicable"
  end

  return "Ccp Code 2: Unknown("..value..")"
end

-- Dissect: Ccp Code 2
bme_bmeequities_marketandorder_bmegate_v1_6.ccp_code_2.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.ccp_code_2.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = bme_bmeequities_marketandorder_bmegate_v1_6.ccp_code_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.ccp_code_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ccv: Securities Account code in CSD

bme_bmeequities_marketandorder_bmegate_v1_6.ccv = {}

-- Size: Ccv
bme_bmeequities_marketandorder_bmegate_v1_6.ccv.size = 20

-- Display: Ccv
bme_bmeequities_marketandorder_bmegate_v1_6.ccv.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Ccv: No Value"
  end

  return "Ccv: "..value
end

-- Dissect: Ccv
bme_bmeequities_marketandorder_bmegate_v1_6.ccv.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.ccv.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz()
  else
    value = range:string()
  end

  local display = bme_bmeequities_marketandorder_bmegate_v1_6.ccv.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.ccv, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ccv 2: Securities Account code in CSD

bme_bmeequities_marketandorder_bmegate_v1_6.ccv_2 = {}

-- Size: Ccv 2
bme_bmeequities_marketandorder_bmegate_v1_6.ccv_2.size = 20

-- Display: Ccv 2
bme_bmeequities_marketandorder_bmegate_v1_6.ccv_2.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Ccv 2: No Value"
  end

  return "Ccv 2: "..value
end

-- Dissect: Ccv 2
bme_bmeequities_marketandorder_bmegate_v1_6.ccv_2.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.ccv_2.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz()
  else
    value = range:string()
  end

  local display = bme_bmeequities_marketandorder_bmegate_v1_6.ccv_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.ccv_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cfi Code

bme_bmeequities_marketandorder_bmegate_v1_6.cfi_code = {}

-- Size: Cfi Code
bme_bmeequities_marketandorder_bmegate_v1_6.cfi_code.size = 6

-- Display: Cfi Code
bme_bmeequities_marketandorder_bmegate_v1_6.cfi_code.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Cfi Code: No Value"
  end

  return "Cfi Code: "..value
end

-- Dissect: Cfi Code
bme_bmeequities_marketandorder_bmegate_v1_6.cfi_code.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.cfi_code.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz()
  else
    value = range:string()
  end

  local display = bme_bmeequities_marketandorder_bmegate_v1_6.cfi_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.cfi_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Client Data Id: Client Data ID (to be used as a shortcode in orders and quotes). Valid values:
-- 1-65535 (in response messages, 0 means no ClientDataID used)

bme_bmeequities_marketandorder_bmegate_v1_6.client_data_id = {}

-- Size: Client Data Id
bme_bmeequities_marketandorder_bmegate_v1_6.client_data_id.size = 2

-- Parse: Client Data Id
bme_bmeequities_marketandorder_bmegate_v1_6.client_data_id.parse = TvbRange.le_uint

-- Display: Client Data Id
bme_bmeequities_marketandorder_bmegate_v1_6.client_data_id.display = function(value)
  -- Check if field has value
  if value == 0 then
    return "Client Data Id: No Value"
  end

  return "Client Data Id: "..value
end

-- Dissect: Client Data Id
bme_bmeequities_marketandorder_bmegate_v1_6.client_data_id.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.client_data_id.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.client_data_id.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.client_data_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.client_data_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Client Data Id 2: Client Data ID (to be used as a shortcode in orders and quotes). Valid values:
-- 1-65535 (in response messages, 0 means no ClientDataID used)

bme_bmeequities_marketandorder_bmegate_v1_6.client_data_id_2 = {}

-- Size: Client Data Id 2
bme_bmeequities_marketandorder_bmegate_v1_6.client_data_id_2.size = 2

-- Parse: Client Data Id 2
bme_bmeequities_marketandorder_bmegate_v1_6.client_data_id_2.parse = TvbRange.le_uint

-- Display: Client Data Id 2
bme_bmeequities_marketandorder_bmegate_v1_6.client_data_id_2.display = function(value)
  -- Check if field has value
  if value == 0 then
    return "Client Data Id 2: No Value"
  end

  return "Client Data Id 2: "..value
end

-- Dissect: Client Data Id 2
bme_bmeequities_marketandorder_bmegate_v1_6.client_data_id_2.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.client_data_id_2.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.client_data_id_2.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.client_data_id_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.client_data_id_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Client Data Reference: Free to use by clients

bme_bmeequities_marketandorder_bmegate_v1_6.client_data_reference = {}

-- Size: Client Data Reference
bme_bmeequities_marketandorder_bmegate_v1_6.client_data_reference.size = 15

-- Display: Client Data Reference
bme_bmeequities_marketandorder_bmegate_v1_6.client_data_reference.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Client Data Reference: No Value"
  end

  return "Client Data Reference: "..value
end

-- Dissect: Client Data Reference
bme_bmeequities_marketandorder_bmegate_v1_6.client_data_reference.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.client_data_reference.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz()
  else
    value = range:string()
  end

  local display = bme_bmeequities_marketandorder_bmegate_v1_6.client_data_reference.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.client_data_reference, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Client Id: Mifid II ClientID

bme_bmeequities_marketandorder_bmegate_v1_6.client_id = {}

-- Size: Client Id
bme_bmeequities_marketandorder_bmegate_v1_6.client_id.size = 4

-- Parse: Client Id
bme_bmeequities_marketandorder_bmegate_v1_6.client_id.parse = TvbRange.le_uint

-- Display: Client Id
bme_bmeequities_marketandorder_bmegate_v1_6.client_id.display = function(value)
  return "Client Id: "..value
end

-- Dissect: Client Id
bme_bmeequities_marketandorder_bmegate_v1_6.client_id.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.client_id.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.client_id.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.client_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.client_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Client Id 2: Mifid II ClientID

bme_bmeequities_marketandorder_bmegate_v1_6.client_id_2 = {}

-- Size: Client Id 2
bme_bmeequities_marketandorder_bmegate_v1_6.client_id_2.size = 4

-- Parse: Client Id 2
bme_bmeequities_marketandorder_bmegate_v1_6.client_id_2.parse = TvbRange.le_uint

-- Display: Client Id 2
bme_bmeequities_marketandorder_bmegate_v1_6.client_id_2.display = function(value)
  return "Client Id 2: "..value
end

-- Dissect: Client Id 2
bme_bmeequities_marketandorder_bmegate_v1_6.client_id_2.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.client_id_2.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.client_id_2.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.client_id_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.client_id_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Commodity Derivative Indicator

bme_bmeequities_marketandorder_bmegate_v1_6.commodity_derivative_indicator = {}

-- Size: Commodity Derivative Indicator
bme_bmeequities_marketandorder_bmegate_v1_6.commodity_derivative_indicator.size = 1

-- Parse: Commodity Derivative Indicator
bme_bmeequities_marketandorder_bmegate_v1_6.commodity_derivative_indicator.parse = TvbRange.string

-- Display: Commodity Derivative Indicator
bme_bmeequities_marketandorder_bmegate_v1_6.commodity_derivative_indicator.labels = {
  ["S"] = "Commodity Derivative Indicator: Commodity Derivative (S)",
  ["N"] = "Commodity Derivative Indicator: Non Derivative (N)",
  ["D"] = "Commodity Derivative Indicator: Derivative (D)",
}

bme_bmeequities_marketandorder_bmegate_v1_6.commodity_derivative_indicator.display = function(value)
  return bme_bmeequities_marketandorder_bmegate_v1_6.commodity_derivative_indicator.labels[value] or "Commodity Derivative Indicator: Unknown("..value..")"
end

-- Dissect: Commodity Derivative Indicator
bme_bmeequities_marketandorder_bmegate_v1_6.commodity_derivative_indicator.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.commodity_derivative_indicator.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.commodity_derivative_indicator.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.commodity_derivative_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.commodity_derivative_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Contract Multiplier: Conversion factor between price units and monetary units

bme_bmeequities_marketandorder_bmegate_v1_6.contract_multiplier = {}

-- Size: Contract Multiplier
bme_bmeequities_marketandorder_bmegate_v1_6.contract_multiplier.size = 8

-- Parse: Contract Multiplier
bme_bmeequities_marketandorder_bmegate_v1_6.contract_multiplier.parse = TvbRange.le_int64

-- Display: Contract Multiplier
bme_bmeequities_marketandorder_bmegate_v1_6.contract_multiplier.display = function(value)
  return "Contract Multiplier: "..value
end

-- Translate: Contract Multiplier
bme_bmeequities_marketandorder_bmegate_v1_6.contract_multiplier.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Contract Multiplier
bme_bmeequities_marketandorder_bmegate_v1_6.contract_multiplier.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.contract_multiplier.size
  local range = buffer(offset, length)
  local raw = bme_bmeequities_marketandorder_bmegate_v1_6.contract_multiplier.parse(range)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.contract_multiplier.translate(raw)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.contract_multiplier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.contract_multiplier, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cp Reg Type: Indicates if it is an institutional security or not

bme_bmeequities_marketandorder_bmegate_v1_6.cp_reg_type = {}

-- Size: Cp Reg Type
bme_bmeequities_marketandorder_bmegate_v1_6.cp_reg_type.size = 1

-- Parse: Cp Reg Type
bme_bmeequities_marketandorder_bmegate_v1_6.cp_reg_type.parse = TvbRange.uint

-- Display: Cp Reg Type
bme_bmeequities_marketandorder_bmegate_v1_6.cp_reg_type.display = function(value)
  if value == 0 then
    return "Cp Reg Type: False (0)"
  end
  if value == 1 then
    return "Cp Reg Type: True (1)"
  end
  if value == 255 then
    return "Cp Reg Type: No Value"
  end

  return "Cp Reg Type: Unknown("..value..")"
end

-- Dissect: Cp Reg Type
bme_bmeequities_marketandorder_bmegate_v1_6.cp_reg_type.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.cp_reg_type.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.cp_reg_type.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.cp_reg_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.cp_reg_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cross Id: Cross Trade Unique Identifier

bme_bmeequities_marketandorder_bmegate_v1_6.cross_id = {}

-- Size: Cross Id
bme_bmeequities_marketandorder_bmegate_v1_6.cross_id.size = 4

-- Parse: Cross Id
bme_bmeequities_marketandorder_bmegate_v1_6.cross_id.parse = TvbRange.le_uint

-- Display: Cross Id
bme_bmeequities_marketandorder_bmegate_v1_6.cross_id.display = function(value)
  return "Cross Id: "..value
end

-- Dissect: Cross Id
bme_bmeequities_marketandorder_bmegate_v1_6.cross_id.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.cross_id.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.cross_id.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.cross_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.cross_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cross Id 2: Cross Trade Unique Identifier

bme_bmeequities_marketandorder_bmegate_v1_6.cross_id_2 = {}

-- Size: Cross Id 2
bme_bmeequities_marketandorder_bmegate_v1_6.cross_id_2.size = 4

-- Parse: Cross Id 2
bme_bmeequities_marketandorder_bmegate_v1_6.cross_id_2.parse = TvbRange.le_uint

-- Display: Cross Id 2
bme_bmeequities_marketandorder_bmegate_v1_6.cross_id_2.display = function(value)
  return "Cross Id 2: "..value
end

-- Dissect: Cross Id 2
bme_bmeequities_marketandorder_bmegate_v1_6.cross_id_2.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.cross_id_2.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.cross_id_2.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.cross_id_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.cross_id_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Csdbic: BIC of the Central Securities Depositary

bme_bmeequities_marketandorder_bmegate_v1_6.csdbic = {}

-- Size: Csdbic
bme_bmeequities_marketandorder_bmegate_v1_6.csdbic.size = 11

-- Display: Csdbic
bme_bmeequities_marketandorder_bmegate_v1_6.csdbic.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Csdbic: No Value"
  end

  return "Csdbic: "..value
end

-- Dissect: Csdbic
bme_bmeequities_marketandorder_bmegate_v1_6.csdbic.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.csdbic.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz()
  else
    value = range:string()
  end

  local display = bme_bmeequities_marketandorder_bmegate_v1_6.csdbic.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.csdbic, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Csdbic 2: BIC of the Central Securities Depositary

bme_bmeequities_marketandorder_bmegate_v1_6.csdbic_2 = {}

-- Size: Csdbic 2
bme_bmeequities_marketandorder_bmegate_v1_6.csdbic_2.size = 11

-- Display: Csdbic 2
bme_bmeequities_marketandorder_bmegate_v1_6.csdbic_2.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Csdbic 2: No Value"
  end

  return "Csdbic 2: "..value
end

-- Dissect: Csdbic 2
bme_bmeequities_marketandorder_bmegate_v1_6.csdbic_2.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.csdbic_2.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz()
  else
    value = range:string()
  end

  local display = bme_bmeequities_marketandorder_bmegate_v1_6.csdbic_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.csdbic_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cta Liq: Securities Account code in CSD

bme_bmeequities_marketandorder_bmegate_v1_6.cta_liq = {}

-- Size: Cta Liq
bme_bmeequities_marketandorder_bmegate_v1_6.cta_liq.size = 35

-- Display: Cta Liq
bme_bmeequities_marketandorder_bmegate_v1_6.cta_liq.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Cta Liq: No Value"
  end

  return "Cta Liq: "..value
end

-- Dissect: Cta Liq
bme_bmeequities_marketandorder_bmegate_v1_6.cta_liq.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.cta_liq.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz()
  else
    value = range:string()
  end

  local display = bme_bmeequities_marketandorder_bmegate_v1_6.cta_liq.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.cta_liq, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cta Liq 2: Securities Account code in CSD

bme_bmeequities_marketandorder_bmegate_v1_6.cta_liq_2 = {}

-- Size: Cta Liq 2
bme_bmeequities_marketandorder_bmegate_v1_6.cta_liq_2.size = 35

-- Display: Cta Liq 2
bme_bmeequities_marketandorder_bmegate_v1_6.cta_liq_2.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Cta Liq 2: No Value"
  end

  return "Cta Liq 2: "..value
end

-- Dissect: Cta Liq 2
bme_bmeequities_marketandorder_bmegate_v1_6.cta_liq_2.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.cta_liq_2.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz()
  else
    value = range:string()
  end

  local display = bme_bmeequities_marketandorder_bmegate_v1_6.cta_liq_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.cta_liq_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Currency: Currency code

bme_bmeequities_marketandorder_bmegate_v1_6.currency = {}

-- Size: Currency
bme_bmeequities_marketandorder_bmegate_v1_6.currency.size = 3

-- Display: Currency
bme_bmeequities_marketandorder_bmegate_v1_6.currency.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Currency: No Value"
  end

  return "Currency: "..value
end

-- Dissect: Currency
bme_bmeequities_marketandorder_bmegate_v1_6.currency.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.currency.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz()
  else
    value = range:string()
  end

  local display = bme_bmeequities_marketandorder_bmegate_v1_6.currency.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.currency, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cxl Rej Reason: Rejection motive

bme_bmeequities_marketandorder_bmegate_v1_6.cxl_rej_reason = {}

-- Size: Cxl Rej Reason
bme_bmeequities_marketandorder_bmegate_v1_6.cxl_rej_reason.size = 1

-- Parse: Cxl Rej Reason
bme_bmeequities_marketandorder_bmegate_v1_6.cxl_rej_reason.parse = TvbRange.string

-- Display: Cxl Rej Reason
bme_bmeequities_marketandorder_bmegate_v1_6.cxl_rej_reason.labels = {
  ["1"] = "Cxl Rej Reason: By Trader (1)",
  ["3"] = "Cxl Rej Reason: By Supervisor (3)",
  ["4"] = "Cxl Rej Reason: Volume Modification Incorrect New Volume Total Volume Filled (4)",
  ["5"] = "Cxl Rej Reason: Not Executed Immediately (5)",
  ["6"] = "Cxl Rej Reason: Security Not Current Or Not Tradeable For This Member (6)",
  ["7"] = "Cxl Rej Reason: By Limits (7)",
  ["8"] = "Cxl Rej Reason: Cancelled By Market Status (8)",
  ["9"] = "Cxl Rej Reason: Invalid Data (9)",
  ["E"] = "Cxl Rej Reason: Disconnection Of The Client Application (E)",
  ["F"] = "Cxl Rej Reason: Quote Parameters Missing (F)",
  ["G"] = "Cxl Rej Reason: By Permissions (G)",
  ["H"] = "Cxl Rej Reason: Quote Or Cl Ord Id Incorrect (H)",
  ["Q"] = "Cxl Rej Reason: Quote Cancelled By Substitution (Q)",
  ["W"] = "Cxl Rej Reason: Not Prices For Processing The Order (W)",
  ["X"] = "Cxl Rej Reason: By End Of Validity Of The Order (X)",
  ["Z"] = "Cxl Rej Reason: Other (Z)",
  ["a"] = "Cxl Rej Reason: Not Authorized (a)",
  ["b"] = "Cxl Rej Reason: By Minimum Trading Volume (b)",
  ["c"] = "Cxl Rej Reason: Price Not According To The Size Typology (c)",
  ["d"] = "Cxl Rej Reason: The Order Volumemust Be A Multiple Of The Trading Lot Size (d)",
  ["e"] = "Cxl Rej Reason: Order Rejected For Triggering Auction (e)",
  ["f"] = "Cxl Rej Reason: By Quantity To Be Displayed (f)",
  ["g"] = "Cxl Rej Reason: Incorrect Price (g)",
  ["h"] = "Cxl Rej Reason: Incorrect Volume (h)",
  ["i"] = "Cxl Rej Reason: Incorrect Date (i)",
  ["j"] = "Cxl Rej Reason: Ioc Order Fails The Authorized Trader Filter (j)",
  ["k"] = "Cxl Rej Reason: By Contract Status (k)",
  ["m"] = "Cxl Rej Reason: Kill Button (m)",
  ["x"] = "Cxl Rej Reason: Invalid Ork Fields (x)",
}

bme_bmeequities_marketandorder_bmegate_v1_6.cxl_rej_reason.display = function(value)
  return bme_bmeequities_marketandorder_bmegate_v1_6.cxl_rej_reason.labels[value] or "Cxl Rej Reason: Unknown("..value..")"
end

-- Dissect: Cxl Rej Reason
bme_bmeequities_marketandorder_bmegate_v1_6.cxl_rej_reason.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.cxl_rej_reason.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.cxl_rej_reason.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.cxl_rej_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.cxl_rej_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cxl Rej Response To: Type of message responded to

bme_bmeequities_marketandorder_bmegate_v1_6.cxl_rej_response_to = {}

-- Size: Cxl Rej Response To
bme_bmeequities_marketandorder_bmegate_v1_6.cxl_rej_response_to.size = 1

-- Parse: Cxl Rej Response To
bme_bmeequities_marketandorder_bmegate_v1_6.cxl_rej_response_to.parse = TvbRange.string

-- Display: Cxl Rej Response To
bme_bmeequities_marketandorder_bmegate_v1_6.cxl_rej_response_to.labels = {
  ["1"] = "Cxl Rej Response To: Simple Order Modification (1)",
  ["2"] = "Cxl Rej Response To: Order Cancellation Request (2)",
}

bme_bmeequities_marketandorder_bmegate_v1_6.cxl_rej_response_to.display = function(value)
  return bme_bmeequities_marketandorder_bmegate_v1_6.cxl_rej_response_to.labels[value] or "Cxl Rej Response To: Unknown("..value..")"
end

-- Dissect: Cxl Rej Response To
bme_bmeequities_marketandorder_bmegate_v1_6.cxl_rej_response_to.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.cxl_rej_response_to.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.cxl_rej_response_to.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.cxl_rej_response_to.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.cxl_rej_response_to, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Data Code: Data field code

bme_bmeequities_marketandorder_bmegate_v1_6.data_code = {}

-- Size: Data Code
bme_bmeequities_marketandorder_bmegate_v1_6.data_code.size = 1

-- Parse: Data Code
bme_bmeequities_marketandorder_bmegate_v1_6.data_code.parse = TvbRange.string

-- Display: Data Code
bme_bmeequities_marketandorder_bmegate_v1_6.data_code.labels = {
  ["D"] = "Data Code: Average Price (D)",
  ["d"] = "Data Code: Previous Forward Price (d)",
  ["E"] = "Data Code: Published Cash Amount (E)",
  ["e"] = "Data Code: Order Modality Cash Amount (e)",
  ["f"] = "Data Code: End Of Session Indicator (f)",
  ["G"] = "Data Code: First (G)",
  ["H"] = "Data Code: High (H)",
  ["h"] = "Data Code: Maximum Bid (h)",
  ["J"] = "Data Code: Not Published Volume (J)",
  ["M"] = "Data Code: Last (M)",
  ["N"] = "Data Code: Number Of Trades (N)",
  ["Q"] = "Data Code: Previous Closing Price (Q)",
  ["R"] = "Data Code: Opening Volatility (R)",
  ["V"] = "Data Code: Published Volume (V)",
  ["v"] = "Data Code: Published Volume Order Modality (v)",
  ["W"] = "Data Code: Volume Of Last Trade (W)",
  ["Z"] = "Data Code: Low (Z)",
  ["z"] = "Data Code: Minimum Ask (z)",
  ["j"] = "Data Code: Closing Price (j)",
  ["k"] = "Data Code: Closing Yield (k)",
  ["l"] = "Data Code: Volatility (l)",
  ["m"] = "Data Code: Delta (m)",
  ["n"] = "Data Code: Forward Price (n)",
}

bme_bmeequities_marketandorder_bmegate_v1_6.data_code.display = function(value)
  return bme_bmeequities_marketandorder_bmegate_v1_6.data_code.labels[value] or "Data Code: Unknown("..value..")"
end

-- Dissect: Data Code
bme_bmeequities_marketandorder_bmegate_v1_6.data_code.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.data_code.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.data_code.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.data_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.data_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Data Count: Number of data values

bme_bmeequities_marketandorder_bmegate_v1_6.data_count = {}

-- Size: Data Count
bme_bmeequities_marketandorder_bmegate_v1_6.data_count.size = 1

-- Parse: Data Count
bme_bmeequities_marketandorder_bmegate_v1_6.data_count.parse = TvbRange.uint

-- Display: Data Count
bme_bmeequities_marketandorder_bmegate_v1_6.data_count.display = function(value)
  return "Data Count: "..value
end

-- Dissect: Data Count
bme_bmeequities_marketandorder_bmegate_v1_6.data_count.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.data_count.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.data_count.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.data_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.data_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Data Value: Data field value. Its type follows DataCode: P (price, 6 implicit decimals) for D, d,
-- G, H, h, M, Q, Z, z, j, k and n; V (volume, 6 implicit decimals) for J, V, v and W; A (amount, 4
-- implicit decimals) for E and e; R (rate, 4 implicit decimals) for l, m and R; U (unsigned
-- integer) for f (0 if not end of session) and N

bme_bmeequities_marketandorder_bmegate_v1_6.data_value = {}

-- Size: Data Value
bme_bmeequities_marketandorder_bmegate_v1_6.data_value.size = 8

-- Parse: Data Value
bme_bmeequities_marketandorder_bmegate_v1_6.data_value.parse = TvbRange.le_int64

-- Display: Data Value
bme_bmeequities_marketandorder_bmegate_v1_6.data_value.display = function(value)
  return "Data Value: "..value
end

-- Dissect: Data Value
bme_bmeequities_marketandorder_bmegate_v1_6.data_value.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.data_value.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.data_value.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.data_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.data_value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Dea Flag: Direct Electronic Access indicator

bme_bmeequities_marketandorder_bmegate_v1_6.dea_flag = {}

-- Size: Dea Flag
bme_bmeequities_marketandorder_bmegate_v1_6.dea_flag.size = 1

-- Parse: Dea Flag
bme_bmeequities_marketandorder_bmegate_v1_6.dea_flag.parse = TvbRange.uint

-- Display: Dea Flag
bme_bmeequities_marketandorder_bmegate_v1_6.dea_flag.display = function(value)
  if value == 0 then
    return "Dea Flag: False (0)"
  end
  if value == 1 then
    return "Dea Flag: True (1)"
  end
  if value == 255 then
    return "Dea Flag: No Value"
  end

  return "Dea Flag: Unknown("..value..")"
end

-- Dissect: Dea Flag
bme_bmeequities_marketandorder_bmegate_v1_6.dea_flag.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.dea_flag.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.dea_flag.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.dea_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.dea_flag, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Dea Flag 2: Direct Electronic Access indicator

bme_bmeequities_marketandorder_bmegate_v1_6.dea_flag_2 = {}

-- Size: Dea Flag 2
bme_bmeequities_marketandorder_bmegate_v1_6.dea_flag_2.size = 1

-- Parse: Dea Flag 2
bme_bmeequities_marketandorder_bmegate_v1_6.dea_flag_2.parse = TvbRange.uint

-- Display: Dea Flag 2
bme_bmeequities_marketandorder_bmegate_v1_6.dea_flag_2.display = function(value)
  if value == 0 then
    return "Dea Flag 2: False (0)"
  end
  if value == 1 then
    return "Dea Flag 2: True (1)"
  end
  if value == 255 then
    return "Dea Flag 2: No Value"
  end

  return "Dea Flag 2: Unknown("..value..")"
end

-- Dissect: Dea Flag 2
bme_bmeequities_marketandorder_bmegate_v1_6.dea_flag_2.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.dea_flag_2.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.dea_flag_2.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.dea_flag_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.dea_flag_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Decisor Id: MIFID II DecisorID

bme_bmeequities_marketandorder_bmegate_v1_6.decisor_id = {}

-- Size: Decisor Id
bme_bmeequities_marketandorder_bmegate_v1_6.decisor_id.size = 4

-- Parse: Decisor Id
bme_bmeequities_marketandorder_bmegate_v1_6.decisor_id.parse = TvbRange.le_uint

-- Display: Decisor Id
bme_bmeequities_marketandorder_bmegate_v1_6.decisor_id.display = function(value)
  return "Decisor Id: "..value
end

-- Dissect: Decisor Id
bme_bmeequities_marketandorder_bmegate_v1_6.decisor_id.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.decisor_id.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.decisor_id.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.decisor_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.decisor_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Decisor Id 2: MIFID II DecisorID

bme_bmeequities_marketandorder_bmegate_v1_6.decisor_id_2 = {}

-- Size: Decisor Id 2
bme_bmeequities_marketandorder_bmegate_v1_6.decisor_id_2.size = 4

-- Parse: Decisor Id 2
bme_bmeequities_marketandorder_bmegate_v1_6.decisor_id_2.parse = TvbRange.le_uint

-- Display: Decisor Id 2
bme_bmeequities_marketandorder_bmegate_v1_6.decisor_id_2.display = function(value)
  return "Decisor Id 2: "..value
end

-- Dissect: Decisor Id 2
bme_bmeequities_marketandorder_bmegate_v1_6.decisor_id_2.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.decisor_id_2.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.decisor_id_2.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.decisor_id_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.decisor_id_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Deferral Waiver

bme_bmeequities_marketandorder_bmegate_v1_6.deferral_waiver = {}

-- Size: Deferral Waiver
bme_bmeequities_marketandorder_bmegate_v1_6.deferral_waiver.size = 1

-- Parse: Deferral Waiver
bme_bmeequities_marketandorder_bmegate_v1_6.deferral_waiver.parse = TvbRange.string

-- Display: Deferral Waiver
bme_bmeequities_marketandorder_bmegate_v1_6.deferral_waiver.display = function(value)
  if value == " " then
    return "Deferral Waiver: Immediate Publication (<whitespace>)"
  end

  return "Deferral Waiver: Unknown("..value..")"
end

-- Dissect: Deferral Waiver
bme_bmeequities_marketandorder_bmegate_v1_6.deferral_waiver.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.deferral_waiver.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.deferral_waiver.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.deferral_waiver.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.deferral_waiver, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Designation: Trade situation

bme_bmeequities_marketandorder_bmegate_v1_6.designation = {}

-- Size: Designation
bme_bmeequities_marketandorder_bmegate_v1_6.designation.size = 1

-- Parse: Designation
bme_bmeequities_marketandorder_bmegate_v1_6.designation.parse = TvbRange.string

-- Display: Designation
bme_bmeequities_marketandorder_bmegate_v1_6.designation.labels = {
  ["1"] = "Designation: Trade During Open Market (1)",
  ["2"] = "Designation: Trade During Opening Auction (2)",
  ["3"] = "Designation: Trade During Closing Auction (3)",
  ["4"] = "Designation: Trade During Volatility Auction (4)",
  ["5"] = "Designation: Trade During Manual Auction (5)",
  ["6"] = "Designation: Trade During Opening Auction Extension (6)",
  ["7"] = "Designation: Trade During Closing Auction Extension (7)",
  ["8"] = "Designation: Trade During Tal Period (8)",
  ["C"] = "Designation: Trade In Spain At Mid Dark Book (C)",
}

bme_bmeequities_marketandorder_bmegate_v1_6.designation.display = function(value)
  return bme_bmeequities_marketandorder_bmegate_v1_6.designation.labels[value] or "Designation: Unknown("..value..")"
end

-- Dissect: Designation
bme_bmeequities_marketandorder_bmegate_v1_6.designation.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.designation.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.designation.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.designation.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.designation, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Display Qty: Visible pending volume

bme_bmeequities_marketandorder_bmegate_v1_6.display_qty = {}

-- Size: Display Qty
bme_bmeequities_marketandorder_bmegate_v1_6.display_qty.size = 4

-- Parse: Display Qty
bme_bmeequities_marketandorder_bmegate_v1_6.display_qty.parse = TvbRange.le_uint

-- Display: Display Qty
bme_bmeequities_marketandorder_bmegate_v1_6.display_qty.display = function(value)
  return "Display Qty: "..value
end

-- Dissect: Display Qty
bme_bmeequities_marketandorder_bmegate_v1_6.display_qty.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.display_qty.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.display_qty.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.display_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.display_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Display Qty 2: Visible pending volume

bme_bmeequities_marketandorder_bmegate_v1_6.display_qty_2 = {}

-- Size: Display Qty 2
bme_bmeequities_marketandorder_bmegate_v1_6.display_qty_2.size = 4

-- Parse: Display Qty 2
bme_bmeequities_marketandorder_bmegate_v1_6.display_qty_2.parse = TvbRange.le_uint

-- Display: Display Qty 2
bme_bmeequities_marketandorder_bmegate_v1_6.display_qty_2.display = function(value)
  return "Display Qty 2: "..value
end

-- Dissect: Display Qty 2
bme_bmeequities_marketandorder_bmegate_v1_6.display_qty_2.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.display_qty_2.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.display_qty_2.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.display_qty_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.display_qty_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Double Volume Cap Reached

bme_bmeequities_marketandorder_bmegate_v1_6.double_volume_cap_reached = {}

-- Size: Double Volume Cap Reached
bme_bmeequities_marketandorder_bmegate_v1_6.double_volume_cap_reached.size = 1

-- Parse: Double Volume Cap Reached
bme_bmeequities_marketandorder_bmegate_v1_6.double_volume_cap_reached.parse = TvbRange.uint

-- Display: Double Volume Cap Reached
bme_bmeequities_marketandorder_bmegate_v1_6.double_volume_cap_reached.display = function(value)
  if value == 0 then
    return "Double Volume Cap Reached: False (0)"
  end
  if value == 1 then
    return "Double Volume Cap Reached: True (1)"
  end
  if value == 255 then
    return "Double Volume Cap Reached: No Value"
  end

  return "Double Volume Cap Reached: Unknown("..value..")"
end

-- Dissect: Double Volume Cap Reached
bme_bmeequities_marketandorder_bmegate_v1_6.double_volume_cap_reached.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.double_volume_cap_reached.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.double_volume_cap_reached.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.double_volume_cap_reached.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.double_volume_cap_reached, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Dynamic Price Oscilation Percentage: Percentage of dynamic range

bme_bmeequities_marketandorder_bmegate_v1_6.dynamic_price_oscilation_percentage = {}

-- Size: Dynamic Price Oscilation Percentage
bme_bmeequities_marketandorder_bmegate_v1_6.dynamic_price_oscilation_percentage.size = 8

-- Parse: Dynamic Price Oscilation Percentage
bme_bmeequities_marketandorder_bmegate_v1_6.dynamic_price_oscilation_percentage.parse = TvbRange.le_int64

-- Display: Dynamic Price Oscilation Percentage
bme_bmeequities_marketandorder_bmegate_v1_6.dynamic_price_oscilation_percentage.display = function(value)
  return "Dynamic Price Oscilation Percentage: "..value
end

-- Translate: Dynamic Price Oscilation Percentage
bme_bmeequities_marketandorder_bmegate_v1_6.dynamic_price_oscilation_percentage.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Dynamic Price Oscilation Percentage
bme_bmeequities_marketandorder_bmegate_v1_6.dynamic_price_oscilation_percentage.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.dynamic_price_oscilation_percentage.size
  local range = buffer(offset, length)
  local raw = bme_bmeequities_marketandorder_bmegate_v1_6.dynamic_price_oscilation_percentage.parse(range)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.dynamic_price_oscilation_percentage.translate(raw)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.dynamic_price_oscilation_percentage.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.dynamic_price_oscilation_percentage, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Dynamic Range Multiplier

bme_bmeequities_marketandorder_bmegate_v1_6.dynamic_range_multiplier = {}

-- Size: Dynamic Range Multiplier
bme_bmeequities_marketandorder_bmegate_v1_6.dynamic_range_multiplier.size = 1

-- Parse: Dynamic Range Multiplier
bme_bmeequities_marketandorder_bmegate_v1_6.dynamic_range_multiplier.parse = TvbRange.uint

-- Display: Dynamic Range Multiplier
bme_bmeequities_marketandorder_bmegate_v1_6.dynamic_range_multiplier.display = function(value)
  return "Dynamic Range Multiplier: "..value
end

-- Dissect: Dynamic Range Multiplier
bme_bmeequities_marketandorder_bmegate_v1_6.dynamic_range_multiplier.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.dynamic_range_multiplier.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.dynamic_range_multiplier.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.dynamic_range_multiplier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.dynamic_range_multiplier, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Effective Amount Filters Routed Orders: Effective amount for filters for routed orders

bme_bmeequities_marketandorder_bmegate_v1_6.effective_amount_filters_routed_orders = {}

-- Size: Effective Amount Filters Routed Orders
bme_bmeequities_marketandorder_bmegate_v1_6.effective_amount_filters_routed_orders.size = 8

-- Parse: Effective Amount Filters Routed Orders
bme_bmeequities_marketandorder_bmegate_v1_6.effective_amount_filters_routed_orders.parse = TvbRange.le_int64

-- Display: Effective Amount Filters Routed Orders
bme_bmeequities_marketandorder_bmegate_v1_6.effective_amount_filters_routed_orders.display = function(value)
  return "Effective Amount Filters Routed Orders: "..value
end

-- Translate: Effective Amount Filters Routed Orders
bme_bmeequities_marketandorder_bmegate_v1_6.effective_amount_filters_routed_orders.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Effective Amount Filters Routed Orders
bme_bmeequities_marketandorder_bmegate_v1_6.effective_amount_filters_routed_orders.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.effective_amount_filters_routed_orders.size
  local range = buffer(offset, length)
  local raw = bme_bmeequities_marketandorder_bmegate_v1_6.effective_amount_filters_routed_orders.parse(range)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.effective_amount_filters_routed_orders.translate(raw)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.effective_amount_filters_routed_orders.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.effective_amount_filters_routed_orders, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Entry Date: System order entry date (when System Order Number was assigned)

bme_bmeequities_marketandorder_bmegate_v1_6.entry_date = {}

-- Size: Entry Date
bme_bmeequities_marketandorder_bmegate_v1_6.entry_date.size = 4

-- Parse: Entry Date
bme_bmeequities_marketandorder_bmegate_v1_6.entry_date.parse = TvbRange.le_int

-- Display: Entry Date
bme_bmeequities_marketandorder_bmegate_v1_6.entry_date.display = function(value)
  return string.format("Entry Date: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: Entry Date
bme_bmeequities_marketandorder_bmegate_v1_6.entry_date.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.entry_date.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.entry_date.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.entry_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.entry_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Entry Date 2: System order entry date (when System Order Number was assigned)

bme_bmeequities_marketandorder_bmegate_v1_6.entry_date_2 = {}

-- Size: Entry Date 2
bme_bmeequities_marketandorder_bmegate_v1_6.entry_date_2.size = 4

-- Parse: Entry Date 2
bme_bmeequities_marketandorder_bmegate_v1_6.entry_date_2.parse = TvbRange.le_int

-- Display: Entry Date 2
bme_bmeequities_marketandorder_bmegate_v1_6.entry_date_2.display = function(value)
  return string.format("Entry Date 2: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: Entry Date 2
bme_bmeequities_marketandorder_bmegate_v1_6.entry_date_2.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.entry_date_2.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.entry_date_2.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.entry_date_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.entry_date_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Environment Code

bme_bmeequities_marketandorder_bmegate_v1_6.environment_code = {}

-- Size: Environment Code
bme_bmeequities_marketandorder_bmegate_v1_6.environment_code.size = 2

-- Display: Environment Code
bme_bmeequities_marketandorder_bmegate_v1_6.environment_code.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Environment Code: No Value"
  end

  return "Environment Code: "..value
end

-- Dissect: Environment Code
bme_bmeequities_marketandorder_bmegate_v1_6.environment_code.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.environment_code.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz()
  else
    value = range:string()
  end

  local display = bme_bmeequities_marketandorder_bmegate_v1_6.environment_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.environment_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Exec Ref Id: System Trade Number of the amended/cancelled trade

bme_bmeequities_marketandorder_bmegate_v1_6.exec_ref_id = {}

-- Size: Exec Ref Id
bme_bmeequities_marketandorder_bmegate_v1_6.exec_ref_id.size = 4

-- Parse: Exec Ref Id
bme_bmeequities_marketandorder_bmegate_v1_6.exec_ref_id.parse = TvbRange.le_uint

-- Display: Exec Ref Id
bme_bmeequities_marketandorder_bmegate_v1_6.exec_ref_id.display = function(value)
  return "Exec Ref Id: "..value
end

-- Dissect: Exec Ref Id
bme_bmeequities_marketandorder_bmegate_v1_6.exec_ref_id.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.exec_ref_id.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.exec_ref_id.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.exec_ref_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.exec_ref_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Exec Type: Confirmation type

bme_bmeequities_marketandorder_bmegate_v1_6.exec_type = {}

-- Size: Exec Type
bme_bmeequities_marketandorder_bmegate_v1_6.exec_type.size = 1

-- Parse: Exec Type
bme_bmeequities_marketandorder_bmegate_v1_6.exec_type.parse = TvbRange.string

-- Display: Exec Type
bme_bmeequities_marketandorder_bmegate_v1_6.exec_type.labels = {
  ["A"] = "Exec Type: New Order Confirmation (A)",
  ["B"] = "Exec Type: Order Cancellation (B)",
  ["C"] = "Exec Type: Order Refresh Due To Change Of Book (C)",
  ["M"] = "Exec Type: Order Modification (M)",
  ["G"] = "Exec Type: Order Modification Deleting Intermediated Member (G)",
  ["F"] = "Exec Type: Order Modification Changing Intermediated Member (F)",
  ["R"] = "Exec Type: Order Refresh (R)",
  ["D"] = "Exec Type: Stop Order Triggered At The Close Order Activation (D)",
  ["8"] = "Exec Type: Order Rejection (8)",
  ["N"] = "Exec Type: Order Pending Validation (N)",
  ["P"] = "Exec Type: Order Modification Pending Validation (P)",
  ["V"] = "Exec Type: Order Refresh Due To New Display Qty (V)",
  ["I"] = "Exec Type: Beginning Of Day Order Refresh (I)",
  ["X"] = "Exec Type: Expired Order (X)",
  ["W"] = "Exec Type: Order Status (W)",
}

bme_bmeequities_marketandorder_bmegate_v1_6.exec_type.display = function(value)
  return bme_bmeequities_marketandorder_bmegate_v1_6.exec_type.labels[value] or "Exec Type: Unknown("..value..")"
end

-- Dissect: Exec Type
bme_bmeequities_marketandorder_bmegate_v1_6.exec_type.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.exec_type.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.exec_type.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.exec_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.exec_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Exec Type 2: Confirmation type

bme_bmeequities_marketandorder_bmegate_v1_6.exec_type_2 = {}

-- Size: Exec Type 2
bme_bmeequities_marketandorder_bmegate_v1_6.exec_type_2.size = 1

-- Parse: Exec Type 2
bme_bmeequities_marketandorder_bmegate_v1_6.exec_type_2.parse = TvbRange.string

-- Display: Exec Type 2
bme_bmeequities_marketandorder_bmegate_v1_6.exec_type_2.labels = {
  ["A"] = "Exec Type 2: New Order Confirmation (A)",
  ["B"] = "Exec Type 2: Order Cancellation (B)",
  ["M"] = "Exec Type 2: Order Modification (M)",
  ["R"] = "Exec Type 2: Order Refresh (R)",
  ["8"] = "Exec Type 2: Order Rejection (8)",
  ["X"] = "Exec Type 2: Expired Order (X)",
  ["W"] = "Exec Type 2: Order Status (W)",
}

bme_bmeequities_marketandorder_bmegate_v1_6.exec_type_2.display = function(value)
  return bme_bmeequities_marketandorder_bmegate_v1_6.exec_type_2.labels[value] or "Exec Type 2: Unknown("..value..")"
end

-- Dissect: Exec Type 2
bme_bmeequities_marketandorder_bmegate_v1_6.exec_type_2.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.exec_type_2.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.exec_type_2.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.exec_type_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.exec_type_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Executor Id: Mifid II ExecutorID

bme_bmeequities_marketandorder_bmegate_v1_6.executor_id = {}

-- Size: Executor Id
bme_bmeequities_marketandorder_bmegate_v1_6.executor_id.size = 4

-- Parse: Executor Id
bme_bmeequities_marketandorder_bmegate_v1_6.executor_id.parse = TvbRange.le_uint

-- Display: Executor Id
bme_bmeequities_marketandorder_bmegate_v1_6.executor_id.display = function(value)
  return "Executor Id: "..value
end

-- Dissect: Executor Id
bme_bmeequities_marketandorder_bmegate_v1_6.executor_id.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.executor_id.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.executor_id.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.executor_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.executor_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Executor Id 2: Mifid II ExecutorID

bme_bmeequities_marketandorder_bmegate_v1_6.executor_id_2 = {}

-- Size: Executor Id 2
bme_bmeequities_marketandorder_bmegate_v1_6.executor_id_2.size = 4

-- Parse: Executor Id 2
bme_bmeequities_marketandorder_bmegate_v1_6.executor_id_2.parse = TvbRange.le_uint

-- Display: Executor Id 2
bme_bmeequities_marketandorder_bmegate_v1_6.executor_id_2.display = function(value)
  return "Executor Id 2: "..value
end

-- Dissect: Executor Id 2
bme_bmeequities_marketandorder_bmegate_v1_6.executor_id_2.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.executor_id_2.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.executor_id_2.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.executor_id_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.executor_id_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Exemption Situation: Type of exemption

bme_bmeequities_marketandorder_bmegate_v1_6.exemption_situation = {}

-- Size: Exemption Situation
bme_bmeequities_marketandorder_bmegate_v1_6.exemption_situation.size = 1

-- Parse: Exemption Situation
bme_bmeequities_marketandorder_bmegate_v1_6.exemption_situation.parse = TvbRange.string

-- Display: Exemption Situation
bme_bmeequities_marketandorder_bmegate_v1_6.exemption_situation.labels = {
  ["0"] = "Exemption Situation: Specialists Non Exempted (0)",
  ["1"] = "Exemption Situation: Specialists Exempted In The Buy Side (1)",
  ["2"] = "Exemption Situation: Specialists Exempted In The Sell Side (2)",
  ["3"] = "Exemption Situation: Specialists Exempted In Both Sides Buy And Sell (3)",
}

bme_bmeequities_marketandorder_bmegate_v1_6.exemption_situation.display = function(value)
  return bme_bmeequities_marketandorder_bmegate_v1_6.exemption_situation.labels[value] or "Exemption Situation: Unknown("..value..")"
end

-- Dissect: Exemption Situation
bme_bmeequities_marketandorder_bmegate_v1_6.exemption_situation.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.exemption_situation.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.exemption_situation.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.exemption_situation.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.exemption_situation, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Exercise Style

bme_bmeequities_marketandorder_bmegate_v1_6.exercise_style = {}

-- Size: Exercise Style
bme_bmeequities_marketandorder_bmegate_v1_6.exercise_style.size = 1

-- Parse: Exercise Style
bme_bmeequities_marketandorder_bmegate_v1_6.exercise_style.parse = TvbRange.string

-- Display: Exercise Style
bme_bmeequities_marketandorder_bmegate_v1_6.exercise_style.labels = {
  ["A"] = "Exercise Style: American (A)",
  ["E"] = "Exercise Style: European (E)",
  ["B"] = "Exercise Style: Bermudas (B)",
  ["O"] = "Exercise Style: Others (O)",
}

bme_bmeequities_marketandorder_bmegate_v1_6.exercise_style.display = function(value)
  return bme_bmeequities_marketandorder_bmegate_v1_6.exercise_style.labels[value] or "Exercise Style: Unknown("..value..")"
end

-- Dissect: Exercise Style
bme_bmeequities_marketandorder_bmegate_v1_6.exercise_style.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.exercise_style.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.exercise_style.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.exercise_style.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.exercise_style, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Expected Sequence Number: Requested sequence number

bme_bmeequities_marketandorder_bmegate_v1_6.expected_sequence_number = {}

-- Size: Expected Sequence Number
bme_bmeequities_marketandorder_bmegate_v1_6.expected_sequence_number.size = 4

-- Parse: Expected Sequence Number
bme_bmeequities_marketandorder_bmegate_v1_6.expected_sequence_number.parse = TvbRange.le_uint

-- Display: Expected Sequence Number
bme_bmeequities_marketandorder_bmegate_v1_6.expected_sequence_number.display = function(value)
  return "Expected Sequence Number: "..value
end

-- Dissect: Expected Sequence Number
bme_bmeequities_marketandorder_bmegate_v1_6.expected_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.expected_sequence_number.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.expected_sequence_number.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.expected_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.expected_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- External Member

bme_bmeequities_marketandorder_bmegate_v1_6.external_member = {}

-- Size: External Member
bme_bmeequities_marketandorder_bmegate_v1_6.external_member.size = 4

-- Display: External Member
bme_bmeequities_marketandorder_bmegate_v1_6.external_member.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "External Member: No Value"
  end

  return "External Member: "..value
end

-- Dissect: External Member
bme_bmeequities_marketandorder_bmegate_v1_6.external_member.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.external_member.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz()
  else
    value = range:string()
  end

  local display = bme_bmeequities_marketandorder_bmegate_v1_6.external_member.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.external_member, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- External Member 2

bme_bmeequities_marketandorder_bmegate_v1_6.external_member_2 = {}

-- Size: External Member 2
bme_bmeequities_marketandorder_bmegate_v1_6.external_member_2.size = 4

-- Display: External Member 2
bme_bmeequities_marketandorder_bmegate_v1_6.external_member_2.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "External Member 2: No Value"
  end

  return "External Member 2: "..value
end

-- Dissect: External Member 2
bme_bmeequities_marketandorder_bmegate_v1_6.external_member_2.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.external_member_2.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz()
  else
    value = range:string()
  end

  local display = bme_bmeequities_marketandorder_bmegate_v1_6.external_member_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.external_member_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Fee Type

bme_bmeequities_marketandorder_bmegate_v1_6.fee_type = {}

-- Size: Fee Type
bme_bmeequities_marketandorder_bmegate_v1_6.fee_type.size = 2

-- Display: Fee Type
bme_bmeequities_marketandorder_bmegate_v1_6.fee_type.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Fee Type: No Value"
  end

  return "Fee Type: "..value
end

-- Dissect: Fee Type
bme_bmeequities_marketandorder_bmegate_v1_6.fee_type.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.fee_type.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz()
  else
    value = range:string()
  end

  local display = bme_bmeequities_marketandorder_bmegate_v1_6.fee_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.fee_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Firm Mnemonic

bme_bmeequities_marketandorder_bmegate_v1_6.firm_mnemonic = {}

-- Size: Firm Mnemonic
bme_bmeequities_marketandorder_bmegate_v1_6.firm_mnemonic.size = 10

-- Display: Firm Mnemonic
bme_bmeequities_marketandorder_bmegate_v1_6.firm_mnemonic.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Firm Mnemonic: No Value"
  end

  return "Firm Mnemonic: "..value
end

-- Dissect: Firm Mnemonic
bme_bmeequities_marketandorder_bmegate_v1_6.firm_mnemonic.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.firm_mnemonic.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz()
  else
    value = range:string()
  end

  local display = bme_bmeequities_marketandorder_bmegate_v1_6.firm_mnemonic.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.firm_mnemonic, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Firm Mnemonic 2

bme_bmeequities_marketandorder_bmegate_v1_6.firm_mnemonic_2 = {}

-- Size: Firm Mnemonic 2
bme_bmeequities_marketandorder_bmegate_v1_6.firm_mnemonic_2.size = 10

-- Display: Firm Mnemonic 2
bme_bmeequities_marketandorder_bmegate_v1_6.firm_mnemonic_2.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Firm Mnemonic 2: No Value"
  end

  return "Firm Mnemonic 2: "..value
end

-- Dissect: Firm Mnemonic 2
bme_bmeequities_marketandorder_bmegate_v1_6.firm_mnemonic_2.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.firm_mnemonic_2.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz()
  else
    value = range:string()
  end

  local display = bme_bmeequities_marketandorder_bmegate_v1_6.firm_mnemonic_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.firm_mnemonic_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- First Trading Date

bme_bmeequities_marketandorder_bmegate_v1_6.first_trading_date = {}

-- Size: First Trading Date
bme_bmeequities_marketandorder_bmegate_v1_6.first_trading_date.size = 4

-- Parse: First Trading Date
bme_bmeequities_marketandorder_bmegate_v1_6.first_trading_date.parse = TvbRange.le_int

-- Display: First Trading Date
bme_bmeequities_marketandorder_bmegate_v1_6.first_trading_date.display = function(value)
  return string.format("First Trading Date: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: First Trading Date
bme_bmeequities_marketandorder_bmegate_v1_6.first_trading_date.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.first_trading_date.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.first_trading_date.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.first_trading_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.first_trading_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Fisn

bme_bmeequities_marketandorder_bmegate_v1_6.fisn = {}

-- Size: Fisn
bme_bmeequities_marketandorder_bmegate_v1_6.fisn.size = 35

-- Display: Fisn
bme_bmeequities_marketandorder_bmegate_v1_6.fisn.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Fisn: No Value"
  end

  return "Fisn: "..value
end

-- Dissect: Fisn
bme_bmeequities_marketandorder_bmegate_v1_6.fisn.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.fisn.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz()
  else
    value = range:string()
  end

  local display = bme_bmeequities_marketandorder_bmegate_v1_6.fisn.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.fisn, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Further Sub Product

bme_bmeequities_marketandorder_bmegate_v1_6.further_sub_product = {}

-- Size: Further Sub Product
bme_bmeequities_marketandorder_bmegate_v1_6.further_sub_product.size = 4

-- Display: Further Sub Product
bme_bmeequities_marketandorder_bmegate_v1_6.further_sub_product.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Further Sub Product: No Value"
  end

  return "Further Sub Product: "..value
end

-- Dissect: Further Sub Product
bme_bmeequities_marketandorder_bmegate_v1_6.further_sub_product.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.further_sub_product.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz()
  else
    value = range:string()
  end

  local display = bme_bmeequities_marketandorder_bmegate_v1_6.further_sub_product.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.further_sub_product, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Give In Member: Give-in member

bme_bmeequities_marketandorder_bmegate_v1_6.give_in_member = {}

-- Size: Give In Member
bme_bmeequities_marketandorder_bmegate_v1_6.give_in_member.size = 4

-- Display: Give In Member
bme_bmeequities_marketandorder_bmegate_v1_6.give_in_member.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Give In Member: No Value"
  end

  return "Give In Member: "..value
end

-- Dissect: Give In Member
bme_bmeequities_marketandorder_bmegate_v1_6.give_in_member.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.give_in_member.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz()
  else
    value = range:string()
  end

  local display = bme_bmeequities_marketandorder_bmegate_v1_6.give_in_member.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.give_in_member, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Give In Member 2: Give-in member

bme_bmeequities_marketandorder_bmegate_v1_6.give_in_member_2 = {}

-- Size: Give In Member 2
bme_bmeequities_marketandorder_bmegate_v1_6.give_in_member_2.size = 4

-- Display: Give In Member 2
bme_bmeequities_marketandorder_bmegate_v1_6.give_in_member_2.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Give In Member 2: No Value"
  end

  return "Give In Member 2: "..value
end

-- Dissect: Give In Member 2
bme_bmeequities_marketandorder_bmegate_v1_6.give_in_member_2.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.give_in_member_2.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz()
  else
    value = range:string()
  end

  local display = bme_bmeequities_marketandorder_bmegate_v1_6.give_in_member_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.give_in_member_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Gross Trade Amt: Premium / Trade amount

bme_bmeequities_marketandorder_bmegate_v1_6.gross_trade_amt = {}

-- Size: Gross Trade Amt
bme_bmeequities_marketandorder_bmegate_v1_6.gross_trade_amt.size = 8

-- Parse: Gross Trade Amt
bme_bmeequities_marketandorder_bmegate_v1_6.gross_trade_amt.parse = TvbRange.le_int64

-- Display: Gross Trade Amt
bme_bmeequities_marketandorder_bmegate_v1_6.gross_trade_amt.display = function(value)
  return "Gross Trade Amt: "..value
end

-- Translate: Gross Trade Amt
bme_bmeequities_marketandorder_bmegate_v1_6.gross_trade_amt.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Gross Trade Amt
bme_bmeequities_marketandorder_bmegate_v1_6.gross_trade_amt.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.gross_trade_amt.size
  local range = buffer(offset, length)
  local raw = bme_bmeequities_marketandorder_bmegate_v1_6.gross_trade_amt.parse(range)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.gross_trade_amt.translate(raw)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.gross_trade_amt.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.gross_trade_amt, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Heart Bt Int: Interval at which messages are sent to verify the connection (Heartbeat message)
-- expressed in seconds

bme_bmeequities_marketandorder_bmegate_v1_6.heart_bt_int = {}

-- Size: Heart Bt Int
bme_bmeequities_marketandorder_bmegate_v1_6.heart_bt_int.size = 1

-- Parse: Heart Bt Int
bme_bmeequities_marketandorder_bmegate_v1_6.heart_bt_int.parse = TvbRange.uint

-- Display: Heart Bt Int
bme_bmeequities_marketandorder_bmegate_v1_6.heart_bt_int.display = function(value)
  return "Heart Bt Int: "..value
end

-- Dissect: Heart Bt Int
bme_bmeequities_marketandorder_bmegate_v1_6.heart_bt_int.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.heart_bt_int.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.heart_bt_int.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.heart_bt_int.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.heart_bt_int, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- High Limit Price

bme_bmeequities_marketandorder_bmegate_v1_6.high_limit_price = {}

-- Size: High Limit Price
bme_bmeequities_marketandorder_bmegate_v1_6.high_limit_price.size = 8

-- Parse: High Limit Price
bme_bmeequities_marketandorder_bmegate_v1_6.high_limit_price.parse = TvbRange.le_int64

-- Display: High Limit Price
bme_bmeequities_marketandorder_bmegate_v1_6.high_limit_price.display = function(value)
  return "High Limit Price: "..value
end

-- Translate: High Limit Price
bme_bmeequities_marketandorder_bmegate_v1_6.high_limit_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: High Limit Price
bme_bmeequities_marketandorder_bmegate_v1_6.high_limit_price.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.high_limit_price.size
  local range = buffer(offset, length)
  local raw = bme_bmeequities_marketandorder_bmegate_v1_6.high_limit_price.parse(range)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.high_limit_price.translate(raw)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.high_limit_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.high_limit_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Investment Fund Category

bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_category = {}

-- Size: Investment Fund Category
bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_category.size = 80

-- Display: Investment Fund Category
bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_category.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Investment Fund Category: No Value"
  end

  return "Investment Fund Category: "..value
end

-- Dissect: Investment Fund Category
bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_category.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_category.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz()
  else
    value = range:string()
  end

  local display = bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_category.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.investment_fund_category, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Investment Fund Class

bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_class = {}

-- Size: Investment Fund Class
bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_class.size = 1

-- Parse: Investment Fund Class
bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_class.parse = TvbRange.uint

-- Display: Investment Fund Class
bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_class.display = function(value)
  if value == 0 then
    return "Investment Fund Class: False (0)"
  end
  if value == 1 then
    return "Investment Fund Class: True (1)"
  end
  if value == 255 then
    return "Investment Fund Class: No Value"
  end

  return "Investment Fund Class: Unknown("..value..")"
end

-- Dissect: Investment Fund Class
bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_class.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_class.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_class.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_class.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.investment_fund_class, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Investment Fund Cut Off Time

bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_cut_off_time = {}

-- Size: Investment Fund Cut Off Time
bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_cut_off_time.size = 8

-- Parse: Investment Fund Cut Off Time
bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_cut_off_time.parse = TvbRange.le_int64

-- Dissect: Investment Fund Cut Off Time
bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_cut_off_time.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_cut_off_time.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_cut_off_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.investment_fund_cut_off_time
  if bme_bmeequities_marketandorder_bmegate_v1_6.timestamp_format == 3 then field = omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.investment_fund_cut_off_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Investment Fund Depository: Investment Fund Depository Entity Name

bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_depository = {}

-- Size: Investment Fund Depository
bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_depository.size = 80

-- Display: Investment Fund Depository
bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_depository.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Investment Fund Depository: No Value"
  end

  return "Investment Fund Depository: "..value
end

-- Dissect: Investment Fund Depository
bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_depository.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_depository.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz()
  else
    value = range:string()
  end

  local display = bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_depository.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.investment_fund_depository, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Investment Fund Management Company: Investment Fund Management Company Name

bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_management_company = {}

-- Size: Investment Fund Management Company
bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_management_company.size = 80

-- Display: Investment Fund Management Company
bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_management_company.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Investment Fund Management Company: No Value"
  end

  return "Investment Fund Management Company: "..value
end

-- Dissect: Investment Fund Management Company
bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_management_company.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_management_company.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz()
  else
    value = range:string()
  end

  local display = bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_management_company.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.investment_fund_management_company, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Investment Fund Manager: Investment Fund Manager Denomination

bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_manager = {}

-- Size: Investment Fund Manager
bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_manager.size = 80

-- Display: Investment Fund Manager
bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_manager.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Investment Fund Manager: No Value"
  end

  return "Investment Fund Manager: "..value
end

-- Dissect: Investment Fund Manager
bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_manager.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_manager.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz()
  else
    value = range:string()
  end

  local display = bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_manager.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.investment_fund_manager, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Investment Fund Minimum Maintenance Amount

bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_minimum_maintenance_amount = {}

-- Size: Investment Fund Minimum Maintenance Amount
bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_minimum_maintenance_amount.size = 8

-- Parse: Investment Fund Minimum Maintenance Amount
bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_minimum_maintenance_amount.parse = TvbRange.le_int64

-- Display: Investment Fund Minimum Maintenance Amount
bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_minimum_maintenance_amount.display = function(value)
  return "Investment Fund Minimum Maintenance Amount: "..value
end

-- Translate: Investment Fund Minimum Maintenance Amount
bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_minimum_maintenance_amount.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Investment Fund Minimum Maintenance Amount
bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_minimum_maintenance_amount.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_minimum_maintenance_amount.size
  local range = buffer(offset, length)
  local raw = bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_minimum_maintenance_amount.parse(range)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_minimum_maintenance_amount.translate(raw)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_minimum_maintenance_amount.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.investment_fund_minimum_maintenance_amount, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Investment Fund Minimum Subscription Amount

bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_minimum_subscription_amount = {}

-- Size: Investment Fund Minimum Subscription Amount
bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_minimum_subscription_amount.size = 8

-- Parse: Investment Fund Minimum Subscription Amount
bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_minimum_subscription_amount.parse = TvbRange.le_int64

-- Display: Investment Fund Minimum Subscription Amount
bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_minimum_subscription_amount.display = function(value)
  return "Investment Fund Minimum Subscription Amount: "..value
end

-- Translate: Investment Fund Minimum Subscription Amount
bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_minimum_subscription_amount.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Investment Fund Minimum Subscription Amount
bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_minimum_subscription_amount.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_minimum_subscription_amount.size
  local range = buffer(offset, length)
  local raw = bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_minimum_subscription_amount.parse(range)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_minimum_subscription_amount.translate(raw)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_minimum_subscription_amount.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.investment_fund_minimum_subscription_amount, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Investment Fund Number Of Decimals

bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_number_of_decimals = {}

-- Size: Investment Fund Number Of Decimals
bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_number_of_decimals.size = 1

-- Parse: Investment Fund Number Of Decimals
bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_number_of_decimals.parse = TvbRange.uint

-- Display: Investment Fund Number Of Decimals
bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_number_of_decimals.display = function(value)
  return "Investment Fund Number Of Decimals: "..value
end

-- Dissect: Investment Fund Number Of Decimals
bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_number_of_decimals.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_number_of_decimals.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_number_of_decimals.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_number_of_decimals.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.investment_fund_number_of_decimals, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Issue Date: Date security issued

bme_bmeequities_marketandorder_bmegate_v1_6.issue_date = {}

-- Size: Issue Date
bme_bmeequities_marketandorder_bmegate_v1_6.issue_date.size = 4

-- Parse: Issue Date
bme_bmeequities_marketandorder_bmegate_v1_6.issue_date.parse = TvbRange.le_int

-- Display: Issue Date
bme_bmeequities_marketandorder_bmegate_v1_6.issue_date.display = function(value)
  return string.format("Issue Date: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: Issue Date
bme_bmeequities_marketandorder_bmegate_v1_6.issue_date.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.issue_date.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.issue_date.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.issue_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.issue_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Issuer

bme_bmeequities_marketandorder_bmegate_v1_6.issuer = {}

-- Size: Issuer
bme_bmeequities_marketandorder_bmegate_v1_6.issuer.size = 12

-- Display: Issuer
bme_bmeequities_marketandorder_bmegate_v1_6.issuer.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Issuer: Not Specified"
  end

  return "Issuer: "..value
end

-- Dissect: Issuer
bme_bmeequities_marketandorder_bmegate_v1_6.issuer.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.issuer.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz()
  else
    value = range:string()
  end

  local display = bme_bmeequities_marketandorder_bmegate_v1_6.issuer.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.issuer, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Issuer Lei

bme_bmeequities_marketandorder_bmegate_v1_6.issuer_lei = {}

-- Size: Issuer Lei
bme_bmeequities_marketandorder_bmegate_v1_6.issuer_lei.size = 20

-- Display: Issuer Lei
bme_bmeequities_marketandorder_bmegate_v1_6.issuer_lei.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Issuer Lei: No Value"
  end

  return "Issuer Lei: "..value
end

-- Dissect: Issuer Lei
bme_bmeequities_marketandorder_bmegate_v1_6.issuer_lei.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.issuer_lei.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz()
  else
    value = range:string()
  end

  local display = bme_bmeequities_marketandorder_bmegate_v1_6.issuer_lei.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.issuer_lei, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Admission Date: Last Trading Date

bme_bmeequities_marketandorder_bmegate_v1_6.last_admission_date = {}

-- Size: Last Admission Date
bme_bmeequities_marketandorder_bmegate_v1_6.last_admission_date.size = 4

-- Parse: Last Admission Date
bme_bmeequities_marketandorder_bmegate_v1_6.last_admission_date.parse = TvbRange.le_int

-- Display: Last Admission Date
bme_bmeequities_marketandorder_bmegate_v1_6.last_admission_date.display = function(value)
  return string.format("Last Admission Date: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: Last Admission Date
bme_bmeequities_marketandorder_bmegate_v1_6.last_admission_date.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.last_admission_date.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.last_admission_date.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.last_admission_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.last_admission_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Capacity

bme_bmeequities_marketandorder_bmegate_v1_6.last_capacity = {}

-- Size: Last Capacity
bme_bmeequities_marketandorder_bmegate_v1_6.last_capacity.size = 1

-- Parse: Last Capacity
bme_bmeequities_marketandorder_bmegate_v1_6.last_capacity.parse = TvbRange.string

-- Display: Last Capacity
bme_bmeequities_marketandorder_bmegate_v1_6.last_capacity.labels = {
  ["D"] = "Last Capacity: Dealing On Own Account (D)",
  ["M"] = "Last Capacity: Matched Principal (M)",
  ["A"] = "Last Capacity: Any Other Trading Capacity Blanco (A)",
}

bme_bmeequities_marketandorder_bmegate_v1_6.last_capacity.display = function(value)
  return bme_bmeequities_marketandorder_bmegate_v1_6.last_capacity.labels[value] or "Last Capacity: Unknown("..value..")"
end

-- Dissect: Last Capacity
bme_bmeequities_marketandorder_bmegate_v1_6.last_capacity.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.last_capacity.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.last_capacity.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.last_capacity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.last_capacity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Capacity 2

bme_bmeequities_marketandorder_bmegate_v1_6.last_capacity_2 = {}

-- Size: Last Capacity 2
bme_bmeequities_marketandorder_bmegate_v1_6.last_capacity_2.size = 1

-- Parse: Last Capacity 2
bme_bmeequities_marketandorder_bmegate_v1_6.last_capacity_2.parse = TvbRange.string

-- Display: Last Capacity 2
bme_bmeequities_marketandorder_bmegate_v1_6.last_capacity_2.labels = {
  ["D"] = "Last Capacity 2: Dealing On Own Account (D)",
  ["M"] = "Last Capacity 2: Matched Principal (M)",
  ["A"] = "Last Capacity 2: Any Other Trading Capacity Blanco (A)",
}

bme_bmeequities_marketandorder_bmegate_v1_6.last_capacity_2.display = function(value)
  return bme_bmeequities_marketandorder_bmegate_v1_6.last_capacity_2.labels[value] or "Last Capacity 2: Unknown("..value..")"
end

-- Dissect: Last Capacity 2
bme_bmeequities_marketandorder_bmegate_v1_6.last_capacity_2.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.last_capacity_2.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.last_capacity_2.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.last_capacity_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.last_capacity_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Change Flag: Indicates if this trade changes the instrument Last price

bme_bmeequities_marketandorder_bmegate_v1_6.last_change_flag = {}

-- Size: Last Change Flag
bme_bmeequities_marketandorder_bmegate_v1_6.last_change_flag.size = 1

-- Parse: Last Change Flag
bme_bmeequities_marketandorder_bmegate_v1_6.last_change_flag.parse = TvbRange.uint

-- Display: Last Change Flag
bme_bmeequities_marketandorder_bmegate_v1_6.last_change_flag.display = function(value)
  if value == 0 then
    return "Last Change Flag: False (0)"
  end
  if value == 1 then
    return "Last Change Flag: True (1)"
  end
  if value == 255 then
    return "Last Change Flag: No Value"
  end

  return "Last Change Flag: Unknown("..value..")"
end

-- Dissect: Last Change Flag
bme_bmeequities_marketandorder_bmegate_v1_6.last_change_flag.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.last_change_flag.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.last_change_flag.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.last_change_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.last_change_flag, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Px: Trade price

bme_bmeequities_marketandorder_bmegate_v1_6.last_px = {}

-- Size: Last Px
bme_bmeequities_marketandorder_bmegate_v1_6.last_px.size = 8

-- Parse: Last Px
bme_bmeequities_marketandorder_bmegate_v1_6.last_px.parse = TvbRange.le_int64

-- Display: Last Px
bme_bmeequities_marketandorder_bmegate_v1_6.last_px.display = function(value)
  return "Last Px: "..value
end

-- Translate: Last Px
bme_bmeequities_marketandorder_bmegate_v1_6.last_px.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Last Px
bme_bmeequities_marketandorder_bmegate_v1_6.last_px.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.last_px.size
  local range = buffer(offset, length)
  local raw = bme_bmeequities_marketandorder_bmegate_v1_6.last_px.parse(range)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.last_px.translate(raw)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.last_px.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.last_px, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Qty: Current trade volume

bme_bmeequities_marketandorder_bmegate_v1_6.last_qty = {}

-- Size: Last Qty
bme_bmeequities_marketandorder_bmegate_v1_6.last_qty.size = 4

-- Parse: Last Qty
bme_bmeequities_marketandorder_bmegate_v1_6.last_qty.parse = TvbRange.le_uint

-- Display: Last Qty
bme_bmeequities_marketandorder_bmegate_v1_6.last_qty.display = function(value)
  return "Last Qty: "..value
end

-- Dissect: Last Qty
bme_bmeequities_marketandorder_bmegate_v1_6.last_qty.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.last_qty.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.last_qty.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.last_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.last_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Trading Day

bme_bmeequities_marketandorder_bmegate_v1_6.last_trading_day = {}

-- Size: Last Trading Day
bme_bmeequities_marketandorder_bmegate_v1_6.last_trading_day.size = 4

-- Parse: Last Trading Day
bme_bmeequities_marketandorder_bmegate_v1_6.last_trading_day.parse = TvbRange.le_int

-- Display: Last Trading Day
bme_bmeequities_marketandorder_bmegate_v1_6.last_trading_day.display = function(value)
  return string.format("Last Trading Day: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: Last Trading Day
bme_bmeequities_marketandorder_bmegate_v1_6.last_trading_day.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.last_trading_day.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.last_trading_day.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.last_trading_day.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.last_trading_day, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Li Spost: LIS posttransparency threshold

bme_bmeequities_marketandorder_bmegate_v1_6.li_spost = {}

-- Size: Li Spost
bme_bmeequities_marketandorder_bmegate_v1_6.li_spost.size = 8

-- Parse: Li Spost
bme_bmeequities_marketandorder_bmegate_v1_6.li_spost.parse = TvbRange.le_int64

-- Display: Li Spost
bme_bmeequities_marketandorder_bmegate_v1_6.li_spost.display = function(value)
  return "Li Spost: "..value
end

-- Translate: Li Spost
bme_bmeequities_marketandorder_bmegate_v1_6.li_spost.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Li Spost
bme_bmeequities_marketandorder_bmegate_v1_6.li_spost.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.li_spost.size
  local range = buffer(offset, length)
  local raw = bme_bmeequities_marketandorder_bmegate_v1_6.li_spost.parse(range)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.li_spost.translate(raw)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.li_spost.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.li_spost, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Li Spre: LIS pretransparency threshold

bme_bmeequities_marketandorder_bmegate_v1_6.li_spre = {}

-- Size: Li Spre
bme_bmeequities_marketandorder_bmegate_v1_6.li_spre.size = 8

-- Parse: Li Spre
bme_bmeequities_marketandorder_bmegate_v1_6.li_spre.parse = TvbRange.le_int64

-- Display: Li Spre
bme_bmeequities_marketandorder_bmegate_v1_6.li_spre.display = function(value)
  return "Li Spre: "..value
end

-- Translate: Li Spre
bme_bmeequities_marketandorder_bmegate_v1_6.li_spre.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Li Spre
bme_bmeequities_marketandorder_bmegate_v1_6.li_spre.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.li_spre.size
  local range = buffer(offset, length)
  local raw = bme_bmeequities_marketandorder_bmegate_v1_6.li_spre.parse(range)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.li_spre.translate(raw)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.li_spre.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.li_spre, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Liquid Instrument

bme_bmeequities_marketandorder_bmegate_v1_6.liquid_instrument = {}

-- Size: Liquid Instrument
bme_bmeequities_marketandorder_bmegate_v1_6.liquid_instrument.size = 1

-- Parse: Liquid Instrument
bme_bmeequities_marketandorder_bmegate_v1_6.liquid_instrument.parse = TvbRange.uint

-- Display: Liquid Instrument
bme_bmeequities_marketandorder_bmegate_v1_6.liquid_instrument.display = function(value)
  if value == 0 then
    return "Liquid Instrument: False (0)"
  end
  if value == 1 then
    return "Liquid Instrument: True (1)"
  end
  if value == 255 then
    return "Liquid Instrument: No Value"
  end

  return "Liquid Instrument: Unknown("..value..")"
end

-- Dissect: Liquid Instrument
bme_bmeequities_marketandorder_bmegate_v1_6.liquid_instrument.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.liquid_instrument.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.liquid_instrument.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.liquid_instrument.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.liquid_instrument, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Liquidative Value: Net Asset Value

bme_bmeequities_marketandorder_bmegate_v1_6.liquidative_value = {}

-- Size: Liquidative Value
bme_bmeequities_marketandorder_bmegate_v1_6.liquidative_value.size = 8

-- Parse: Liquidative Value
bme_bmeequities_marketandorder_bmegate_v1_6.liquidative_value.parse = TvbRange.le_int64

-- Display: Liquidative Value
bme_bmeequities_marketandorder_bmegate_v1_6.liquidative_value.display = function(value)
  return "Liquidative Value: "..value
end

-- Translate: Liquidative Value
bme_bmeequities_marketandorder_bmegate_v1_6.liquidative_value.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Liquidative Value
bme_bmeequities_marketandorder_bmegate_v1_6.liquidative_value.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.liquidative_value.size
  local range = buffer(offset, length)
  local raw = bme_bmeequities_marketandorder_bmegate_v1_6.liquidative_value.parse(range)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.liquidative_value.translate(raw)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.liquidative_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.liquidative_value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Liquidative Value Date: Date of the Net Asset Value

bme_bmeequities_marketandorder_bmegate_v1_6.liquidative_value_date = {}

-- Size: Liquidative Value Date
bme_bmeequities_marketandorder_bmegate_v1_6.liquidative_value_date.size = 4

-- Parse: Liquidative Value Date
bme_bmeequities_marketandorder_bmegate_v1_6.liquidative_value_date.parse = TvbRange.le_int

-- Display: Liquidative Value Date
bme_bmeequities_marketandorder_bmegate_v1_6.liquidative_value_date.display = function(value)
  return string.format("Liquidative Value Date: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: Liquidative Value Date
bme_bmeequities_marketandorder_bmegate_v1_6.liquidative_value_date.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.liquidative_value_date.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.liquidative_value_date.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.liquidative_value_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.liquidative_value_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Liquidity Provision Activity: Liquidity Provision Activity Flag

bme_bmeequities_marketandorder_bmegate_v1_6.liquidity_provision_activity = {}

-- Size: Liquidity Provision Activity
bme_bmeequities_marketandorder_bmegate_v1_6.liquidity_provision_activity.size = 1

-- Parse: Liquidity Provision Activity
bme_bmeequities_marketandorder_bmegate_v1_6.liquidity_provision_activity.parse = TvbRange.uint

-- Display: Liquidity Provision Activity
bme_bmeequities_marketandorder_bmegate_v1_6.liquidity_provision_activity.display = function(value)
  if value == 0 then
    return "Liquidity Provision Activity: False (0)"
  end
  if value == 1 then
    return "Liquidity Provision Activity: True (1)"
  end
  if value == 255 then
    return "Liquidity Provision Activity: No Value"
  end

  return "Liquidity Provision Activity: Unknown("..value..")"
end

-- Dissect: Liquidity Provision Activity
bme_bmeequities_marketandorder_bmegate_v1_6.liquidity_provision_activity.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.liquidity_provision_activity.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.liquidity_provision_activity.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.liquidity_provision_activity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.liquidity_provision_activity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Liquidity Provision Activity 2: Liquidity Provision Activity Flag

bme_bmeequities_marketandorder_bmegate_v1_6.liquidity_provision_activity_2 = {}

-- Size: Liquidity Provision Activity 2
bme_bmeequities_marketandorder_bmegate_v1_6.liquidity_provision_activity_2.size = 1

-- Parse: Liquidity Provision Activity 2
bme_bmeequities_marketandorder_bmegate_v1_6.liquidity_provision_activity_2.parse = TvbRange.uint

-- Display: Liquidity Provision Activity 2
bme_bmeequities_marketandorder_bmegate_v1_6.liquidity_provision_activity_2.display = function(value)
  if value == 0 then
    return "Liquidity Provision Activity 2: False (0)"
  end
  if value == 1 then
    return "Liquidity Provision Activity 2: True (1)"
  end
  if value == 255 then
    return "Liquidity Provision Activity 2: No Value"
  end

  return "Liquidity Provision Activity 2: Unknown("..value..")"
end

-- Dissect: Liquidity Provision Activity 2
bme_bmeequities_marketandorder_bmegate_v1_6.liquidity_provision_activity_2.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.liquidity_provision_activity_2.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.liquidity_provision_activity_2.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.liquidity_provision_activity_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.liquidity_provision_activity_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Logout Reason

bme_bmeequities_marketandorder_bmegate_v1_6.logout_reason = {}

-- Size: Logout Reason
bme_bmeequities_marketandorder_bmegate_v1_6.logout_reason.size = 1

-- Parse: Logout Reason
bme_bmeequities_marketandorder_bmegate_v1_6.logout_reason.parse = TvbRange.uint

-- Display: Logout Reason
bme_bmeequities_marketandorder_bmegate_v1_6.logout_reason.labels = {
  [0] = "Logout Reason: Termination After A Solicited Logout Request (0)",
  [1] = "Logout Reason: End Of Session Termination In Recovery Server End Of Recovery Snapshot (1)",
  [2] = "Logout Reason: Timeout Connection Lost (2)",
  [3] = "Logout Reason: Lack Of Heartbeat (3)",
  [16] = "Logout Reason: Invalid Username Or Password (16)",
  [17] = "Logout Reason: Invalid Expected Sequence Number (17)",
  [18] = "Logout Reason: Invalid Protocol Version (18)",
  [19] = "Logout Reason: New Connection From User (19)",
}

bme_bmeequities_marketandorder_bmegate_v1_6.logout_reason.display = function(value)
  return bme_bmeequities_marketandorder_bmegate_v1_6.logout_reason.labels[value] or "Logout Reason: Unknown("..value..")"
end

-- Dissect: Logout Reason
bme_bmeequities_marketandorder_bmegate_v1_6.logout_reason.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.logout_reason.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.logout_reason.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.logout_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.logout_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Low Limit Price

bme_bmeequities_marketandorder_bmegate_v1_6.low_limit_price = {}

-- Size: Low Limit Price
bme_bmeequities_marketandorder_bmegate_v1_6.low_limit_price.size = 8

-- Parse: Low Limit Price
bme_bmeequities_marketandorder_bmegate_v1_6.low_limit_price.parse = TvbRange.le_int64

-- Display: Low Limit Price
bme_bmeequities_marketandorder_bmegate_v1_6.low_limit_price.display = function(value)
  return "Low Limit Price: "..value
end

-- Translate: Low Limit Price
bme_bmeequities_marketandorder_bmegate_v1_6.low_limit_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Low Limit Price
bme_bmeequities_marketandorder_bmegate_v1_6.low_limit_price.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.low_limit_price.size
  local range = buffer(offset, length)
  local raw = bme_bmeequities_marketandorder_bmegate_v1_6.low_limit_price.parse(range)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.low_limit_price.translate(raw)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.low_limit_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.low_limit_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Id: Operating MIC Code

bme_bmeequities_marketandorder_bmegate_v1_6.market_id = {}

-- Size: Market Id
bme_bmeequities_marketandorder_bmegate_v1_6.market_id.size = 4

-- Display: Market Id
bme_bmeequities_marketandorder_bmegate_v1_6.market_id.labels = {
  ["BMEX"] = "Market Id: BMEX (BMEX)",
}

bme_bmeequities_marketandorder_bmegate_v1_6.market_id.display = function(value)
  return bme_bmeequities_marketandorder_bmegate_v1_6.market_id.labels[value] or "Market Id: Unknown("..value..")"
end

-- Dissect: Market Id
bme_bmeequities_marketandorder_bmegate_v1_6.market_id.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.market_id.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz()
  else
    value = range:string()
  end

  local display = bme_bmeequities_marketandorder_bmegate_v1_6.market_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.market_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Mechanism

bme_bmeequities_marketandorder_bmegate_v1_6.market_mechanism = {}

-- Size: Market Mechanism
bme_bmeequities_marketandorder_bmegate_v1_6.market_mechanism.size = 1

-- Parse: Market Mechanism
bme_bmeequities_marketandorder_bmegate_v1_6.market_mechanism.parse = TvbRange.string

-- Display: Market Mechanism
bme_bmeequities_marketandorder_bmegate_v1_6.market_mechanism.labels = {
  ["0"] = "Market Mechanism: Central Limit Order Book (0)",
  ["4"] = "Market Mechanism: Dark Order Book (4)",
  ["1"] = "Market Mechanism: Off Book Messaging Trading (1)",
  ["5"] = "Market Mechanism: Periodic Auction (5)",
}

bme_bmeequities_marketandorder_bmegate_v1_6.market_mechanism.display = function(value)
  return bme_bmeequities_marketandorder_bmegate_v1_6.market_mechanism.labels[value] or "Market Mechanism: Unknown("..value..")"
end

-- Dissect: Market Mechanism
bme_bmeequities_marketandorder_bmegate_v1_6.market_mechanism.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.market_mechanism.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.market_mechanism.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.market_mechanism.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.market_mechanism, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Segment Id: Segment MIC Code

bme_bmeequities_marketandorder_bmegate_v1_6.market_segment_id = {}

-- Size: Market Segment Id
bme_bmeequities_marketandorder_bmegate_v1_6.market_segment_id.size = 4

-- Display: Market Segment Id
bme_bmeequities_marketandorder_bmegate_v1_6.market_segment_id.labels = {
  ["XMAD"] = "Market Segment Id: Bolsa De Madrid (XMAD)",
  ["XBAR"] = "Market Segment Id: Bolsa De Barcelona (XBAR)",
  ["XBIL"] = "Market Segment Id: Bolsa De Valores De Bilbao (XBIL)",
  ["XVAL"] = "Market Segment Id: Bolsa De Valencia (XVAL)",
  ["MABX"] = "Market Segment Id: Mercado Alternativo Bursátil (MABX)",
  ["XLAT"] = "Market Segment Id: Latibex (XLAT)",
  ["GROW"] = "Market Segment Id: Bme Growth (GROW)",
  ["SCLE"] = "Market Segment Id: Bme Scale Up (SCLE)",
  ["DMAD"] = "Market Segment Id: Bolsa De Madrid Dark Book (DMAD)",
}

bme_bmeequities_marketandorder_bmegate_v1_6.market_segment_id.display = function(value)
  return bme_bmeequities_marketandorder_bmegate_v1_6.market_segment_id.labels[value] or "Market Segment Id: Unknown("..value..")"
end

-- Dissect: Market Segment Id
bme_bmeequities_marketandorder_bmegate_v1_6.market_segment_id.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.market_segment_id.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz()
  else
    value = range:string()
  end

  local display = bme_bmeequities_marketandorder_bmegate_v1_6.market_segment_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.market_segment_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mass Cancel Reject Reason: Rejection motive

bme_bmeequities_marketandorder_bmegate_v1_6.mass_cancel_reject_reason = {}

-- Size: Mass Cancel Reject Reason
bme_bmeequities_marketandorder_bmegate_v1_6.mass_cancel_reject_reason.size = 1

-- Parse: Mass Cancel Reject Reason
bme_bmeequities_marketandorder_bmegate_v1_6.mass_cancel_reject_reason.parse = TvbRange.string

-- Display: Mass Cancel Reject Reason
bme_bmeequities_marketandorder_bmegate_v1_6.mass_cancel_reject_reason.labels = {
  ["G"] = "Mass Cancel Reject Reason: No Permission (G)",
  ["8"] = "Mass Cancel Reject Reason: Cancelled Because Of Market State (8)",
  ["9"] = "Mass Cancel Reject Reason: Invalid Data (9)",
}

bme_bmeequities_marketandorder_bmegate_v1_6.mass_cancel_reject_reason.display = function(value)
  return bme_bmeequities_marketandorder_bmegate_v1_6.mass_cancel_reject_reason.labels[value] or "Mass Cancel Reject Reason: Unknown("..value..")"
end

-- Dissect: Mass Cancel Reject Reason
bme_bmeequities_marketandorder_bmegate_v1_6.mass_cancel_reject_reason.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.mass_cancel_reject_reason.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.mass_cancel_reject_reason.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.mass_cancel_reject_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.mass_cancel_reject_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Master Fund Name

bme_bmeequities_marketandorder_bmegate_v1_6.master_fund_name = {}

-- Size: Master Fund Name
bme_bmeequities_marketandorder_bmegate_v1_6.master_fund_name.size = 80

-- Display: Master Fund Name
bme_bmeequities_marketandorder_bmegate_v1_6.master_fund_name.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Master Fund Name: No Value"
  end

  return "Master Fund Name: "..value
end

-- Dissect: Master Fund Name
bme_bmeequities_marketandorder_bmegate_v1_6.master_fund_name.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.master_fund_name.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz()
  else
    value = range:string()
  end

  local display = bme_bmeequities_marketandorder_bmegate_v1_6.master_fund_name.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.master_fund_name, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Maturity Date: Expiration date

bme_bmeequities_marketandorder_bmegate_v1_6.maturity_date = {}

-- Size: Maturity Date
bme_bmeequities_marketandorder_bmegate_v1_6.maturity_date.size = 4

-- Parse: Maturity Date
bme_bmeequities_marketandorder_bmegate_v1_6.maturity_date.parse = TvbRange.le_int

-- Display: Maturity Date
bme_bmeequities_marketandorder_bmegate_v1_6.maturity_date.display = function(value)
  return string.format("Maturity Date: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: Maturity Date
bme_bmeequities_marketandorder_bmegate_v1_6.maturity_date.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.maturity_date.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.maturity_date.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.maturity_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.maturity_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Maturity Month Year: Maturity

bme_bmeequities_marketandorder_bmegate_v1_6.maturity_month_year = {}

-- Size: Maturity Month Year
bme_bmeequities_marketandorder_bmegate_v1_6.maturity_month_year.size = 8

-- Display: Maturity Month Year
bme_bmeequities_marketandorder_bmegate_v1_6.maturity_month_year.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Maturity Month Year: No Value"
  end

  return "Maturity Month Year: "..value
end

-- Dissect: Maturity Month Year
bme_bmeequities_marketandorder_bmegate_v1_6.maturity_month_year.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.maturity_month_year.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz()
  else
    value = range:string()
  end

  local display = bme_bmeequities_marketandorder_bmegate_v1_6.maturity_month_year.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.maturity_month_year, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Member

bme_bmeequities_marketandorder_bmegate_v1_6.member = {}

-- Size: Member
bme_bmeequities_marketandorder_bmegate_v1_6.member.size = 4

-- Display: Member
bme_bmeequities_marketandorder_bmegate_v1_6.member.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Member: No Value"
  end

  return "Member: "..value
end

-- Dissect: Member
bme_bmeequities_marketandorder_bmegate_v1_6.member.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.member.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz()
  else
    value = range:string()
  end

  local display = bme_bmeequities_marketandorder_bmegate_v1_6.member.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.member, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Member 2: Member

bme_bmeequities_marketandorder_bmegate_v1_6.member_2 = {}

-- Size: Member 2
bme_bmeequities_marketandorder_bmegate_v1_6.member_2.size = 4

-- Display: Member 2
bme_bmeequities_marketandorder_bmegate_v1_6.member_2.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Member 2: No Value"
  end

  return "Member 2: "..value
end

-- Dissect: Member 2
bme_bmeequities_marketandorder_bmegate_v1_6.member_2.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.member_2.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz()
  else
    value = range:string()
  end

  local display = bme_bmeequities_marketandorder_bmegate_v1_6.member_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.member_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Size: Length of message, including this field

bme_bmeequities_marketandorder_bmegate_v1_6.message_size = {}

-- Size: Message Size
bme_bmeequities_marketandorder_bmegate_v1_6.message_size.size = 2

-- Parse: Message Size
bme_bmeequities_marketandorder_bmegate_v1_6.message_size.parse = TvbRange.le_uint

-- Display: Message Size
bme_bmeequities_marketandorder_bmegate_v1_6.message_size.display = function(value)
  return "Message Size: "..value
end

-- Dissect: Message Size
bme_bmeequities_marketandorder_bmegate_v1_6.message_size.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.message_size.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.message_size.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.message_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.message_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Message type. Section 3.3 assigns the message code of the equivalent Fix protocol
-- message where there is one, so Logon is 0x41, and gives the rest a hexadecimal value below 0x20
-- or at or above 0x80

bme_bmeequities_marketandorder_bmegate_v1_6.message_type = {}

-- Size: Message Type
bme_bmeequities_marketandorder_bmegate_v1_6.message_type.size = 1

-- Parse: Message Type
bme_bmeequities_marketandorder_bmegate_v1_6.message_type.parse = TvbRange.uint

-- Display: Message Type
bme_bmeequities_marketandorder_bmegate_v1_6.message_type.display = function(value)
  if value == 0x08 then
    return "Message Type: Logon Response Message (0x08)"
  end
  if value == 0x0B then
    return "Message Type: Logout Response Message (0x0B)"
  end
  if value == 0x30 then
    return "Message Type: Heartbeat Message (0x30)"
  end
  if value == 0x0A then
    return "Message Type: Network Status Message (0x0A)"
  end
  if value == 0x41 then
    return "Message Type: Logon Message (0x41)"
  end
  if value == 0x35 then
    return "Message Type: Logout Message (0x35)"
  end
  if value == 0x0D then
    return "Message Type: Reject Message (0x0D)"
  end
  if value == 0x68 then
    return "Message Type: Trading Session Status Message (0x68)"
  end
  if value == 0x42 then
    return "Message Type: News Message (0x42)"
  end
  if value == 0x78 then
    return "Message Type: Security List Cancellation Report Message (0x78)"
  end
  if value == 0x84 then
    return "Message Type: Statistics Message (0x84)"
  end
  if value == 0x79 then
    return "Message Type: Security List Message (0x79)"
  end
  if value == 0x80 then
    return "Message Type: Security List Update Report Message (0x80)"
  end
  if value == 0x66 then
    return "Message Type: Security Status Message (0x66)"
  end
  if value == 0x81 then
    return "Message Type: Order Book Clear Message (0x81)"
  end
  if value == 0x03 then
    return "Message Type: Order Market Pre Transparency Information Message (0x03)"
  end
  if value == 0x07 then
    return "Message Type: Quote Market Pre Transparency Information Message (0x07)"
  end
  if value == 0x01 then
    return "Message Type: Order Cancellation Market Member Message (0x01)"
  end
  if value == 0x05 then
    return "Message Type: Quote Cancellation Market Member Message (0x05)"
  end
  if value == 0x10 then
    return "Message Type: Trade Market Post Transparency Information Top Of Book Message (0x10)"
  end
  if value == 0x18 then
    return "Message Type: Trade Trade Amendment Or Cancellation Message (0x18)"
  end
  if value == 0x11 then
    return "Message Type: Trade Market Post Transparency Information Full Depth Message (0x11)"
  end
  if value == 0x82 then
    return "Message Type: Top Of Book Message (0x82)"
  end
  if value == 0x6F then
    return "Message Type: Order And Quote Client Data Message (0x6F)"
  end
  if value == 0x44 then
    return "Message Type: Simple New Order Message (0x44)"
  end
  if value == 0x45 then
    return "Message Type: Simple New Order With Client Data Message (0x45)"
  end
  if value == 0x47 then
    return "Message Type: Simple Order Modification Message (0x47)"
  end
  if value == 0x48 then
    return "Message Type: Simple Order Modification With Client Data Message (0x48)"
  end
  if value == 0x46 then
    return "Message Type: Order Cancellation Request Message (0x46)"
  end
  if value == 0x53 then
    return "Message Type: New Quote Message (0x53)"
  end
  if value == 0x61 then
    return "Message Type: Quote Modification Request Message (0x61)"
  end
  if value == 0x5A then
    return "Message Type: Quote Cancellation Request Message (0x5A)"
  end
  if value == 0x71 then
    return "Message Type: Mass Orderquote Cancellation Message (0x71)"
  end
  if value == 0x87 then
    return "Message Type: Order And Quote Client Data Parameters Ack Nack Message (0x87)"
  end
  if value == 0x02 then
    return "Message Type: Simple Order Status Message (0x02)"
  end
  if value == 0x06 then
    return "Message Type: Quote Status Message (0x06)"
  end
  if value == 0x39 then
    return "Message Type: Order Cancel Reject Message (0x39)"
  end
  if value == 0x72 then
    return "Message Type: Mass Orderquote Cancellation Completion Message (0x72)"
  end
  if value == 0x73 then
    return "Message Type: Mass Orderquote Cancellation Reject Message (0x73)"
  end
  if value == 0x6A then
    return "Message Type: Business Message Reject Message (0x6A)"
  end
  if value == 0x17 then
    return "Message Type: Execution Private Information 2 Legs Message (0x17)"
  end
  if value == 0x1A then
    return "Message Type: Trade Trade Amendment Or Cancellation 1 Leg Buy Private Information Message (0x1A)"
  end
  if value == 0x1C then
    return "Message Type: Trade Trade Amendment Or Cancellation 1 Leg Sell Private Information Message (0x1C)"
  end
  if value == 0x1E then
    return "Message Type: Trade Trade Amendment Or Cancellation 2 Legs Private Information Message (0x1E)"
  end
  if value == 0x13 then
    return "Message Type: Execution Private Information 1 Leg Buy Market Order Message (0x13)"
  end
  if value == 0x15 then
    return "Message Type: Execution Private Information 1 Leg Sell Market Order Message (0x15)"
  end

  return "Message Type: Unknown("..string.format("0x%02X", value)..")"
end

-- Dissect: Message Type
bme_bmeequities_marketandorder_bmegate_v1_6.message_type.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.message_type.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.message_type.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Min Trade Vol: Minimum Tradeable Volume

bme_bmeequities_marketandorder_bmegate_v1_6.min_trade_vol = {}

-- Size: Min Trade Vol
bme_bmeequities_marketandorder_bmegate_v1_6.min_trade_vol.size = 4

-- Parse: Min Trade Vol
bme_bmeequities_marketandorder_bmegate_v1_6.min_trade_vol.parse = TvbRange.le_uint

-- Display: Min Trade Vol
bme_bmeequities_marketandorder_bmegate_v1_6.min_trade_vol.display = function(value)
  return "Min Trade Vol: "..value
end

-- Dissect: Min Trade Vol
bme_bmeequities_marketandorder_bmegate_v1_6.min_trade_vol.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.min_trade_vol.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.min_trade_vol.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.min_trade_vol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.min_trade_vol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Minimum Authorized Shares

bme_bmeequities_marketandorder_bmegate_v1_6.minimum_authorized_shares = {}

-- Size: Minimum Authorized Shares
bme_bmeequities_marketandorder_bmegate_v1_6.minimum_authorized_shares.size = 4

-- Parse: Minimum Authorized Shares
bme_bmeequities_marketandorder_bmegate_v1_6.minimum_authorized_shares.parse = TvbRange.le_uint

-- Display: Minimum Authorized Shares
bme_bmeequities_marketandorder_bmegate_v1_6.minimum_authorized_shares.display = function(value)
  return "Minimum Authorized Shares: "..value
end

-- Dissect: Minimum Authorized Shares
bme_bmeequities_marketandorder_bmegate_v1_6.minimum_authorized_shares.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.minimum_authorized_shares.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.minimum_authorized_shares.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.minimum_authorized_shares.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.minimum_authorized_shares, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Minimum Capital

bme_bmeequities_marketandorder_bmegate_v1_6.minimum_capital = {}

-- Size: Minimum Capital
bme_bmeequities_marketandorder_bmegate_v1_6.minimum_capital.size = 8

-- Parse: Minimum Capital
bme_bmeequities_marketandorder_bmegate_v1_6.minimum_capital.parse = TvbRange.le_int64

-- Display: Minimum Capital
bme_bmeequities_marketandorder_bmegate_v1_6.minimum_capital.display = function(value)
  return "Minimum Capital: "..value
end

-- Translate: Minimum Capital
bme_bmeequities_marketandorder_bmegate_v1_6.minimum_capital.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Minimum Capital
bme_bmeequities_marketandorder_bmegate_v1_6.minimum_capital.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.minimum_capital.size
  local range = buffer(offset, length)
  local raw = bme_bmeequities_marketandorder_bmegate_v1_6.minimum_capital.parse(range)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.minimum_capital.translate(raw)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.minimum_capital.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.minimum_capital, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Minimum Display Qty: Minimum Display Volume

bme_bmeequities_marketandorder_bmegate_v1_6.minimum_display_qty = {}

-- Size: Minimum Display Qty
bme_bmeequities_marketandorder_bmegate_v1_6.minimum_display_qty.size = 4

-- Parse: Minimum Display Qty
bme_bmeequities_marketandorder_bmegate_v1_6.minimum_display_qty.parse = TvbRange.le_uint

-- Display: Minimum Display Qty
bme_bmeequities_marketandorder_bmegate_v1_6.minimum_display_qty.display = function(value)
  return "Minimum Display Qty: "..value
end

-- Dissect: Minimum Display Qty
bme_bmeequities_marketandorder_bmegate_v1_6.minimum_display_qty.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.minimum_display_qty.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.minimum_display_qty.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.minimum_display_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.minimum_display_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Modality Mask B 4: Modality mask ∑ 2^(ModalityCode - 100) ModalityCode valid values are the
-- TradingSessionID values listed in Table 25 - TradingSessionID in “BMEGate Codification Tables”

bme_bmeequities_marketandorder_bmegate_v1_6.modality_mask_b_4 = {}

-- Size: Modality Mask B 4
bme_bmeequities_marketandorder_bmegate_v1_6.modality_mask_b_4.size = 4

-- Parse: Modality Mask B 4
bme_bmeequities_marketandorder_bmegate_v1_6.modality_mask_b_4.parse = TvbRange.le_uint

-- Display: Modality Mask B 4
bme_bmeequities_marketandorder_bmegate_v1_6.modality_mask_b_4.display = function(value)
  return "Modality Mask B 4: "..value
end

-- Dissect: Modality Mask B 4
bme_bmeequities_marketandorder_bmegate_v1_6.modality_mask_b_4.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.modality_mask_b_4.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.modality_mask_b_4.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.modality_mask_b_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.modality_mask_b_4, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Msg Rejected Reference: Provides the seven first bytes of the message being rejected

bme_bmeequities_marketandorder_bmegate_v1_6.msg_rejected_reference = {}

-- Size: Msg Rejected Reference
bme_bmeequities_marketandorder_bmegate_v1_6.msg_rejected_reference.size = 7

-- Parse: Msg Rejected Reference
bme_bmeequities_marketandorder_bmegate_v1_6.msg_rejected_reference.parse = TvbRange.bytes

-- Display: Msg Rejected Reference
bme_bmeequities_marketandorder_bmegate_v1_6.msg_rejected_reference.display = function(value)
  return "Msg Rejected Reference: "..value
end

-- Dissect: Msg Rejected Reference
bme_bmeequities_marketandorder_bmegate_v1_6.msg_rejected_reference.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.msg_rejected_reference.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.msg_rejected_reference.parse(range):tohex(false, " ")
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.msg_rejected_reference.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.msg_rejected_reference, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Nav Communication Term: Net Asset Value Communication Term

bme_bmeequities_marketandorder_bmegate_v1_6.nav_communication_term = {}

-- Size: Nav Communication Term
bme_bmeequities_marketandorder_bmegate_v1_6.nav_communication_term.size = 1

-- Parse: Nav Communication Term
bme_bmeequities_marketandorder_bmegate_v1_6.nav_communication_term.parse = TvbRange.string

-- Display: Nav Communication Term
bme_bmeequities_marketandorder_bmegate_v1_6.nav_communication_term.labels = {
  ["1"] = "Nav Communication Term: D 1 (1)",
  ["2"] = "Nav Communication Term: D 2 (2)",
  ["3"] = "Nav Communication Term: D 3 (3)",
}

bme_bmeequities_marketandorder_bmegate_v1_6.nav_communication_term.display = function(value)
  return bme_bmeequities_marketandorder_bmegate_v1_6.nav_communication_term.labels[value] or "Nav Communication Term: Unknown("..value..")"
end

-- Dissect: Nav Communication Term
bme_bmeequities_marketandorder_bmegate_v1_6.nav_communication_term.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.nav_communication_term.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.nav_communication_term.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.nav_communication_term.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.nav_communication_term, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Net Asset Value Identifier

bme_bmeequities_marketandorder_bmegate_v1_6.net_asset_value_identifier = {}

-- Size: Net Asset Value Identifier
bme_bmeequities_marketandorder_bmegate_v1_6.net_asset_value_identifier.size = 7

-- Display: Net Asset Value Identifier
bme_bmeequities_marketandorder_bmegate_v1_6.net_asset_value_identifier.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Net Asset Value Identifier: No Value"
  end

  return "Net Asset Value Identifier: "..value
end

-- Dissect: Net Asset Value Identifier
bme_bmeequities_marketandorder_bmegate_v1_6.net_asset_value_identifier.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.net_asset_value_identifier.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz()
  else
    value = range:string()
  end

  local display = bme_bmeequities_marketandorder_bmegate_v1_6.net_asset_value_identifier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.net_asset_value_identifier, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Net Asset Value Indicator

bme_bmeequities_marketandorder_bmegate_v1_6.net_asset_value_indicator = {}

-- Size: Net Asset Value Indicator
bme_bmeequities_marketandorder_bmegate_v1_6.net_asset_value_indicator.size = 1

-- Parse: Net Asset Value Indicator
bme_bmeequities_marketandorder_bmegate_v1_6.net_asset_value_indicator.parse = TvbRange.uint

-- Display: Net Asset Value Indicator
bme_bmeequities_marketandorder_bmegate_v1_6.net_asset_value_indicator.display = function(value)
  if value == 0 then
    return "Net Asset Value Indicator: False (0)"
  end
  if value == 1 then
    return "Net Asset Value Indicator: True (1)"
  end
  if value == 255 then
    return "Net Asset Value Indicator: No Value"
  end

  return "Net Asset Value Indicator: Unknown("..value..")"
end

-- Dissect: Net Asset Value Indicator
bme_bmeequities_marketandorder_bmegate_v1_6.net_asset_value_indicator.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.net_asset_value_indicator.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.net_asset_value_indicator.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.net_asset_value_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.net_asset_value_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Network Status Value: Connection status

bme_bmeequities_marketandorder_bmegate_v1_6.network_status_value = {}

-- Size: Network Status Value
bme_bmeequities_marketandorder_bmegate_v1_6.network_status_value.size = 1

-- Parse: Network Status Value
bme_bmeequities_marketandorder_bmegate_v1_6.network_status_value.parse = TvbRange.uint

-- Display: Network Status Value
bme_bmeequities_marketandorder_bmegate_v1_6.network_status_value.labels = {
  [1] = "Network Status Value: Connected (1)",
  [2] = "Network Status Value: Not Connected Down Expected Up (2)",
  [3] = "Network Status Value: Not Connected Down Expected Down (3)",
  [4] = "Network Status Value: In Process (4)",
}

bme_bmeequities_marketandorder_bmegate_v1_6.network_status_value.display = function(value)
  return bme_bmeequities_marketandorder_bmegate_v1_6.network_status_value.labels[value] or "Network Status Value: Unknown("..value..")"
end

-- Dissect: Network Status Value
bme_bmeequities_marketandorder_bmegate_v1_6.network_status_value.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.network_status_value.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.network_status_value.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.network_status_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.network_status_value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- News Text

bme_bmeequities_marketandorder_bmegate_v1_6.news_text = {}

-- Size: News Text
bme_bmeequities_marketandorder_bmegate_v1_6.news_text.size = 78

-- Display: News Text
bme_bmeequities_marketandorder_bmegate_v1_6.news_text.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "News Text: No Value"
  end

  return "News Text: "..value
end

-- Dissect: News Text
bme_bmeequities_marketandorder_bmegate_v1_6.news_text.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.news_text.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz()
  else
    value = range:string()
  end

  local display = bme_bmeequities_marketandorder_bmegate_v1_6.news_text.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.news_text, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Non Availability Reason: Reason security halted

bme_bmeequities_marketandorder_bmegate_v1_6.non_availability_reason = {}

-- Size: Non Availability Reason
bme_bmeequities_marketandorder_bmegate_v1_6.non_availability_reason.size = 1

-- Parse: Non Availability Reason
bme_bmeequities_marketandorder_bmegate_v1_6.non_availability_reason.parse = TvbRange.uint

-- Display: Non Availability Reason
bme_bmeequities_marketandorder_bmegate_v1_6.non_availability_reason.labels = {
  [0] = "Non Availability Reason: Not Halted (0)",
  [100] = "Non Availability Reason: Halted By Regulator (100)",
  [101] = "Non Availability Reason: Halted By Market Surveillance (101)",
  [102] = "Non Availability Reason: Knock Out (102)",
  [103] = "Non Availability Reason: Knock In Pending (103)",
}

bme_bmeequities_marketandorder_bmegate_v1_6.non_availability_reason.display = function(value)
  return bme_bmeequities_marketandorder_bmegate_v1_6.non_availability_reason.labels[value] or "Non Availability Reason: Unknown("..value..")"
end

-- Dissect: Non Availability Reason
bme_bmeequities_marketandorder_bmegate_v1_6.non_availability_reason.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.non_availability_reason.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.non_availability_reason.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.non_availability_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.non_availability_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Nt Position Limit: Volume of listed securities (Near Term Position Limit)

bme_bmeequities_marketandorder_bmegate_v1_6.nt_position_limit = {}

-- Size: Nt Position Limit
bme_bmeequities_marketandorder_bmegate_v1_6.nt_position_limit.size = 8

-- Parse: Nt Position Limit
bme_bmeequities_marketandorder_bmegate_v1_6.nt_position_limit.parse = TvbRange.le_uint64

-- Display: Nt Position Limit
bme_bmeequities_marketandorder_bmegate_v1_6.nt_position_limit.display = function(value)
  return "Nt Position Limit: "..value
end

-- Dissect: Nt Position Limit
bme_bmeequities_marketandorder_bmegate_v1_6.nt_position_limit.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.nt_position_limit.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.nt_position_limit.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.nt_position_limit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.nt_position_limit, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Decimals

bme_bmeequities_marketandorder_bmegate_v1_6.number_of_decimals = {}

-- Size: Number Of Decimals
bme_bmeequities_marketandorder_bmegate_v1_6.number_of_decimals.size = 1

-- Parse: Number Of Decimals
bme_bmeequities_marketandorder_bmegate_v1_6.number_of_decimals.parse = TvbRange.uint

-- Display: Number Of Decimals
bme_bmeequities_marketandorder_bmegate_v1_6.number_of_decimals.display = function(value)
  return "Number Of Decimals: "..value
end

-- Dissect: Number Of Decimals
bme_bmeequities_marketandorder_bmegate_v1_6.number_of_decimals.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.number_of_decimals.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.number_of_decimals.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.number_of_decimals.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.number_of_decimals, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Holders

bme_bmeequities_marketandorder_bmegate_v1_6.number_of_holders = {}

-- Size: Number Of Holders
bme_bmeequities_marketandorder_bmegate_v1_6.number_of_holders.size = 4

-- Parse: Number Of Holders
bme_bmeequities_marketandorder_bmegate_v1_6.number_of_holders.parse = TvbRange.le_uint

-- Display: Number Of Holders
bme_bmeequities_marketandorder_bmegate_v1_6.number_of_holders.display = function(value)
  return "Number Of Holders: "..value
end

-- Dissect: Number Of Holders
bme_bmeequities_marketandorder_bmegate_v1_6.number_of_holders.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.number_of_holders.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.number_of_holders.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.number_of_holders.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.number_of_holders, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ord Rej Reason: When OrdStatus = 4/8 it contains the reason for Cancellation/Reject. When
-- OrdStatus # 4/8 it may contain additional information on the status of the order

bme_bmeequities_marketandorder_bmegate_v1_6.ord_rej_reason = {}

-- Size: Ord Rej Reason
bme_bmeequities_marketandorder_bmegate_v1_6.ord_rej_reason.size = 1

-- Parse: Ord Rej Reason
bme_bmeequities_marketandorder_bmegate_v1_6.ord_rej_reason.parse = TvbRange.string

-- Display: Ord Rej Reason
bme_bmeequities_marketandorder_bmegate_v1_6.ord_rej_reason.labels = {
  ["1"] = "Ord Rej Reason: By Trader (1)",
  ["3"] = "Ord Rej Reason: By Supervisor (3)",
  ["4"] = "Ord Rej Reason: Volume Modification Incorrect New Volume Total Volume Filled (4)",
  ["5"] = "Ord Rej Reason: Not Executed Immediately (5)",
  ["6"] = "Ord Rej Reason: Security Not Current Or Not Tradeable For This Member (6)",
  ["7"] = "Ord Rej Reason: By Limits (7)",
  ["8"] = "Ord Rej Reason: Cancelled By Market Status (8)",
  ["9"] = "Ord Rej Reason: Invalid Data (9)",
  ["E"] = "Ord Rej Reason: Disconnection Of The Client Application (E)",
  ["F"] = "Ord Rej Reason: Quote Parameters Missing (F)",
  ["G"] = "Ord Rej Reason: By Permissions (G)",
  ["H"] = "Ord Rej Reason: Quote Or Cl Ord Id Incorrect (H)",
  ["Q"] = "Ord Rej Reason: Quote Cancelled By Substitution (Q)",
  ["W"] = "Ord Rej Reason: Not Prices For Processing The Order (W)",
  ["X"] = "Ord Rej Reason: By End Of Validity Of The Order (X)",
  ["Z"] = "Ord Rej Reason: Other (Z)",
  ["a"] = "Ord Rej Reason: Not Authorized (a)",
  ["b"] = "Ord Rej Reason: By Minimum Trading Volume (b)",
  ["c"] = "Ord Rej Reason: Price Not According To The Size Typology (c)",
  ["d"] = "Ord Rej Reason: The Order Volumemust Be A Multiple Of The Trading Lot Size (d)",
  ["e"] = "Ord Rej Reason: Order Rejected For Triggering Auction (e)",
  ["f"] = "Ord Rej Reason: By Quantity To Be Displayed (f)",
  ["g"] = "Ord Rej Reason: Incorrect Price (g)",
  ["h"] = "Ord Rej Reason: Incorrect Volume (h)",
  ["i"] = "Ord Rej Reason: Incorrect Date (i)",
  ["j"] = "Ord Rej Reason: Ioc Order Fails The Authorized Trader Filter (j)",
  ["k"] = "Ord Rej Reason: By Contract Status (k)",
  ["m"] = "Ord Rej Reason: Kill Button (m)",
  ["x"] = "Ord Rej Reason: Invalid Ork Fields (x)",
  ["L"] = "Ord Rej Reason: Priority Change Due To Change In Price (L)",
  ["M"] = "Ord Rej Reason: Priority Change Due To Volume Increase (M)",
  ["N"] = "Ord Rej Reason: Priority Change Due To New Client Account Capacity (N)",
  ["P"] = "Ord Rej Reason: Priority Change Due To Both Price Change And Volume Increase (P)",
  ["R"] = "Ord Rej Reason: Priority Change Due To Both Price And Client Account (R)",
  ["S"] = "Ord Rej Reason: Priority Change Due To Both Volume Increase And Client Account (S)",
  ["T"] = "Ord Rej Reason: Modification Without Priority Change (T)",
  ["U"] = "Ord Rej Reason: Stop Order Triggered At The Close Order Activation (U)",
  ["V"] = "Ord Rej Reason: Not A Member Of Pit (V)",
  ["Y"] = "Ord Rej Reason: New Volume Shown (Y)",
  ["q"] = "Ord Rej Reason: Not Executed Due To Exceded Volume Cap (q)",
}

bme_bmeequities_marketandorder_bmegate_v1_6.ord_rej_reason.display = function(value)
  return bme_bmeequities_marketandorder_bmegate_v1_6.ord_rej_reason.labels[value] or "Ord Rej Reason: Unknown("..value..")"
end

-- Dissect: Ord Rej Reason
bme_bmeequities_marketandorder_bmegate_v1_6.ord_rej_reason.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.ord_rej_reason.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.ord_rej_reason.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.ord_rej_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.ord_rej_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ord Rej Reason 2: When OrdStatus = 4/8 it contains the reason for Cancellation/Reject. When
-- OrdStatus # 4/8 it may contain additional information on the status of the order

bme_bmeequities_marketandorder_bmegate_v1_6.ord_rej_reason_2 = {}

-- Size: Ord Rej Reason 2
bme_bmeequities_marketandorder_bmegate_v1_6.ord_rej_reason_2.size = 1

-- Parse: Ord Rej Reason 2
bme_bmeequities_marketandorder_bmegate_v1_6.ord_rej_reason_2.parse = TvbRange.string

-- Display: Ord Rej Reason 2
bme_bmeequities_marketandorder_bmegate_v1_6.ord_rej_reason_2.labels = {
  ["1"] = "Ord Rej Reason 2: By Trader (1)",
  ["3"] = "Ord Rej Reason 2: By Supervisor (3)",
  ["4"] = "Ord Rej Reason 2: Volume Modification Incorrect New Volume Total Volume Filled (4)",
  ["5"] = "Ord Rej Reason 2: Not Executed Immediately (5)",
  ["6"] = "Ord Rej Reason 2: Security Not Current Or Not Tradeable For This Member (6)",
  ["7"] = "Ord Rej Reason 2: By Limits (7)",
  ["8"] = "Ord Rej Reason 2: Cancelled By Market Status (8)",
  ["9"] = "Ord Rej Reason 2: Invalid Data (9)",
  ["E"] = "Ord Rej Reason 2: Disconnection Of The Client Application (E)",
  ["F"] = "Ord Rej Reason 2: Quote Parameters Missing (F)",
  ["G"] = "Ord Rej Reason 2: By Permissions (G)",
  ["H"] = "Ord Rej Reason 2: Quote Or Cl Ord Id Incorrect (H)",
  ["Q"] = "Ord Rej Reason 2: Quote Cancelled By Substitution (Q)",
  ["W"] = "Ord Rej Reason 2: Not Prices For Processing The Order (W)",
  ["X"] = "Ord Rej Reason 2: By End Of Validity Of The Order (X)",
  ["Z"] = "Ord Rej Reason 2: Other (Z)",
  ["a"] = "Ord Rej Reason 2: Not Authorized (a)",
  ["b"] = "Ord Rej Reason 2: By Minimum Trading Volume (b)",
  ["c"] = "Ord Rej Reason 2: Price Not According To The Size Typology (c)",
  ["d"] = "Ord Rej Reason 2: The Order Volumemust Be A Multiple Of The Trading Lot Size (d)",
  ["e"] = "Ord Rej Reason 2: Order Rejected For Triggering Auction (e)",
  ["f"] = "Ord Rej Reason 2: By Quantity To Be Displayed (f)",
  ["g"] = "Ord Rej Reason 2: Incorrect Price (g)",
  ["h"] = "Ord Rej Reason 2: Incorrect Volume (h)",
  ["i"] = "Ord Rej Reason 2: Incorrect Date (i)",
  ["j"] = "Ord Rej Reason 2: Ioc Order Fails The Authorized Trader Filter (j)",
  ["k"] = "Ord Rej Reason 2: By Contract Status (k)",
  ["m"] = "Ord Rej Reason 2: Kill Button (m)",
  ["x"] = "Ord Rej Reason 2: Invalid Ork Fields (x)",
  ["L"] = "Ord Rej Reason 2: Priority Change Due To Change In Price (L)",
  ["M"] = "Ord Rej Reason 2: Priority Change Due To Volume Increase (M)",
  ["N"] = "Ord Rej Reason 2: Priority Change Due To New Client Account Capacity (N)",
  ["P"] = "Ord Rej Reason 2: Priority Change Due To Both Price Change And Volume Increase (P)",
  ["R"] = "Ord Rej Reason 2: Priority Change Due To Both Price And Client Account (R)",
  ["S"] = "Ord Rej Reason 2: Priority Change Due To Both Volume Increase And Client Account (S)",
  ["T"] = "Ord Rej Reason 2: Modification Without Priority Change (T)",
  ["U"] = "Ord Rej Reason 2: Stop Order Triggered At The Close Order Activation (U)",
  ["V"] = "Ord Rej Reason 2: Not A Member Of Pit (V)",
  ["Y"] = "Ord Rej Reason 2: New Volume Shown (Y)",
  ["q"] = "Ord Rej Reason 2: Not Executed Due To Exceded Volume Cap (q)",
}

bme_bmeequities_marketandorder_bmegate_v1_6.ord_rej_reason_2.display = function(value)
  return bme_bmeequities_marketandorder_bmegate_v1_6.ord_rej_reason_2.labels[value] or "Ord Rej Reason 2: Unknown("..value..")"
end

-- Dissect: Ord Rej Reason 2
bme_bmeequities_marketandorder_bmegate_v1_6.ord_rej_reason_2.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.ord_rej_reason_2.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.ord_rej_reason_2.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.ord_rej_reason_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.ord_rej_reason_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ord Status: Order Status

bme_bmeequities_marketandorder_bmegate_v1_6.ord_status = {}

-- Size: Ord Status
bme_bmeequities_marketandorder_bmegate_v1_6.ord_status.size = 1

-- Parse: Ord Status
bme_bmeequities_marketandorder_bmegate_v1_6.ord_status.parse = TvbRange.string

-- Display: Ord Status
bme_bmeequities_marketandorder_bmegate_v1_6.ord_status.labels = {
  ["0"] = "Ord Status: Pending No Volume Filled (0)",
  ["8"] = "Ord Status: Rejected (8)",
  ["1"] = "Ord Status: Parcially Filled (1)",
  ["2"] = "Ord Status: Totally Filled (2)",
  ["4"] = "Ord Status: Cancelled Not Filled (4)",
  ["P"] = "Ord Status: Cancelled Partially Filled (P)",
  ["A"] = "Ord Status: Non Working Order Pending Validation (A)",
  ["S"] = "Ord Status: Non Working Order Pending Activation (S)",
  ["C"] = "Ord Status: Expired (C)",
}

bme_bmeequities_marketandorder_bmegate_v1_6.ord_status.display = function(value)
  return bme_bmeequities_marketandorder_bmegate_v1_6.ord_status.labels[value] or "Ord Status: Unknown("..value..")"
end

-- Dissect: Ord Status
bme_bmeequities_marketandorder_bmegate_v1_6.ord_status.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.ord_status.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.ord_status.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.ord_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.ord_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ord Status 2: Order Status

bme_bmeequities_marketandorder_bmegate_v1_6.ord_status_2 = {}

-- Size: Ord Status 2
bme_bmeequities_marketandorder_bmegate_v1_6.ord_status_2.size = 1

-- Parse: Ord Status 2
bme_bmeequities_marketandorder_bmegate_v1_6.ord_status_2.parse = TvbRange.string

-- Display: Ord Status 2
bme_bmeequities_marketandorder_bmegate_v1_6.ord_status_2.labels = {
  ["0"] = "Ord Status 2: Pending No Volume Filled (0)",
  ["8"] = "Ord Status 2: Rejected (8)",
  ["1"] = "Ord Status 2: Parcially Filled (1)",
  ["2"] = "Ord Status 2: Totally Filled (2)",
  ["4"] = "Ord Status 2: Cancelled Not Filled (4)",
  ["P"] = "Ord Status 2: Cancelled Partially Filled (P)",
  ["A"] = "Ord Status 2: Non Working Order Pending Validation (A)",
  ["S"] = "Ord Status 2: Non Working Order Pending Activation (S)",
}

bme_bmeequities_marketandorder_bmegate_v1_6.ord_status_2.display = function(value)
  return bme_bmeequities_marketandorder_bmegate_v1_6.ord_status_2.labels[value] or "Ord Status 2: Unknown("..value..")"
end

-- Dissect: Ord Status 2
bme_bmeequities_marketandorder_bmegate_v1_6.ord_status_2.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.ord_status_2.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.ord_status_2.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.ord_status_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.ord_status_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Id: Application Order ID (unique at security level)

bme_bmeequities_marketandorder_bmegate_v1_6.order_id = {}

-- Size: Order Id
bme_bmeequities_marketandorder_bmegate_v1_6.order_id.size = 4

-- Parse: Order Id
bme_bmeequities_marketandorder_bmegate_v1_6.order_id.parse = TvbRange.le_uint

-- Display: Order Id
bme_bmeequities_marketandorder_bmegate_v1_6.order_id.display = function(value)
  return "Order Id: "..value
end

-- Dissect: Order Id
bme_bmeequities_marketandorder_bmegate_v1_6.order_id.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.order_id.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.order_id.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.order_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Id 2: Application Order ID (unique at security level)

bme_bmeequities_marketandorder_bmegate_v1_6.order_id_2 = {}

-- Size: Order Id 2
bme_bmeequities_marketandorder_bmegate_v1_6.order_id_2.size = 4

-- Parse: Order Id 2
bme_bmeequities_marketandorder_bmegate_v1_6.order_id_2.parse = TvbRange.le_uint

-- Display: Order Id 2
bme_bmeequities_marketandorder_bmegate_v1_6.order_id_2.display = function(value)
  return "Order Id 2: "..value
end

-- Dissect: Order Id 2
bme_bmeequities_marketandorder_bmegate_v1_6.order_id_2.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.order_id_2.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.order_id_2.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.order_id_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.order_id_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Number Of Decimals: Number of Decimals in Order Entry

bme_bmeequities_marketandorder_bmegate_v1_6.order_number_of_decimals = {}

-- Size: Order Number Of Decimals
bme_bmeequities_marketandorder_bmegate_v1_6.order_number_of_decimals.size = 1

-- Parse: Order Number Of Decimals
bme_bmeequities_marketandorder_bmegate_v1_6.order_number_of_decimals.parse = TvbRange.uint

-- Display: Order Number Of Decimals
bme_bmeequities_marketandorder_bmegate_v1_6.order_number_of_decimals.display = function(value)
  return "Order Number Of Decimals: "..value
end

-- Dissect: Order Number Of Decimals
bme_bmeequities_marketandorder_bmegate_v1_6.order_number_of_decimals.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.order_number_of_decimals.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.order_number_of_decimals.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.order_number_of_decimals.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.order_number_of_decimals, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Or Quote Cancel: Cancellation of orders and/or quotes indicator

bme_bmeequities_marketandorder_bmegate_v1_6.order_or_quote_cancel = {}

-- Size: Order Or Quote Cancel
bme_bmeequities_marketandorder_bmegate_v1_6.order_or_quote_cancel.size = 1

-- Parse: Order Or Quote Cancel
bme_bmeequities_marketandorder_bmegate_v1_6.order_or_quote_cancel.parse = TvbRange.string

-- Display: Order Or Quote Cancel
bme_bmeequities_marketandorder_bmegate_v1_6.order_or_quote_cancel.labels = {
  ["N"] = "Order Or Quote Cancel: Orders Only (N)",
  ["Q"] = "Order Or Quote Cancel: Quotes Only (Q)",
  ["T"] = "Order Or Quote Cancel: Total Cancellation Orders And Quotes (T)",
}

bme_bmeequities_marketandorder_bmegate_v1_6.order_or_quote_cancel.display = function(value)
  return bme_bmeequities_marketandorder_bmegate_v1_6.order_or_quote_cancel.labels[value] or "Order Or Quote Cancel: Unknown("..value..")"
end

-- Dissect: Order Or Quote Cancel
bme_bmeequities_marketandorder_bmegate_v1_6.order_or_quote_cancel.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.order_or_quote_cancel.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.order_or_quote_cancel.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.order_or_quote_cancel.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.order_or_quote_cancel, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Placement: Routing Instruction

bme_bmeequities_marketandorder_bmegate_v1_6.order_placement = {}

-- Size: Order Placement
bme_bmeequities_marketandorder_bmegate_v1_6.order_placement.size = 1

-- Parse: Order Placement
bme_bmeequities_marketandorder_bmegate_v1_6.order_placement.parse = TvbRange.uint

-- Display: Order Placement
bme_bmeequities_marketandorder_bmegate_v1_6.order_placement.display = function(value)
  if value == 1 then
    return "Order Placement: Spain At Mid Direct (1)"
  end
  if value == 2 then
    return "Order Placement: Spain At Mid Sweep (2)"
  end
  if value == 255 then
    return "Order Placement: No Routing Instruction"
  end

  return "Order Placement: Unknown("..value..")"
end

-- Dissect: Order Placement
bme_bmeequities_marketandorder_bmegate_v1_6.order_placement.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.order_placement.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.order_placement.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.order_placement.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.order_placement, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Qty: Total order volume

bme_bmeequities_marketandorder_bmegate_v1_6.order_qty = {}

-- Size: Order Qty
bme_bmeequities_marketandorder_bmegate_v1_6.order_qty.size = 4

-- Parse: Order Qty
bme_bmeequities_marketandorder_bmegate_v1_6.order_qty.parse = TvbRange.le_uint

-- Display: Order Qty
bme_bmeequities_marketandorder_bmegate_v1_6.order_qty.display = function(value)
  return "Order Qty: "..value
end

-- Dissect: Order Qty
bme_bmeequities_marketandorder_bmegate_v1_6.order_qty.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.order_qty.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.order_qty.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.order_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.order_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Qty 2: Total order volume

bme_bmeequities_marketandorder_bmegate_v1_6.order_qty_2 = {}

-- Size: Order Qty 2
bme_bmeequities_marketandorder_bmegate_v1_6.order_qty_2.size = 4

-- Parse: Order Qty 2
bme_bmeequities_marketandorder_bmegate_v1_6.order_qty_2.parse = TvbRange.le_uint

-- Display: Order Qty 2
bme_bmeequities_marketandorder_bmegate_v1_6.order_qty_2.display = function(value)
  return "Order Qty 2: "..value
end

-- Dissect: Order Qty 2
bme_bmeequities_marketandorder_bmegate_v1_6.order_qty_2.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.order_qty_2.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.order_qty_2.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.order_qty_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.order_qty_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Security Code: Order instrument (or Book) code

bme_bmeequities_marketandorder_bmegate_v1_6.order_security_code = {}

-- Size: Order Security Code
bme_bmeequities_marketandorder_bmegate_v1_6.order_security_code.size = 4

-- Parse: Order Security Code
bme_bmeequities_marketandorder_bmegate_v1_6.order_security_code.parse = TvbRange.le_uint

-- Display: Order Security Code
bme_bmeequities_marketandorder_bmegate_v1_6.order_security_code.display = function(value)
  return "Order Security Code: "..value
end

-- Dissect: Order Security Code
bme_bmeequities_marketandorder_bmegate_v1_6.order_security_code.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.order_security_code.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.order_security_code.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.order_security_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.order_security_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Security Code 2: Order instrument (or Book) code

bme_bmeequities_marketandorder_bmegate_v1_6.order_security_code_2 = {}

-- Size: Order Security Code 2
bme_bmeequities_marketandorder_bmegate_v1_6.order_security_code_2.size = 4

-- Parse: Order Security Code 2
bme_bmeequities_marketandorder_bmegate_v1_6.order_security_code_2.parse = TvbRange.le_uint

-- Display: Order Security Code 2
bme_bmeequities_marketandorder_bmegate_v1_6.order_security_code_2.display = function(value)
  return "Order Security Code 2: "..value
end

-- Dissect: Order Security Code 2
bme_bmeequities_marketandorder_bmegate_v1_6.order_security_code_2.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.order_security_code_2.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.order_security_code_2.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.order_security_code_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.order_security_code_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Static Range: Percentage of static range

bme_bmeequities_marketandorder_bmegate_v1_6.order_static_range = {}

-- Size: Order Static Range
bme_bmeequities_marketandorder_bmegate_v1_6.order_static_range.size = 8

-- Parse: Order Static Range
bme_bmeequities_marketandorder_bmegate_v1_6.order_static_range.parse = TvbRange.le_int64

-- Display: Order Static Range
bme_bmeequities_marketandorder_bmegate_v1_6.order_static_range.display = function(value)
  return "Order Static Range: "..value
end

-- Translate: Order Static Range
bme_bmeequities_marketandorder_bmegate_v1_6.order_static_range.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Order Static Range
bme_bmeequities_marketandorder_bmegate_v1_6.order_static_range.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.order_static_range.size
  local range = buffer(offset, length)
  local raw = bme_bmeequities_marketandorder_bmegate_v1_6.order_static_range.parse(range)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.order_static_range.translate(raw)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.order_static_range.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.order_static_range, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Outstanding Capital

bme_bmeequities_marketandorder_bmegate_v1_6.outstanding_capital = {}

-- Size: Outstanding Capital
bme_bmeequities_marketandorder_bmegate_v1_6.outstanding_capital.size = 8

-- Parse: Outstanding Capital
bme_bmeequities_marketandorder_bmegate_v1_6.outstanding_capital.parse = TvbRange.le_int64

-- Display: Outstanding Capital
bme_bmeequities_marketandorder_bmegate_v1_6.outstanding_capital.display = function(value)
  return "Outstanding Capital: "..value
end

-- Translate: Outstanding Capital
bme_bmeequities_marketandorder_bmegate_v1_6.outstanding_capital.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Outstanding Capital
bme_bmeequities_marketandorder_bmegate_v1_6.outstanding_capital.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.outstanding_capital.size
  local range = buffer(offset, length)
  local raw = bme_bmeequities_marketandorder_bmegate_v1_6.outstanding_capital.parse(range)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.outstanding_capital.translate(raw)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.outstanding_capital.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.outstanding_capital, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Outstanding Shares: Outstanding Number of Shares

bme_bmeequities_marketandorder_bmegate_v1_6.outstanding_shares = {}

-- Size: Outstanding Shares
bme_bmeequities_marketandorder_bmegate_v1_6.outstanding_shares.size = 4

-- Parse: Outstanding Shares
bme_bmeequities_marketandorder_bmegate_v1_6.outstanding_shares.parse = TvbRange.le_uint

-- Display: Outstanding Shares
bme_bmeequities_marketandorder_bmegate_v1_6.outstanding_shares.display = function(value)
  return "Outstanding Shares: "..value
end

-- Dissect: Outstanding Shares
bme_bmeequities_marketandorder_bmegate_v1_6.outstanding_shares.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.outstanding_shares.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.outstanding_shares.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.outstanding_shares.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.outstanding_shares, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Participant

bme_bmeequities_marketandorder_bmegate_v1_6.participant = {}

-- Size: Participant
bme_bmeequities_marketandorder_bmegate_v1_6.participant.size = 11

-- Display: Participant
bme_bmeequities_marketandorder_bmegate_v1_6.participant.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Participant: No Value"
  end

  return "Participant: "..value
end

-- Dissect: Participant
bme_bmeequities_marketandorder_bmegate_v1_6.participant.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.participant.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz()
  else
    value = range:string()
  end

  local display = bme_bmeequities_marketandorder_bmegate_v1_6.participant.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.participant, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Participant 2: Participant

bme_bmeequities_marketandorder_bmegate_v1_6.participant_2 = {}

-- Size: Participant 2
bme_bmeequities_marketandorder_bmegate_v1_6.participant_2.size = 11

-- Display: Participant 2
bme_bmeequities_marketandorder_bmegate_v1_6.participant_2.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Participant 2: No Value"
  end

  return "Participant 2: "..value
end

-- Dissect: Participant 2
bme_bmeequities_marketandorder_bmegate_v1_6.participant_2.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.participant_2.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz()
  else
    value = range:string()
  end

  local display = bme_bmeequities_marketandorder_bmegate_v1_6.participant_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.participant_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Password: User password

bme_bmeequities_marketandorder_bmegate_v1_6.password = {}

-- Size: Password
bme_bmeequities_marketandorder_bmegate_v1_6.password.size = 10

-- Display: Password
bme_bmeequities_marketandorder_bmegate_v1_6.password.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Password: No Value"
  end

  return "Password: "..value
end

-- Dissect: Password
bme_bmeequities_marketandorder_bmegate_v1_6.password.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.password.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz()
  else
    value = range:string()
  end

  local display = bme_bmeequities_marketandorder_bmegate_v1_6.password.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.password, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Persistence: Persistence type

bme_bmeequities_marketandorder_bmegate_v1_6.persistence = {}

-- Size: Persistence
bme_bmeequities_marketandorder_bmegate_v1_6.persistence.size = 1

-- Parse: Persistence
bme_bmeequities_marketandorder_bmegate_v1_6.persistence.parse = TvbRange.string

-- Display: Persistence
bme_bmeequities_marketandorder_bmegate_v1_6.persistence.labels = {
  ["C"] = "Persistence: Cancel On Disconnection (C)",
  ["P"] = "Persistence: Persist On Disconnection (P)",
}

bme_bmeequities_marketandorder_bmegate_v1_6.persistence.display = function(value)
  return bme_bmeequities_marketandorder_bmegate_v1_6.persistence.labels[value] or "Persistence: Unknown("..value..")"
end

-- Dissect: Persistence
bme_bmeequities_marketandorder_bmegate_v1_6.persistence.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.persistence.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.persistence.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.persistence.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.persistence, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Persistence 2: Persistence type

bme_bmeequities_marketandorder_bmegate_v1_6.persistence_2 = {}

-- Size: Persistence 2
bme_bmeequities_marketandorder_bmegate_v1_6.persistence_2.size = 1

-- Parse: Persistence 2
bme_bmeequities_marketandorder_bmegate_v1_6.persistence_2.parse = TvbRange.string

-- Display: Persistence 2
bme_bmeequities_marketandorder_bmegate_v1_6.persistence_2.labels = {
  ["C"] = "Persistence 2: Cancel On Disconnection (C)",
  ["P"] = "Persistence 2: Persist On Disconnection (P)",
}

bme_bmeequities_marketandorder_bmegate_v1_6.persistence_2.display = function(value)
  return bme_bmeequities_marketandorder_bmegate_v1_6.persistence_2.labels[value] or "Persistence 2: Unknown("..value..")"
end

-- Dissect: Persistence 2
bme_bmeequities_marketandorder_bmegate_v1_6.persistence_2.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.persistence_2.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.persistence_2.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.persistence_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.persistence_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Position Limit: Capital of listed securities

bme_bmeequities_marketandorder_bmegate_v1_6.position_limit = {}

-- Size: Position Limit
bme_bmeequities_marketandorder_bmegate_v1_6.position_limit.size = 8

-- Parse: Position Limit
bme_bmeequities_marketandorder_bmegate_v1_6.position_limit.parse = TvbRange.le_int64

-- Display: Position Limit
bme_bmeequities_marketandorder_bmegate_v1_6.position_limit.display = function(value)
  return "Position Limit: "..value
end

-- Translate: Position Limit
bme_bmeequities_marketandorder_bmegate_v1_6.position_limit.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Position Limit
bme_bmeequities_marketandorder_bmegate_v1_6.position_limit.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.position_limit.size
  local range = buffer(offset, length)
  local raw = bme_bmeequities_marketandorder_bmegate_v1_6.position_limit.parse(range)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.position_limit.translate(raw)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.position_limit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.position_limit, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Pre Trade Transparency Waiver: Pre-trade transparency waiver

bme_bmeequities_marketandorder_bmegate_v1_6.pre_trade_transparency_waiver = {}

-- Size: Pre Trade Transparency Waiver
bme_bmeequities_marketandorder_bmegate_v1_6.pre_trade_transparency_waiver.size = 1

-- Parse: Pre Trade Transparency Waiver
bme_bmeequities_marketandorder_bmegate_v1_6.pre_trade_transparency_waiver.parse = TvbRange.string

-- Display: Pre Trade Transparency Waiver
bme_bmeequities_marketandorder_bmegate_v1_6.pre_trade_transparency_waiver.labels = {
  ["0"] = "Pre Trade Transparency Waiver: Negotiated Trade In Liquid Financial Instruments Nliq (0)",
  ["1"] = "Pre Trade Transparency Waiver: Negotiated Trade In Illiquid Financial Instruments Oilq (1)",
  ["2"] = "Pre Trade Transparency Waiver: Negotiated Trade Other Than Current Market Price PRIC (2)",
}

bme_bmeequities_marketandorder_bmegate_v1_6.pre_trade_transparency_waiver.display = function(value)
  return bme_bmeequities_marketandorder_bmegate_v1_6.pre_trade_transparency_waiver.labels[value] or "Pre Trade Transparency Waiver: Unknown("..value..")"
end

-- Dissect: Pre Trade Transparency Waiver
bme_bmeequities_marketandorder_bmegate_v1_6.pre_trade_transparency_waiver.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.pre_trade_transparency_waiver.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.pre_trade_transparency_waiver.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.pre_trade_transparency_waiver.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.pre_trade_transparency_waiver, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price: Limit price

bme_bmeequities_marketandorder_bmegate_v1_6.price = {}

-- Size: Price
bme_bmeequities_marketandorder_bmegate_v1_6.price.size = 8

-- Parse: Price
bme_bmeequities_marketandorder_bmegate_v1_6.price.parse = TvbRange.le_int64

-- Display: Price
bme_bmeequities_marketandorder_bmegate_v1_6.price.display = function(value)
  return "Price: "..value
end

-- Translate: Price
bme_bmeequities_marketandorder_bmegate_v1_6.price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Price
bme_bmeequities_marketandorder_bmegate_v1_6.price.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.price.size
  local range = buffer(offset, length)
  local raw = bme_bmeequities_marketandorder_bmegate_v1_6.price.parse(range)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.price.translate(raw)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price 2: Limit price

bme_bmeequities_marketandorder_bmegate_v1_6.price_2 = {}

-- Size: Price 2
bme_bmeequities_marketandorder_bmegate_v1_6.price_2.size = 8

-- Parse: Price 2
bme_bmeequities_marketandorder_bmegate_v1_6.price_2.parse = TvbRange.le_int64

-- Display: Price 2
bme_bmeequities_marketandorder_bmegate_v1_6.price_2.display = function(value)
  return "Price 2: "..value
end

-- Translate: Price 2
bme_bmeequities_marketandorder_bmegate_v1_6.price_2.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Price 2
bme_bmeequities_marketandorder_bmegate_v1_6.price_2.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.price_2.size
  local range = buffer(offset, length)
  local raw = bme_bmeequities_marketandorder_bmegate_v1_6.price_2.parse(range)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.price_2.translate(raw)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.price_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.price_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Tick Rule: Price Tick rules for security

bme_bmeequities_marketandorder_bmegate_v1_6.price_tick_rule = {}

-- Size: Price Tick Rule
bme_bmeequities_marketandorder_bmegate_v1_6.price_tick_rule.size = 1

-- Parse: Price Tick Rule
bme_bmeequities_marketandorder_bmegate_v1_6.price_tick_rule.parse = TvbRange.uint

-- Display: Price Tick Rule
bme_bmeequities_marketandorder_bmegate_v1_6.price_tick_rule.labels = {
  [1] = "Price Tick Rule: Tick Rule 1 (1)",
  [2] = "Price Tick Rule: Tick Rule 2 (2)",
  [3] = "Price Tick Rule: Tick Rule 3 (3)",
  [4] = "Price Tick Rule: Tick Rule 4 (4)",
  [5] = "Price Tick Rule: Tick Rule 5 (5)",
  [6] = "Price Tick Rule: Tick Rule 6 (6)",
  [7] = "Price Tick Rule: Tick Rule 7 (7)",
}

bme_bmeequities_marketandorder_bmegate_v1_6.price_tick_rule.display = function(value)
  return bme_bmeequities_marketandorder_bmegate_v1_6.price_tick_rule.labels[value] or "Price Tick Rule: Unknown("..value..")"
end

-- Dissect: Price Tick Rule
bme_bmeequities_marketandorder_bmegate_v1_6.price_tick_rule.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.price_tick_rule.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.price_tick_rule.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.price_tick_rule.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.price_tick_rule, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Priority

bme_bmeequities_marketandorder_bmegate_v1_6.priority = {}

-- Size: Priority
bme_bmeequities_marketandorder_bmegate_v1_6.priority.size = 4

-- Parse: Priority
bme_bmeequities_marketandorder_bmegate_v1_6.priority.parse = TvbRange.le_uint

-- Display: Priority
bme_bmeequities_marketandorder_bmegate_v1_6.priority.display = function(value)
  return "Priority: "..value
end

-- Dissect: Priority
bme_bmeequities_marketandorder_bmegate_v1_6.priority.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.priority.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.priority.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.priority.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.priority, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Priority 2: Priority

bme_bmeequities_marketandorder_bmegate_v1_6.priority_2 = {}

-- Size: Priority 2
bme_bmeequities_marketandorder_bmegate_v1_6.priority_2.size = 4

-- Parse: Priority 2
bme_bmeequities_marketandorder_bmegate_v1_6.priority_2.parse = TvbRange.le_uint

-- Display: Priority 2
bme_bmeequities_marketandorder_bmegate_v1_6.priority_2.display = function(value)
  return "Priority 2: "..value
end

-- Dissect: Priority 2
bme_bmeequities_marketandorder_bmegate_v1_6.priority_2.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.priority_2.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.priority_2.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.priority_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.priority_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Protocol Version: Identification of the binary protocol version

bme_bmeequities_marketandorder_bmegate_v1_6.protocol_version = {}

-- Size: Protocol Version
bme_bmeequities_marketandorder_bmegate_v1_6.protocol_version.size = 6

-- Display: Protocol Version
bme_bmeequities_marketandorder_bmegate_v1_6.protocol_version.labels = {
  ["BBP001"] = "Protocol Version: BBP001 (BBP001)",
  ["BP1.3W"] = "Protocol Version: BP13W (BP1.3W)",
  ["BP1.4W"] = "Protocol Version: BP14W (BP1.4W)",
  ["BP1.5W"] = "Protocol Version: BP15W (BP1.5W)",
  ["BP1.6W"] = "Protocol Version: BP16W (BP1.6W)",
}

bme_bmeequities_marketandorder_bmegate_v1_6.protocol_version.display = function(value)
  return bme_bmeequities_marketandorder_bmegate_v1_6.protocol_version.labels[value] or "Protocol Version: Unknown("..value..")"
end

-- Dissect: Protocol Version
bme_bmeequities_marketandorder_bmegate_v1_6.protocol_version.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.protocol_version.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz()
  else
    value = range:string()
  end

  local display = bme_bmeequities_marketandorder_bmegate_v1_6.protocol_version.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Protocol Version: No Value"
  end

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.protocol_version, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Publish Date And Time: Publication Date and Time in nanoseconds since 1-jan-1970 UTC

bme_bmeequities_marketandorder_bmegate_v1_6.publish_date_and_time = {}

-- Size: Publish Date And Time
bme_bmeequities_marketandorder_bmegate_v1_6.publish_date_and_time.size = 8

-- Parse: Publish Date And Time
bme_bmeequities_marketandorder_bmegate_v1_6.publish_date_and_time.parse = TvbRange.le_int64

-- Dissect: Publish Date And Time
bme_bmeequities_marketandorder_bmegate_v1_6.publish_date_and_time.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.publish_date_and_time.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.publish_date_and_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.publish_date_and_time
  if bme_bmeequities_marketandorder_bmegate_v1_6.timestamp_format == 3 then field = omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.publish_date_and_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Put Or Call: Indicates whether the contract is a put or a call

bme_bmeequities_marketandorder_bmegate_v1_6.put_or_call = {}

-- Size: Put Or Call
bme_bmeequities_marketandorder_bmegate_v1_6.put_or_call.size = 1

-- Parse: Put Or Call
bme_bmeequities_marketandorder_bmegate_v1_6.put_or_call.parse = TvbRange.string

-- Display: Put Or Call
bme_bmeequities_marketandorder_bmegate_v1_6.put_or_call.labels = {
  ["C"] = "Put Or Call: Call (C)",
  ["P"] = "Put Or Call: Put (P)",
  ["O"] = "Put Or Call: Other (O)",
}

bme_bmeequities_marketandorder_bmegate_v1_6.put_or_call.display = function(value)
  return bme_bmeequities_marketandorder_bmegate_v1_6.put_or_call.labels[value] or "Put Or Call: Unknown("..value..")"
end

-- Dissect: Put Or Call
bme_bmeequities_marketandorder_bmegate_v1_6.put_or_call.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.put_or_call.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.put_or_call.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.put_or_call.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.put_or_call, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Received Dept Id

bme_bmeequities_marketandorder_bmegate_v1_6.received_dept_id = {}

-- Size: Received Dept Id
bme_bmeequities_marketandorder_bmegate_v1_6.received_dept_id.size = 1

-- Parse: Received Dept Id
bme_bmeequities_marketandorder_bmegate_v1_6.received_dept_id.parse = TvbRange.string

-- Display: Received Dept Id
bme_bmeequities_marketandorder_bmegate_v1_6.received_dept_id.display = function(value)
  if value == "I" then
    return "Received Dept Id: Orders Placed Through The Internet (I)"
  end
  if value == "B" then
    return "Received Dept Id: Orders Placed Through The Bank Branch Network (B)"
  end
  if value == "T" then
    return "Received Dept Id: Orders Placed Through Automatic Trading Systems (T)"
  end
  if value == "C" then
    return "Received Dept Id: Orders Placed By Important Clients (C)"
  end
  if value == "O" then
    return "Received Dept Id: Others (O)"
  end
  if value == " " then
    return "Received Dept Id: Na Workstation (<whitespace>)"
  end

  return "Received Dept Id: Unknown("..value..")"
end

-- Dissect: Received Dept Id
bme_bmeequities_marketandorder_bmegate_v1_6.received_dept_id.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.received_dept_id.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.received_dept_id.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.received_dept_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.received_dept_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Received Dept Id 2

bme_bmeequities_marketandorder_bmegate_v1_6.received_dept_id_2 = {}

-- Size: Received Dept Id 2
bme_bmeequities_marketandorder_bmegate_v1_6.received_dept_id_2.size = 1

-- Parse: Received Dept Id 2
bme_bmeequities_marketandorder_bmegate_v1_6.received_dept_id_2.parse = TvbRange.string

-- Display: Received Dept Id 2
bme_bmeequities_marketandorder_bmegate_v1_6.received_dept_id_2.display = function(value)
  if value == "I" then
    return "Received Dept Id 2: Orders Placed Through The Internet (I)"
  end
  if value == "B" then
    return "Received Dept Id 2: Orders Placed Through The Bank Branch Network (B)"
  end
  if value == "T" then
    return "Received Dept Id 2: Orders Placed Through Automatic Trading Systems (T)"
  end
  if value == "C" then
    return "Received Dept Id 2: Orders Placed By Important Clients (C)"
  end
  if value == "O" then
    return "Received Dept Id 2: Others (O)"
  end
  if value == " " then
    return "Received Dept Id 2: Na Workstation (<whitespace>)"
  end

  return "Received Dept Id 2: Unknown("..value..")"
end

-- Dissect: Received Dept Id 2
bme_bmeequities_marketandorder_bmegate_v1_6.received_dept_id_2.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.received_dept_id_2.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.received_dept_id_2.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.received_dept_id_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.received_dept_id_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ref Msg Type: Type of message responded to

bme_bmeequities_marketandorder_bmegate_v1_6.ref_msg_type = {}

-- Size: Ref Msg Type
bme_bmeequities_marketandorder_bmegate_v1_6.ref_msg_type.size = 1

-- Parse: Ref Msg Type
bme_bmeequities_marketandorder_bmegate_v1_6.ref_msg_type.parse = TvbRange.uint

-- Display: Ref Msg Type
bme_bmeequities_marketandorder_bmegate_v1_6.ref_msg_type.display = function(value)
  return "Ref Msg Type: "..value
end

-- Dissect: Ref Msg Type
bme_bmeequities_marketandorder_bmegate_v1_6.ref_msg_type.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.ref_msg_type.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.ref_msg_type.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.ref_msg_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.ref_msg_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reference Price

bme_bmeequities_marketandorder_bmegate_v1_6.reference_price = {}

-- Size: Reference Price
bme_bmeequities_marketandorder_bmegate_v1_6.reference_price.size = 8

-- Parse: Reference Price
bme_bmeequities_marketandorder_bmegate_v1_6.reference_price.parse = TvbRange.le_int64

-- Display: Reference Price
bme_bmeequities_marketandorder_bmegate_v1_6.reference_price.display = function(value)
  return "Reference Price: "..value
end

-- Translate: Reference Price
bme_bmeequities_marketandorder_bmegate_v1_6.reference_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Reference Price
bme_bmeequities_marketandorder_bmegate_v1_6.reference_price.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.reference_price.size
  local range = buffer(offset, length)
  local raw = bme_bmeequities_marketandorder_bmegate_v1_6.reference_price.parse(range)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.reference_price.translate(raw)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.reference_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.reference_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reference Trading Venue

bme_bmeequities_marketandorder_bmegate_v1_6.reference_trading_venue = {}

-- Size: Reference Trading Venue
bme_bmeequities_marketandorder_bmegate_v1_6.reference_trading_venue.size = 1

-- Parse: Reference Trading Venue
bme_bmeequities_marketandorder_bmegate_v1_6.reference_trading_venue.parse = TvbRange.string

-- Display: Reference Trading Venue
bme_bmeequities_marketandorder_bmegate_v1_6.reference_trading_venue.labels = {
  ["1"] = "Reference Trading Venue: Valencia (1)",
  ["2"] = "Reference Trading Venue: Bilbao (2)",
  ["4"] = "Reference Trading Venue: Barcelona (4)",
  ["8"] = "Reference Trading Venue: Madrid (8)",
}

bme_bmeequities_marketandorder_bmegate_v1_6.reference_trading_venue.display = function(value)
  return bme_bmeequities_marketandorder_bmegate_v1_6.reference_trading_venue.labels[value] or "Reference Trading Venue: Unknown("..value..")"
end

-- Dissect: Reference Trading Venue
bme_bmeequities_marketandorder_bmegate_v1_6.reference_trading_venue.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.reference_trading_venue.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.reference_trading_venue.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.reference_trading_venue.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.reference_trading_venue, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Request Id: Request ID (for application feedback)

bme_bmeequities_marketandorder_bmegate_v1_6.request_id = {}

-- Size: Request Id
bme_bmeequities_marketandorder_bmegate_v1_6.request_id.size = 4

-- Parse: Request Id
bme_bmeequities_marketandorder_bmegate_v1_6.request_id.parse = TvbRange.le_uint

-- Display: Request Id
bme_bmeequities_marketandorder_bmegate_v1_6.request_id.display = function(value)
  return "Request Id: "..value
end

-- Dissect: Request Id
bme_bmeequities_marketandorder_bmegate_v1_6.request_id.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.request_id.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.request_id.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.request_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.request_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Request Id 2: Request ID (for application feedback)

bme_bmeequities_marketandorder_bmegate_v1_6.request_id_2 = {}

-- Size: Request Id 2
bme_bmeequities_marketandorder_bmegate_v1_6.request_id_2.size = 4

-- Parse: Request Id 2
bme_bmeequities_marketandorder_bmegate_v1_6.request_id_2.parse = TvbRange.le_uint

-- Display: Request Id 2
bme_bmeequities_marketandorder_bmegate_v1_6.request_id_2.display = function(value)
  return "Request Id 2: "..value
end

-- Dissect: Request Id 2
bme_bmeequities_marketandorder_bmegate_v1_6.request_id_2.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.request_id_2.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.request_id_2.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.request_id_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.request_id_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Retail Flag: Order/Quote only for retailers

bme_bmeequities_marketandorder_bmegate_v1_6.retail_flag = {}

-- Size: Retail Flag
bme_bmeequities_marketandorder_bmegate_v1_6.retail_flag.size = 1

-- Parse: Retail Flag
bme_bmeequities_marketandorder_bmegate_v1_6.retail_flag.parse = TvbRange.uint

-- Display: Retail Flag
bme_bmeequities_marketandorder_bmegate_v1_6.retail_flag.display = function(value)
  if value == 0 then
    return "Retail Flag: False (0)"
  end
  if value == 1 then
    return "Retail Flag: True (1)"
  end
  if value == 255 then
    return "Retail Flag: No Value"
  end

  return "Retail Flag: Unknown("..value..")"
end

-- Dissect: Retail Flag
bme_bmeequities_marketandorder_bmegate_v1_6.retail_flag.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.retail_flag.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.retail_flag.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.retail_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.retail_flag, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Retail Flag 2: Order/Quote only for retailers

bme_bmeequities_marketandorder_bmegate_v1_6.retail_flag_2 = {}

-- Size: Retail Flag 2
bme_bmeequities_marketandorder_bmegate_v1_6.retail_flag_2.size = 1

-- Parse: Retail Flag 2
bme_bmeequities_marketandorder_bmegate_v1_6.retail_flag_2.parse = TvbRange.uint

-- Display: Retail Flag 2
bme_bmeequities_marketandorder_bmegate_v1_6.retail_flag_2.display = function(value)
  if value == 0 then
    return "Retail Flag 2: False (0)"
  end
  if value == 1 then
    return "Retail Flag 2: True (1)"
  end
  if value == 255 then
    return "Retail Flag 2: No Value"
  end

  return "Retail Flag 2: Unknown("..value..")"
end

-- Dissect: Retail Flag 2
bme_bmeequities_marketandorder_bmegate_v1_6.retail_flag_2.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.retail_flag_2.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.retail_flag_2.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.retail_flag_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.retail_flag_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Retail Service Flag: Availability of Retail Service for the security

bme_bmeequities_marketandorder_bmegate_v1_6.retail_service_flag = {}

-- Size: Retail Service Flag
bme_bmeequities_marketandorder_bmegate_v1_6.retail_service_flag.size = 1

-- Parse: Retail Service Flag
bme_bmeequities_marketandorder_bmegate_v1_6.retail_service_flag.parse = TvbRange.uint

-- Display: Retail Service Flag
bme_bmeequities_marketandorder_bmegate_v1_6.retail_service_flag.display = function(value)
  if value == 0 then
    return "Retail Service Flag: False (0)"
  end
  if value == 1 then
    return "Retail Service Flag: True (1)"
  end
  if value == 255 then
    return "Retail Service Flag: No Value"
  end

  return "Retail Service Flag: Unknown("..value..")"
end

-- Dissect: Retail Service Flag
bme_bmeequities_marketandorder_bmegate_v1_6.retail_service_flag.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.retail_service_flag.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.retail_service_flag.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.retail_service_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.retail_service_flag, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Round Lot: Lot Size

bme_bmeequities_marketandorder_bmegate_v1_6.round_lot = {}

-- Size: Round Lot
bme_bmeequities_marketandorder_bmegate_v1_6.round_lot.size = 4

-- Parse: Round Lot
bme_bmeequities_marketandorder_bmegate_v1_6.round_lot.parse = TvbRange.le_uint

-- Display: Round Lot
bme_bmeequities_marketandorder_bmegate_v1_6.round_lot.display = function(value)
  return "Round Lot: "..value
end

-- Dissect: Round Lot
bme_bmeequities_marketandorder_bmegate_v1_6.round_lot.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.round_lot.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.round_lot.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.round_lot.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.round_lot, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Secondary Exec Id: History number

bme_bmeequities_marketandorder_bmegate_v1_6.secondary_exec_id = {}

-- Size: Secondary Exec Id
bme_bmeequities_marketandorder_bmegate_v1_6.secondary_exec_id.size = 4

-- Parse: Secondary Exec Id
bme_bmeequities_marketandorder_bmegate_v1_6.secondary_exec_id.parse = TvbRange.le_uint

-- Display: Secondary Exec Id
bme_bmeequities_marketandorder_bmegate_v1_6.secondary_exec_id.display = function(value)
  return "Secondary Exec Id: "..value
end

-- Dissect: Secondary Exec Id
bme_bmeequities_marketandorder_bmegate_v1_6.secondary_exec_id.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.secondary_exec_id.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.secondary_exec_id.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.secondary_exec_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.secondary_exec_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Secondary Exec Id 2: History number

bme_bmeequities_marketandorder_bmegate_v1_6.secondary_exec_id_2 = {}

-- Size: Secondary Exec Id 2
bme_bmeequities_marketandorder_bmegate_v1_6.secondary_exec_id_2.size = 4

-- Parse: Secondary Exec Id 2
bme_bmeequities_marketandorder_bmegate_v1_6.secondary_exec_id_2.parse = TvbRange.le_uint

-- Display: Secondary Exec Id 2
bme_bmeequities_marketandorder_bmegate_v1_6.secondary_exec_id_2.display = function(value)
  return "Secondary Exec Id 2: "..value
end

-- Dissect: Secondary Exec Id 2
bme_bmeequities_marketandorder_bmegate_v1_6.secondary_exec_id_2.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.secondary_exec_id_2.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.secondary_exec_id_2.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.secondary_exec_id_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.secondary_exec_id_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Secondary Order Id: System Order Number

bme_bmeequities_marketandorder_bmegate_v1_6.secondary_order_id = {}

-- Size: Secondary Order Id
bme_bmeequities_marketandorder_bmegate_v1_6.secondary_order_id.size = 4

-- Parse: Secondary Order Id
bme_bmeequities_marketandorder_bmegate_v1_6.secondary_order_id.parse = TvbRange.le_uint

-- Display: Secondary Order Id
bme_bmeequities_marketandorder_bmegate_v1_6.secondary_order_id.display = function(value)
  return "Secondary Order Id: "..value
end

-- Dissect: Secondary Order Id
bme_bmeequities_marketandorder_bmegate_v1_6.secondary_order_id.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.secondary_order_id.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.secondary_order_id.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.secondary_order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.secondary_order_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Secondary Order Id 2: System Order Number

bme_bmeequities_marketandorder_bmegate_v1_6.secondary_order_id_2 = {}

-- Size: Secondary Order Id 2
bme_bmeequities_marketandorder_bmegate_v1_6.secondary_order_id_2.size = 4

-- Parse: Secondary Order Id 2
bme_bmeequities_marketandorder_bmegate_v1_6.secondary_order_id_2.parse = TvbRange.le_uint

-- Display: Secondary Order Id 2
bme_bmeequities_marketandorder_bmegate_v1_6.secondary_order_id_2.display = function(value)
  return "Secondary Order Id 2: "..value
end

-- Dissect: Secondary Order Id 2
bme_bmeequities_marketandorder_bmegate_v1_6.secondary_order_id_2.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.secondary_order_id_2.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.secondary_order_id_2.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.secondary_order_id_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.secondary_order_id_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Code: Instrument (or Book) code

bme_bmeequities_marketandorder_bmegate_v1_6.security_code = {}

-- Size: Security Code
bme_bmeequities_marketandorder_bmegate_v1_6.security_code.size = 4

-- Parse: Security Code
bme_bmeequities_marketandorder_bmegate_v1_6.security_code.parse = TvbRange.le_uint

-- Display: Security Code
bme_bmeequities_marketandorder_bmegate_v1_6.security_code.display = function(value)
  -- Check if field has value
  if value == 0 then
    return "Security Code: Not Specified"
  end

  return "Security Code: "..value
end

-- Dissect: Security Code
bme_bmeequities_marketandorder_bmegate_v1_6.security_code.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.security_code.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.security_code.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.security_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.security_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Description

bme_bmeequities_marketandorder_bmegate_v1_6.security_description = {}

-- Size: Security Description
bme_bmeequities_marketandorder_bmegate_v1_6.security_description.size = 80

-- Display: Security Description
bme_bmeequities_marketandorder_bmegate_v1_6.security_description.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Security Description: No Value"
  end

  return "Security Description: "..value
end

-- Dissect: Security Description
bme_bmeequities_marketandorder_bmegate_v1_6.security_description.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.security_description.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz()
  else
    value = range:string()
  end

  local display = bme_bmeequities_marketandorder_bmegate_v1_6.security_description.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.security_description, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Group

bme_bmeequities_marketandorder_bmegate_v1_6.security_group = {}

-- Size: Security Group
bme_bmeequities_marketandorder_bmegate_v1_6.security_group.size = 2

-- Display: Security Group
bme_bmeequities_marketandorder_bmegate_v1_6.security_group.labels = {
  ["AC"] = "Security Group: Shares (AC)",
  ["CE"] = "Security Group: Electronic Pits (CE)",
  ["CP"] = "Security Group: Cuotas Participativas Savings Banks Shares (CP)",
  ["DE"] = "Security Group: Rights (DE)",
  ["NC"] = "Security Group: Non Traded Funds (NC)",
  ["SY"] = "Security Group: Underlyings (SY)",
  ["OA"] = "Security Group: ETFs (OA)",
  ["WA"] = "Security Group: Warrants (WA)",
  ["WC"] = "Security Group: Certificates (WC)",
  ["WO"] = "Security Group: Other (WO)",
  ["EE"] = "Security Group: Growth Companies (EE)",
  ["FC"] = "Security Group: Venture Capital (FC)",
  ["FO"] = "Security Group: Listed Investment Funds (FO)",
  ["IC"] = "Security Group: Funds Of Hedge Funds (IC)",
  ["IL"] = "Security Group: Hedge Funds (IL)",
  ["SI"] = "Security Group: SICAVs (SI)",
  ["SO"] = "Security Group: SOCIMI (SO)",
  ["SC"] = "Security Group: BME ScaleUp (SC)",
  ["AL"] = "Security Group: LATIBEX Shares (AL)",
  ["DL"] = "Security Group: LATIBEX Rights (DL)",
}

bme_bmeequities_marketandorder_bmegate_v1_6.security_group.display = function(value)
  return bme_bmeequities_marketandorder_bmegate_v1_6.security_group.labels[value] or "Security Group: Unknown("..value..")"
end

-- Dissect: Security Group
bme_bmeequities_marketandorder_bmegate_v1_6.security_group.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.security_group.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz()
  else
    value = range:string()
  end

  local display = bme_bmeequities_marketandorder_bmegate_v1_6.security_group.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.security_group, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Name

bme_bmeequities_marketandorder_bmegate_v1_6.security_name = {}

-- Size: Security Name
bme_bmeequities_marketandorder_bmegate_v1_6.security_name.size = 40

-- Display: Security Name
bme_bmeequities_marketandorder_bmegate_v1_6.security_name.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Security Name: No Value"
  end

  return "Security Name: "..value
end

-- Dissect: Security Name
bme_bmeequities_marketandorder_bmegate_v1_6.security_name.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.security_name.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz()
  else
    value = range:string()
  end

  local display = bme_bmeequities_marketandorder_bmegate_v1_6.security_name.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.security_name, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Status

bme_bmeequities_marketandorder_bmegate_v1_6.security_status = {}

-- Size: Security Status
bme_bmeequities_marketandorder_bmegate_v1_6.security_status.size = 1

-- Parse: Security Status
bme_bmeequities_marketandorder_bmegate_v1_6.security_status.parse = TvbRange.string

-- Display: Security Status
bme_bmeequities_marketandorder_bmegate_v1_6.security_status.labels = {
  ["1"] = "Security Status: Active (1)",
  ["2"] = "Security Status: Inactive Provissionaly Assumed (2)",
}

bme_bmeequities_marketandorder_bmegate_v1_6.security_status.display = function(value)
  return bme_bmeequities_marketandorder_bmegate_v1_6.security_status.labels[value] or "Security Status: Unknown("..value..")"
end

-- Dissect: Security Status
bme_bmeequities_marketandorder_bmegate_v1_6.security_status.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.security_status.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.security_status.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.security_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.security_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Sub Type: Subtype

bme_bmeequities_marketandorder_bmegate_v1_6.security_sub_type = {}

-- Size: Security Sub Type
bme_bmeequities_marketandorder_bmegate_v1_6.security_sub_type.size = 2

-- Display: Security Sub Type
bme_bmeequities_marketandorder_bmegate_v1_6.security_sub_type.labels = {
  ["AE"] = "Security Sub Type: Spanish Stocks (AE)",
  ["AI"] = "Security Sub Type: Foreign Stocks (AI)",
  ["CV"] = "Security Sub Type: Basket (CV)",
  ["II"] = "Security Sub Type: Foreign Index (II)",
  ["IN"] = "Security Sub Type: Domestic Index (IN)",
  ["MP"] = "Security Sub Type: Commodities (MP)",
  ["OT"] = "Security Sub Type: Other (OT)",
  ["TC"] = "Security Sub Type: Currency And Exchange Rates (TC)",
  ["TI"] = "Security Sub Type: Interest Rate (TI)",
  ["A"] = "Security Sub Type: Dj Indust Av (A)",
  ["B"] = "Security Sub Type: Latibex As (B)",
  ["C"] = "Security Sub Type: Ibex Medium Cap (C)",
  ["D"] = "Security Sub Type: Ibex Top Dividendo (D)",
  ["E"] = "Security Sub Type: Eurostoxx 50 (E)",
  ["H"] = "Security Sub Type: Ibex Impacto (H)",
  ["I"] = "Security Sub Type: Ibex 35 (I)",
  ["L"] = "Security Sub Type: Latibex Bras (L)",
  ["N"] = "Security Sub Type: Ftse 4 Good Ibx (N)",
  ["O"] = "Security Sub Type: Afimonetario (O)",
  ["Q"] = "Security Sub Type: Nasdaq 100 (Q)",
  ["R"] = "Security Sub Type: Afibonos (R)",
  ["S"] = "Security Sub Type: Ibex Small Cap (S)",
  ["T"] = "Security Sub Type: Latibex Top (T)",
  ["Z"] = "Security Sub Type: Generic (Z)",
}

bme_bmeequities_marketandorder_bmegate_v1_6.security_sub_type.display = function(value)
  return bme_bmeequities_marketandorder_bmegate_v1_6.security_sub_type.labels[value] or "Security Sub Type: Unknown("..value..")"
end

-- Dissect: Security Sub Type
bme_bmeequities_marketandorder_bmegate_v1_6.security_sub_type.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.security_sub_type.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz()
  else
    value = range:string()
  end

  local display = bme_bmeequities_marketandorder_bmegate_v1_6.security_sub_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.security_sub_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Trading Status

bme_bmeequities_marketandorder_bmegate_v1_6.security_trading_status = {}

-- Size: Security Trading Status
bme_bmeequities_marketandorder_bmegate_v1_6.security_trading_status.size = 1

-- Parse: Security Trading Status
bme_bmeequities_marketandorder_bmegate_v1_6.security_trading_status.parse = TvbRange.uint

-- Display: Security Trading Status
bme_bmeequities_marketandorder_bmegate_v1_6.security_trading_status.labels = {
  [17] = "Security Trading Status: Ready To Trade (17)",
  [18] = "Security Trading Status: Not Available For Trading (18)",
  [19] = "Security Trading Status: Not Traded On This Segment (19)",
  [20] = "Security Trading Status: Unknown Or Invalid (20)",
  [21] = "Security Trading Status: Pre Open (21)",
  [26] = "Security Trading Status: Post Close Ready To Trade In Tal (26)",
  [23] = "Security Trading Status: Fast Market (23)",
  [100] = "Security Trading Status: Extraordinary Market Conditions (100)",
}

bme_bmeequities_marketandorder_bmegate_v1_6.security_trading_status.display = function(value)
  return bme_bmeequities_marketandorder_bmegate_v1_6.security_trading_status.labels[value] or "Security Trading Status: Unknown("..value..")"
end

-- Dissect: Security Trading Status
bme_bmeequities_marketandorder_bmegate_v1_6.security_trading_status.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.security_trading_status.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.security_trading_status.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.security_trading_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.security_trading_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Type

bme_bmeequities_marketandorder_bmegate_v1_6.security_type = {}

-- Size: Security Type
bme_bmeequities_marketandorder_bmegate_v1_6.security_type.size = 2

-- Display: Security Type
bme_bmeequities_marketandorder_bmegate_v1_6.security_type.labels = {
  ["A"] = "Security Type: Stocks (A)",
  ["B"] = "Security Type: Structured Bonds (B)",
  ["C"] = "Security Type: Certificates (C)",
  ["D"] = "Security Type: Subscription Rights (D)",
  ["E"] = "Security Type: Hedge Funds (E)",
  ["F"] = "Security Type: Funds (F)",
  ["FA"] = "Security Type: Listed Investment Funds (FA)",
  ["G"] = "Security Type: Discount (G)",
  ["H"] = "Security Type: Bonus Cap (H)",
  ["I"] = "Security Type: Inlines (I)",
  ["J"] = "Security Type: Stay Low (J)",
  ["K"] = "Security Type: Bonus (K)",
  ["L"] = "Security Type: Sprint (L)",
  ["M"] = "Security Type: Very New Shares (M)",
  ["N"] = "Security Type: New Stocks (N)",
  ["O"] = "Security Type: Other Products (O)",
  ["P"] = "Security Type: Turbo Pros (P)",
  ["R"] = "Security Type: Preferred Shares (R)",
  ["S"] = "Security Type: Underlyings (S)",
  ["T"] = "Security Type: Turbo Warrants (T)",
  ["U"] = "Security Type: Cuotas Participativas Savings Banks Shares (U)",
  ["V"] = "Security Type: Convertible Bond Rights (V)",
  ["W"] = "Security Type: Warrants (W)",
  ["X"] = "Security Type: Participations (X)",
  ["Y"] = "Security Type: Stay High (Y)",
  ["Z"] = "Security Type: Multi (Z)",
  ["1"] = "Security Type: Sica Vs Vl D 1 (1)",
  ["2"] = "Security Type: Sica Vs Vl D 2 (2)",
  ["3"] = "Security Type: Sica Vs Vl D 3 (3)",
}

bme_bmeequities_marketandorder_bmegate_v1_6.security_type.display = function(value)
  return bme_bmeequities_marketandorder_bmegate_v1_6.security_type.labels[value] or "Security Type: Unknown("..value..")"
end

-- Dissect: Security Type
bme_bmeequities_marketandorder_bmegate_v1_6.security_type.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.security_type.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz()
  else
    value = range:string()
  end

  local display = bme_bmeequities_marketandorder_bmegate_v1_6.security_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.security_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Self Match Prevention: Indicates whether the security admits self- match prevention

bme_bmeequities_marketandorder_bmegate_v1_6.self_match_prevention = {}

-- Size: Self Match Prevention
bme_bmeequities_marketandorder_bmegate_v1_6.self_match_prevention.size = 1

-- Parse: Self Match Prevention
bme_bmeequities_marketandorder_bmegate_v1_6.self_match_prevention.parse = TvbRange.uint

-- Display: Self Match Prevention
bme_bmeequities_marketandorder_bmegate_v1_6.self_match_prevention.display = function(value)
  if value == 0 then
    return "Self Match Prevention: False (0)"
  end
  if value == 1 then
    return "Self Match Prevention: True (1)"
  end
  if value == 255 then
    return "Self Match Prevention: No Value"
  end

  return "Self Match Prevention: Unknown("..value..")"
end

-- Dissect: Self Match Prevention
bme_bmeequities_marketandorder_bmegate_v1_6.self_match_prevention.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.self_match_prevention.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.self_match_prevention.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.self_match_prevention.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.self_match_prevention, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Self Match Prevention Id

bme_bmeequities_marketandorder_bmegate_v1_6.self_match_prevention_id = {}

-- Size: Self Match Prevention Id
bme_bmeequities_marketandorder_bmegate_v1_6.self_match_prevention_id.size = 2

-- Parse: Self Match Prevention Id
bme_bmeequities_marketandorder_bmegate_v1_6.self_match_prevention_id.parse = TvbRange.le_uint

-- Display: Self Match Prevention Id
bme_bmeequities_marketandorder_bmegate_v1_6.self_match_prevention_id.display = function(value)
  return "Self Match Prevention Id: "..value
end

-- Dissect: Self Match Prevention Id
bme_bmeequities_marketandorder_bmegate_v1_6.self_match_prevention_id.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.self_match_prevention_id.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.self_match_prevention_id.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.self_match_prevention_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.self_match_prevention_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Self Match Prevention Id 2

bme_bmeequities_marketandorder_bmegate_v1_6.self_match_prevention_id_2 = {}

-- Size: Self Match Prevention Id 2
bme_bmeequities_marketandorder_bmegate_v1_6.self_match_prevention_id_2.size = 2

-- Parse: Self Match Prevention Id 2
bme_bmeequities_marketandorder_bmegate_v1_6.self_match_prevention_id_2.parse = TvbRange.le_uint

-- Display: Self Match Prevention Id 2
bme_bmeequities_marketandorder_bmegate_v1_6.self_match_prevention_id_2.display = function(value)
  return "Self Match Prevention Id 2: "..value
end

-- Dissect: Self Match Prevention Id 2
bme_bmeequities_marketandorder_bmegate_v1_6.self_match_prevention_id_2.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.self_match_prevention_id_2.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.self_match_prevention_id_2.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.self_match_prevention_id_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.self_match_prevention_id_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Self Match Prevention Type

bme_bmeequities_marketandorder_bmegate_v1_6.self_match_prevention_type = {}

-- Size: Self Match Prevention Type
bme_bmeequities_marketandorder_bmegate_v1_6.self_match_prevention_type.size = 1

-- Parse: Self Match Prevention Type
bme_bmeequities_marketandorder_bmegate_v1_6.self_match_prevention_type.parse = TvbRange.string

-- Display: Self Match Prevention Type
bme_bmeequities_marketandorder_bmegate_v1_6.self_match_prevention_type.display = function(value)
  if value == " " then
    return "Self Match Prevention Type: Na Or Default Behaviour Aggressive Order Is Rejected (<whitespace>)"
  end
  if value == "1" then
    return "Self Match Prevention Type: Reject Aggressive Order (1)"
  end
  if value == "2" then
    return "Self Match Prevention Type: Cancel Pasive Order (2)"
  end
  if value == "3" then
    return "Self Match Prevention Type: Cancel Both Passive And Aggressive Order (3)"
  end
  if value == "4" then
    return "Self Match Prevention Type: No Order Cancelled (4)"
  end

  return "Self Match Prevention Type: Unknown("..value..")"
end

-- Dissect: Self Match Prevention Type
bme_bmeequities_marketandorder_bmegate_v1_6.self_match_prevention_type.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.self_match_prevention_type.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.self_match_prevention_type.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.self_match_prevention_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.self_match_prevention_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Self Match Prevention Type 2

bme_bmeequities_marketandorder_bmegate_v1_6.self_match_prevention_type_2 = {}

-- Size: Self Match Prevention Type 2
bme_bmeequities_marketandorder_bmegate_v1_6.self_match_prevention_type_2.size = 1

-- Parse: Self Match Prevention Type 2
bme_bmeequities_marketandorder_bmegate_v1_6.self_match_prevention_type_2.parse = TvbRange.string

-- Display: Self Match Prevention Type 2
bme_bmeequities_marketandorder_bmegate_v1_6.self_match_prevention_type_2.display = function(value)
  if value == " " then
    return "Self Match Prevention Type 2: Na Or Default Behaviour Aggressive Order Is Rejected (<whitespace>)"
  end
  if value == "1" then
    return "Self Match Prevention Type 2: Reject Aggressive Order (1)"
  end
  if value == "2" then
    return "Self Match Prevention Type 2: Cancel Pasive Order (2)"
  end
  if value == "3" then
    return "Self Match Prevention Type 2: Cancel Both Passive And Aggressive Order (3)"
  end
  if value == "4" then
    return "Self Match Prevention Type 2: No Order Cancelled (4)"
  end

  return "Self Match Prevention Type 2: Unknown("..value..")"
end

-- Dissect: Self Match Prevention Type 2
bme_bmeequities_marketandorder_bmegate_v1_6.self_match_prevention_type_2.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.self_match_prevention_type_2.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.self_match_prevention_type_2.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.self_match_prevention_type_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.self_match_prevention_type_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence Number: Message sequence number

bme_bmeequities_marketandorder_bmegate_v1_6.sequence_number = {}

-- Size: Sequence Number
bme_bmeequities_marketandorder_bmegate_v1_6.sequence_number.size = 4

-- Parse: Sequence Number
bme_bmeequities_marketandorder_bmegate_v1_6.sequence_number.parse = TvbRange.le_uint

-- Display: Sequence Number
bme_bmeequities_marketandorder_bmegate_v1_6.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
bme_bmeequities_marketandorder_bmegate_v1_6.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.sequence_number.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.sequence_number.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence Number To: Actual sequence number corresponding to the Snapshot

bme_bmeequities_marketandorder_bmegate_v1_6.sequence_number_to = {}

-- Size: Sequence Number To
bme_bmeequities_marketandorder_bmegate_v1_6.sequence_number_to.size = 4

-- Parse: Sequence Number To
bme_bmeequities_marketandorder_bmegate_v1_6.sequence_number_to.parse = TvbRange.le_uint

-- Display: Sequence Number To
bme_bmeequities_marketandorder_bmegate_v1_6.sequence_number_to.display = function(value)
  return "Sequence Number To: "..value
end

-- Dissect: Sequence Number To
bme_bmeequities_marketandorder_bmegate_v1_6.sequence_number_to.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.sequence_number_to.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.sequence_number_to.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.sequence_number_to.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.sequence_number_to, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session Date

bme_bmeequities_marketandorder_bmegate_v1_6.session_date = {}

-- Size: Session Date
bme_bmeequities_marketandorder_bmegate_v1_6.session_date.size = 4

-- Parse: Session Date
bme_bmeequities_marketandorder_bmegate_v1_6.session_date.parse = TvbRange.le_int

-- Display: Session Date
bme_bmeequities_marketandorder_bmegate_v1_6.session_date.display = function(value)
  return string.format("Session Date: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: Session Date
bme_bmeequities_marketandorder_bmegate_v1_6.session_date.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.session_date.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.session_date.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.session_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.session_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session Reject Reason: Code indicating the rejection motive

bme_bmeequities_marketandorder_bmegate_v1_6.session_reject_reason = {}

-- Size: Session Reject Reason
bme_bmeequities_marketandorder_bmegate_v1_6.session_reject_reason.size = 1

-- Parse: Session Reject Reason
bme_bmeequities_marketandorder_bmegate_v1_6.session_reject_reason.parse = TvbRange.uint

-- Display: Session Reject Reason
bme_bmeequities_marketandorder_bmegate_v1_6.session_reject_reason.labels = {
  [11] = "Session Reject Reason: Invalid Msg Type (11)",
  [30] = "Session Reject Reason: Wrong Message Size (30)",
  [31] = "Session Reject Reason: Throttle Limit Exceeded (31)",
  [33] = "Session Reject Reason: Invalid Client Session Status (33)",
  [99] = "Session Reject Reason: Other (99)",
}

bme_bmeequities_marketandorder_bmegate_v1_6.session_reject_reason.display = function(value)
  return bme_bmeequities_marketandorder_bmegate_v1_6.session_reject_reason.labels[value] or "Session Reject Reason: Unknown("..value..")"
end

-- Dissect: Session Reject Reason
bme_bmeequities_marketandorder_bmegate_v1_6.session_reject_reason.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.session_reject_reason.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.session_reject_reason.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.session_reject_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.session_reject_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Settl Date: Settlement date

bme_bmeequities_marketandorder_bmegate_v1_6.settl_date = {}

-- Size: Settl Date
bme_bmeequities_marketandorder_bmegate_v1_6.settl_date.size = 4

-- Parse: Settl Date
bme_bmeequities_marketandorder_bmegate_v1_6.settl_date.parse = TvbRange.le_int

-- Display: Settl Date
bme_bmeequities_marketandorder_bmegate_v1_6.settl_date.display = function(value)
  return string.format("Settl Date: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: Settl Date
bme_bmeequities_marketandorder_bmegate_v1_6.settl_date.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.settl_date.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.settl_date.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.settl_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.settl_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Settlement System

bme_bmeequities_marketandorder_bmegate_v1_6.settlement_system = {}

-- Size: Settlement System
bme_bmeequities_marketandorder_bmegate_v1_6.settlement_system.size = 1

-- Parse: Settlement System
bme_bmeequities_marketandorder_bmegate_v1_6.settlement_system.parse = TvbRange.string

-- Display: Settlement System
bme_bmeequities_marketandorder_bmegate_v1_6.settlement_system.labels = {
  ["F"] = "Settlement System: Iberclear (F)",
  ["L"] = "Settlement System: Iberclear Latibex (L)",
}

bme_bmeequities_marketandorder_bmegate_v1_6.settlement_system.display = function(value)
  return bme_bmeequities_marketandorder_bmegate_v1_6.settlement_system.labels[value] or "Settlement System: Unknown("..value..")"
end

-- Dissect: Settlement System
bme_bmeequities_marketandorder_bmegate_v1_6.settlement_system.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.settlement_system.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.settlement_system.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.settlement_system.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.settlement_system, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sicav Counterparty Member: SICAV/Fund Counterparty Member

bme_bmeequities_marketandorder_bmegate_v1_6.sicav_counterparty_member = {}

-- Size: Sicav Counterparty Member
bme_bmeequities_marketandorder_bmegate_v1_6.sicav_counterparty_member.size = 4

-- Display: Sicav Counterparty Member
bme_bmeequities_marketandorder_bmegate_v1_6.sicav_counterparty_member.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Sicav Counterparty Member: No Value"
  end

  return "Sicav Counterparty Member: "..value
end

-- Dissect: Sicav Counterparty Member
bme_bmeequities_marketandorder_bmegate_v1_6.sicav_counterparty_member.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.sicav_counterparty_member.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz()
  else
    value = range:string()
  end

  local display = bme_bmeequities_marketandorder_bmegate_v1_6.sicav_counterparty_member.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.sicav_counterparty_member, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sicav Fund Counterparty Side: Indicates the side of the Counterparty member in a SICAV or Mutual
-- Fund

bme_bmeequities_marketandorder_bmegate_v1_6.sicav_fund_counterparty_side = {}

-- Size: Sicav Fund Counterparty Side
bme_bmeequities_marketandorder_bmegate_v1_6.sicav_fund_counterparty_side.size = 1

-- Display: Sicav Fund Counterparty Side
bme_bmeequities_marketandorder_bmegate_v1_6.sicav_fund_counterparty_side.display = function(value)
  if value == "1" then
    return "Sicav Fund Counterparty Side: Buyer (1)"
  end
  if value == "2" then
    return "Sicav Fund Counterparty Side: Seller (2)"
  end
  if value == " " then
    return "Sicav Fund Counterparty Side: Not Applicable (<whitespace>)"
  end

  return "Sicav Fund Counterparty Side: Unknown("..value..")"
end

-- Dissect: Sicav Fund Counterparty Side
bme_bmeequities_marketandorder_bmegate_v1_6.sicav_fund_counterparty_side.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.sicav_fund_counterparty_side.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = bme_bmeequities_marketandorder_bmegate_v1_6.sicav_fund_counterparty_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.sicav_fund_counterparty_side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Side

bme_bmeequities_marketandorder_bmegate_v1_6.side = {}

-- Size: Side
bme_bmeequities_marketandorder_bmegate_v1_6.side.size = 1

-- Display: Side
bme_bmeequities_marketandorder_bmegate_v1_6.side.display = function(value)
  if value == "1" then
    return "Side: Buy (1)"
  end
  if value == "2" then
    return "Side: Sell (2)"
  end
  if value == "7" then
    return "Side: Undisclosed (7)"
  end
  if value == 0 or value == "?" then
    return "Side: No Value"
  end

  return "Side: Unknown("..value..")"
end

-- Dissect: Side
bme_bmeequities_marketandorder_bmegate_v1_6.side.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.side.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = bme_bmeequities_marketandorder_bmegate_v1_6.side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Software Name: Descriptive string of the software name used

bme_bmeequities_marketandorder_bmegate_v1_6.software_name = {}

-- Size: Software Name
bme_bmeequities_marketandorder_bmegate_v1_6.software_name.size = 25

-- Display: Software Name
bme_bmeequities_marketandorder_bmegate_v1_6.software_name.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Software Name: No Value"
  end

  return "Software Name: "..value
end

-- Dissect: Software Name
bme_bmeequities_marketandorder_bmegate_v1_6.software_name.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.software_name.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz()
  else
    value = range:string()
  end

  local display = bme_bmeequities_marketandorder_bmegate_v1_6.software_name.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.software_name, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sst Ipost: SSTI posttransparency threshold

bme_bmeequities_marketandorder_bmegate_v1_6.sst_ipost = {}

-- Size: Sst Ipost
bme_bmeequities_marketandorder_bmegate_v1_6.sst_ipost.size = 8

-- Parse: Sst Ipost
bme_bmeequities_marketandorder_bmegate_v1_6.sst_ipost.parse = TvbRange.le_int64

-- Display: Sst Ipost
bme_bmeequities_marketandorder_bmegate_v1_6.sst_ipost.display = function(value)
  return "Sst Ipost: "..value
end

-- Translate: Sst Ipost
bme_bmeequities_marketandorder_bmegate_v1_6.sst_ipost.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Sst Ipost
bme_bmeequities_marketandorder_bmegate_v1_6.sst_ipost.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.sst_ipost.size
  local range = buffer(offset, length)
  local raw = bme_bmeequities_marketandorder_bmegate_v1_6.sst_ipost.parse(range)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.sst_ipost.translate(raw)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.sst_ipost.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.sst_ipost, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sst Ipre: SSTI pretransparency threshold

bme_bmeequities_marketandorder_bmegate_v1_6.sst_ipre = {}

-- Size: Sst Ipre
bme_bmeequities_marketandorder_bmegate_v1_6.sst_ipre.size = 8

-- Parse: Sst Ipre
bme_bmeequities_marketandorder_bmegate_v1_6.sst_ipre.parse = TvbRange.le_int64

-- Display: Sst Ipre
bme_bmeequities_marketandorder_bmegate_v1_6.sst_ipre.display = function(value)
  return "Sst Ipre: "..value
end

-- Translate: Sst Ipre
bme_bmeequities_marketandorder_bmegate_v1_6.sst_ipre.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Sst Ipre
bme_bmeequities_marketandorder_bmegate_v1_6.sst_ipre.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.sst_ipre.size
  local range = buffer(offset, length)
  local raw = bme_bmeequities_marketandorder_bmegate_v1_6.sst_ipre.parse(range)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.sst_ipre.translate(raw)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.sst_ipre.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.sst_ipre, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Static Price

bme_bmeequities_marketandorder_bmegate_v1_6.static_price = {}

-- Size: Static Price
bme_bmeequities_marketandorder_bmegate_v1_6.static_price.size = 8

-- Parse: Static Price
bme_bmeequities_marketandorder_bmegate_v1_6.static_price.parse = TvbRange.le_int64

-- Display: Static Price
bme_bmeequities_marketandorder_bmegate_v1_6.static_price.display = function(value)
  return "Static Price: "..value
end

-- Translate: Static Price
bme_bmeequities_marketandorder_bmegate_v1_6.static_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Static Price
bme_bmeequities_marketandorder_bmegate_v1_6.static_price.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.static_price.size
  local range = buffer(offset, length)
  local raw = bme_bmeequities_marketandorder_bmegate_v1_6.static_price.parse(range)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.static_price.translate(raw)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.static_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.static_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Static Range Type

bme_bmeequities_marketandorder_bmegate_v1_6.static_range_type = {}

-- Size: Static Range Type
bme_bmeequities_marketandorder_bmegate_v1_6.static_range_type.size = 1

-- Parse: Static Range Type
bme_bmeequities_marketandorder_bmegate_v1_6.static_range_type.parse = TvbRange.string

-- Display: Static Range Type
bme_bmeequities_marketandorder_bmegate_v1_6.static_range_type.labels = {
  ["P"] = "Static Range Type: Percentage (P)",
  ["T"] = "Static Range Type: Price (T)",
}

bme_bmeequities_marketandorder_bmegate_v1_6.static_range_type.display = function(value)
  return bme_bmeequities_marketandorder_bmegate_v1_6.static_range_type.labels[value] or "Static Range Type: Unknown("..value..")"
end

-- Dissect: Static Range Type
bme_bmeequities_marketandorder_bmegate_v1_6.static_range_type.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.static_range_type.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.static_range_type.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.static_range_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.static_range_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Status: Request accepted or rejected

bme_bmeequities_marketandorder_bmegate_v1_6.status = {}

-- Size: Status
bme_bmeequities_marketandorder_bmegate_v1_6.status.size = 1

-- Parse: Status
bme_bmeequities_marketandorder_bmegate_v1_6.status.parse = TvbRange.uint

-- Display: Status
bme_bmeequities_marketandorder_bmegate_v1_6.status.display = function(value)
  if value == 0 then
    return "Status: False (0)"
  end
  if value == 1 then
    return "Status: True (1)"
  end
  if value == 255 then
    return "Status: No Value"
  end

  return "Status: Unknown("..value..")"
end

-- Dissect: Status
bme_bmeequities_marketandorder_bmegate_v1_6.status.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.status.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.status.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Strike Price: Exercise price. Only present for warrants

bme_bmeequities_marketandorder_bmegate_v1_6.strike_price = {}

-- Size: Strike Price
bme_bmeequities_marketandorder_bmegate_v1_6.strike_price.size = 8

-- Parse: Strike Price
bme_bmeequities_marketandorder_bmegate_v1_6.strike_price.parse = TvbRange.le_int64

-- Display: Strike Price
bme_bmeequities_marketandorder_bmegate_v1_6.strike_price.display = function(value)
  return "Strike Price: "..value
end

-- Translate: Strike Price
bme_bmeequities_marketandorder_bmegate_v1_6.strike_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Strike Price
bme_bmeequities_marketandorder_bmegate_v1_6.strike_price.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.strike_price.size
  local range = buffer(offset, length)
  local raw = bme_bmeequities_marketandorder_bmegate_v1_6.strike_price.parse(range)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.strike_price.translate(raw)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.strike_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.strike_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Strike Value: Trading Unit. Number of shares for each security

bme_bmeequities_marketandorder_bmegate_v1_6.strike_value = {}

-- Size: Strike Value
bme_bmeequities_marketandorder_bmegate_v1_6.strike_value.size = 8

-- Parse: Strike Value
bme_bmeequities_marketandorder_bmegate_v1_6.strike_value.parse = TvbRange.le_int64

-- Display: Strike Value
bme_bmeequities_marketandorder_bmegate_v1_6.strike_value.display = function(value)
  return "Strike Value: "..value
end

-- Translate: Strike Value
bme_bmeequities_marketandorder_bmegate_v1_6.strike_value.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Strike Value
bme_bmeequities_marketandorder_bmegate_v1_6.strike_value.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.strike_value.size
  local range = buffer(offset, length)
  local raw = bme_bmeequities_marketandorder_bmegate_v1_6.strike_value.parse(range)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.strike_value.translate(raw)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.strike_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.strike_value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sub Member: Submember code

bme_bmeequities_marketandorder_bmegate_v1_6.sub_member = {}

-- Size: Sub Member
bme_bmeequities_marketandorder_bmegate_v1_6.sub_member.size = 1

-- Parse: Sub Member
bme_bmeequities_marketandorder_bmegate_v1_6.sub_member.parse = TvbRange.string

-- Display: Sub Member
bme_bmeequities_marketandorder_bmegate_v1_6.sub_member.display = function(value)
  return "Sub Member: "..value
end

-- Dissect: Sub Member
bme_bmeequities_marketandorder_bmegate_v1_6.sub_member.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.sub_member.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.sub_member.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.sub_member.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.sub_member, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sub Member 2: Submember code

bme_bmeequities_marketandorder_bmegate_v1_6.sub_member_2 = {}

-- Size: Sub Member 2
bme_bmeequities_marketandorder_bmegate_v1_6.sub_member_2.size = 1

-- Parse: Sub Member 2
bme_bmeequities_marketandorder_bmegate_v1_6.sub_member_2.parse = TvbRange.string

-- Display: Sub Member 2
bme_bmeequities_marketandorder_bmegate_v1_6.sub_member_2.display = function(value)
  return "Sub Member 2: "..value
end

-- Dissect: Sub Member 2
bme_bmeequities_marketandorder_bmegate_v1_6.sub_member_2.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.sub_member_2.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.sub_member_2.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.sub_member_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.sub_member_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sub Product

bme_bmeequities_marketandorder_bmegate_v1_6.sub_product = {}

-- Size: Sub Product
bme_bmeequities_marketandorder_bmegate_v1_6.sub_product.size = 4

-- Display: Sub Product
bme_bmeequities_marketandorder_bmegate_v1_6.sub_product.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Sub Product: No Value"
  end

  return "Sub Product: "..value
end

-- Dissect: Sub Product
bme_bmeequities_marketandorder_bmegate_v1_6.sub_product.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.sub_product.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz()
  else
    value = range:string()
  end

  local display = bme_bmeequities_marketandorder_bmegate_v1_6.sub_product.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.sub_product, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Subscriptions: Bit mask: 0: Snapshot mode (only relevant in the Market and Order channel) 1:
-- Public orders (only relevant in the Market & Order channel) 2: Public trades (only relevant in
-- the Market & Order channel) 3: RFQ information (only relevant in the Market & Order channel) and
-- Indications of Interest (relevant in the Market & Order channel and in the Order channel) 4:
-- Security List (only relevant in the Order channel) 5: Trading Session Status and News (only
-- relevant in the Order channel) 6: Security Status / Family Status (only relevant in the Order
-- channel) 7: Statistics (only relevant in the Order channel)

bme_bmeequities_marketandorder_bmegate_v1_6.subscriptions = {}

-- Size: Subscriptions
bme_bmeequities_marketandorder_bmegate_v1_6.subscriptions.size = 1

-- Parse: Subscriptions
bme_bmeequities_marketandorder_bmegate_v1_6.subscriptions.parse = TvbRange.uint

-- Display: Subscriptions
bme_bmeequities_marketandorder_bmegate_v1_6.subscriptions.display = function(value)
  return "Subscriptions: "..value
end

-- Dissect: Subscriptions
bme_bmeequities_marketandorder_bmegate_v1_6.subscriptions.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.subscriptions.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.subscriptions.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.subscriptions.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.subscriptions, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol

bme_bmeequities_marketandorder_bmegate_v1_6.symbol = {}

-- Size: Symbol
bme_bmeequities_marketandorder_bmegate_v1_6.symbol.size = 22

-- Display: Symbol
bme_bmeequities_marketandorder_bmegate_v1_6.symbol.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Symbol: No Value"
  end

  return "Symbol: "..value
end

-- Dissect: Symbol
bme_bmeequities_marketandorder_bmegate_v1_6.symbol.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.symbol.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz()
  else
    value = range:string()
  end

  local display = bme_bmeequities_marketandorder_bmegate_v1_6.symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol Isin: Instrument ISIN

bme_bmeequities_marketandorder_bmegate_v1_6.symbol_isin = {}

-- Size: Symbol Isin
bme_bmeequities_marketandorder_bmegate_v1_6.symbol_isin.size = 12

-- Display: Symbol Isin
bme_bmeequities_marketandorder_bmegate_v1_6.symbol_isin.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Symbol Isin: No Value"
  end

  return "Symbol Isin: "..value
end

-- Dissect: Symbol Isin
bme_bmeequities_marketandorder_bmegate_v1_6.symbol_isin.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.symbol_isin.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz()
  else
    value = range:string()
  end

  local display = bme_bmeequities_marketandorder_bmegate_v1_6.symbol_isin.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.symbol_isin, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Test Production Ind: T: Test P: Production

bme_bmeequities_marketandorder_bmegate_v1_6.test_production_ind = {}

-- Size: Test Production Ind
bme_bmeequities_marketandorder_bmegate_v1_6.test_production_ind.size = 1

-- Parse: Test Production Ind
bme_bmeequities_marketandorder_bmegate_v1_6.test_production_ind.parse = TvbRange.string

-- Display: Test Production Ind
bme_bmeequities_marketandorder_bmegate_v1_6.test_production_ind.labels = {
  ["T"] = "Test Production Ind: Test (T)",
  ["P"] = "Test Production Ind: Production (P)",
}

bme_bmeequities_marketandorder_bmegate_v1_6.test_production_ind.display = function(value)
  return bme_bmeequities_marketandorder_bmegate_v1_6.test_production_ind.labels[value] or "Test Production Ind: Unknown("..value..")"
end

-- Dissect: Test Production Ind
bme_bmeequities_marketandorder_bmegate_v1_6.test_production_ind.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.test_production_ind.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.test_production_ind.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.test_production_ind.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.test_production_ind, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Text C 58: Explanation of rejection

bme_bmeequities_marketandorder_bmegate_v1_6.text_c_58 = {}

-- Size: Text C 58
bme_bmeequities_marketandorder_bmegate_v1_6.text_c_58.size = 58

-- Display: Text C 58
bme_bmeequities_marketandorder_bmegate_v1_6.text_c_58.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Text C 58: No Value"
  end

  return "Text C 58: "..value
end

-- Dissect: Text C 58
bme_bmeequities_marketandorder_bmegate_v1_6.text_c_58.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.text_c_58.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz()
  else
    value = range:string()
  end

  local display = bme_bmeequities_marketandorder_bmegate_v1_6.text_c_58.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.text_c_58, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Text C 65: Explanation of rejection. When BusinessRejectReason = 31, the first two characters of
-- this string will contain the specific sponsored access reject code as specified in "Sponsored
-- Access User Manual"

bme_bmeequities_marketandorder_bmegate_v1_6.text_c_65 = {}

-- Size: Text C 65
bme_bmeequities_marketandorder_bmegate_v1_6.text_c_65.size = 65

-- Display: Text C 65
bme_bmeequities_marketandorder_bmegate_v1_6.text_c_65.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Text C 65: No Value"
  end

  return "Text C 65: "..value
end

-- Dissect: Text C 65
bme_bmeequities_marketandorder_bmegate_v1_6.text_c_65.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.text_c_65.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz()
  else
    value = range:string()
  end

  local display = bme_bmeequities_marketandorder_bmegate_v1_6.text_c_65.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.text_c_65, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Time In Force: GTD orders are not supported

bme_bmeequities_marketandorder_bmegate_v1_6.time_in_force = {}

-- Size: Time In Force
bme_bmeequities_marketandorder_bmegate_v1_6.time_in_force.size = 1

-- Parse: Time In Force
bme_bmeequities_marketandorder_bmegate_v1_6.time_in_force.parse = TvbRange.string

-- Display: Time In Force
bme_bmeequities_marketandorder_bmegate_v1_6.time_in_force.labels = {
  ["0"] = "Time In Force: Day (0)",
  ["3"] = "Time In Force: Immediate Or Cancel IOC (3)",
  ["4"] = "Time In Force: Fill Or Kill FOK (4)",
  ["7"] = "Time In Force: At The Close ATC (7)",
}

bme_bmeequities_marketandorder_bmegate_v1_6.time_in_force.display = function(value)
  return bme_bmeequities_marketandorder_bmegate_v1_6.time_in_force.labels[value] or "Time In Force: Unknown("..value..")"
end

-- Dissect: Time In Force
bme_bmeequities_marketandorder_bmegate_v1_6.time_in_force.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.time_in_force.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.time_in_force.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.time_in_force.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.time_in_force, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trad Ses Status: Trading session status

bme_bmeequities_marketandorder_bmegate_v1_6.trad_ses_status = {}

-- Size: Trad Ses Status
bme_bmeequities_marketandorder_bmegate_v1_6.trad_ses_status.size = 1

-- Parse: Trad Ses Status
bme_bmeequities_marketandorder_bmegate_v1_6.trad_ses_status.parse = TvbRange.uint

-- Display: Trad Ses Status
bme_bmeequities_marketandorder_bmegate_v1_6.trad_ses_status.labels = {
  [1] = "Trad Ses Status: Halted (1)",
  [2] = "Trad Ses Status: Open (2)",
  [3] = "Trad Ses Status: Closed (3)",
  [4] = "Trad Ses Status: Pre Open Not Started (4)",
  [5] = "Trad Ses Status: Pre Close (5)",
  [6] = "Trad Ses Status: Request Rejected (6)",
}

bme_bmeequities_marketandorder_bmegate_v1_6.trad_ses_status.display = function(value)
  return bme_bmeequities_marketandorder_bmegate_v1_6.trad_ses_status.labels[value] or "Trad Ses Status: Unknown("..value..")"
end

-- Dissect: Trad Ses Status
bme_bmeequities_marketandorder_bmegate_v1_6.trad_ses_status.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.trad_ses_status.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.trad_ses_status.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.trad_ses_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.trad_ses_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Date: Trade date and time

bme_bmeequities_marketandorder_bmegate_v1_6.trade_date = {}

-- Size: Trade Date
bme_bmeequities_marketandorder_bmegate_v1_6.trade_date.size = 8

-- Parse: Trade Date
bme_bmeequities_marketandorder_bmegate_v1_6.trade_date.parse = TvbRange.le_int64

-- Dissect: Trade Date
bme_bmeequities_marketandorder_bmegate_v1_6.trade_date.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.trade_date.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.trade_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.trade_date
  if bme_bmeequities_marketandorder_bmegate_v1_6.timestamp_format == 3 then field = omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.trade_date_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Trade Price Condition: MMT 3.8

bme_bmeequities_marketandorder_bmegate_v1_6.trade_price_condition = {}

-- Size: Trade Price Condition
bme_bmeequities_marketandorder_bmegate_v1_6.trade_price_condition.size = 1

-- Parse: Trade Price Condition
bme_bmeequities_marketandorder_bmegate_v1_6.trade_price_condition.parse = TvbRange.string

-- Display: Trade Price Condition
bme_bmeequities_marketandorder_bmegate_v1_6.trade_price_condition.display = function(value)
  if value == " " then
    return "Trade Price Condition: Plain Vanilla Trade (<whitespace>)"
  end
  if value == "5" then
    return "Trade Price Condition: Non Price Forming Trade Formerly Defined As A Technical Trade Npft (5)"
  end
  if value == "6" then
    return "Trade Price Condition: Trade Not Contributing To Price Discovery TNCP (6)"
  end

  return "Trade Price Condition: Unknown("..value..")"
end

-- Dissect: Trade Price Condition
bme_bmeequities_marketandorder_bmegate_v1_6.trade_price_condition.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.trade_price_condition.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.trade_price_condition.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.trade_price_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.trade_price_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Session Date

bme_bmeequities_marketandorder_bmegate_v1_6.trade_session_date = {}

-- Size: Trade Session Date
bme_bmeequities_marketandorder_bmegate_v1_6.trade_session_date.size = 4

-- Parse: Trade Session Date
bme_bmeequities_marketandorder_bmegate_v1_6.trade_session_date.parse = TvbRange.le_int

-- Display: Trade Session Date
bme_bmeequities_marketandorder_bmegate_v1_6.trade_session_date.display = function(value)
  return string.format("Trade Session Date: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: Trade Session Date
bme_bmeequities_marketandorder_bmegate_v1_6.trade_session_date.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.trade_session_date.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.trade_session_date.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.trade_session_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.trade_session_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Type

bme_bmeequities_marketandorder_bmegate_v1_6.trade_type = {}

-- Size: Trade Type
bme_bmeequities_marketandorder_bmegate_v1_6.trade_type.size = 1

-- Parse: Trade Type
bme_bmeequities_marketandorder_bmegate_v1_6.trade_type.parse = TvbRange.string

-- Display: Trade Type
bme_bmeequities_marketandorder_bmegate_v1_6.trade_type.labels = {
  ["M"] = "Trade Type: Market (M)",
  ["X"] = "Trade Type: Cancellation (X)",
  ["T"] = "Trade Type: Trade Amendment (T)",
  ["H"] = "Trade Type: Block Trade (H)",
  ["1"] = "Trade Type: Communicated Application (1)",
  ["2"] = "Trade Type: Authorised Application Trades (2)",
  ["3"] = "Trade Type: Authorised Application Corporate Interest (3)",
  ["4"] = "Trade Type: Authorised Application Execution Of Contracts (4)",
  ["5"] = "Trade Type: Authorised Application Other Causes (5)",
  ["6"] = "Trade Type: Validation Communicated (6)",
  ["7"] = "Trade Type: Authorised Validation Trades (7)",
  ["8"] = "Trade Type: Authorised Validation Corporate Interest (8)",
  ["9"] = "Trade Type: Authorised Validation Execution Of Contracts (9)",
  ["0"] = "Trade Type: Authorised Validation Other Causes (0)",
  ["A"] = "Trade Type: Transaction Between Members Communicated (A)",
  ["B"] = "Trade Type: Transaction Between Members Trades (B)",
  ["C"] = "Trade Type: Transaction Between Members Corporate Interest (C)",
  ["F"] = "Trade Type: Transaction Between Members Execution Of Contracts (F)",
  ["G"] = "Trade Type: Transaction Between Members Other Causes (G)",
  ["I"] = "Trade Type: Application To Cater For A Linked Position (I)",
  ["J"] = "Trade Type: Transaction To Cater For A Linked Position (J)",
  ["E"] = "Trade Type: Transaction Of Exercise Of Options (E)",
  ["N"] = "Trade Type: Public Share Bid Offer Type Transaction (N)",
  ["O"] = "Trade Type: Public Share Ask Offer Type Transaction (O)",
  ["P"] = "Trade Type: Public Share Subscription Offer Type Transaction (P)",
  ["L"] = "Trade Type: Special Trades Delta Type (L)",
  ["a"] = "Trade Type: Net Asset Value Special Trade D Plus 1 (a)",
  ["b"] = "Trade Type: Net Asset Value Special Trade D Plus 2 (b)",
  ["c"] = "Trade Type: Net Asset Value Special Trade D Plus 3 (c)",
  ["D"] = "Trade Type: Application Without CCP (D)",
  ["K"] = "Trade Type: Transaction Without CCP (K)",
  ["d"] = "Trade Type: Investment Fund D Plus 1 (d)",
  ["e"] = "Trade Type: Investment Fund D Plus 2 (e)",
  ["f"] = "Trade Type: Investment Fund D Plus 3 (f)",
  ["W"] = "Trade Type: VWAP (W)",
}

bme_bmeequities_marketandorder_bmegate_v1_6.trade_type.display = function(value)
  return bme_bmeequities_marketandorder_bmegate_v1_6.trade_type.labels[value] or "Trade Type: Unknown("..value..")"
end

-- Dissect: Trade Type
bme_bmeequities_marketandorder_bmegate_v1_6.trade_type.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.trade_type.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.trade_type.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.trade_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.trade_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trader

bme_bmeequities_marketandorder_bmegate_v1_6.trader = {}

-- Size: Trader
bme_bmeequities_marketandorder_bmegate_v1_6.trader.size = 3

-- Display: Trader
bme_bmeequities_marketandorder_bmegate_v1_6.trader.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Trader: No Value"
  end

  return "Trader: "..value
end

-- Dissect: Trader
bme_bmeequities_marketandorder_bmegate_v1_6.trader.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.trader.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz()
  else
    value = range:string()
  end

  local display = bme_bmeequities_marketandorder_bmegate_v1_6.trader.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.trader, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trader 2: Trader

bme_bmeequities_marketandorder_bmegate_v1_6.trader_2 = {}

-- Size: Trader 2
bme_bmeequities_marketandorder_bmegate_v1_6.trader_2.size = 3

-- Display: Trader 2
bme_bmeequities_marketandorder_bmegate_v1_6.trader_2.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Trader 2: No Value"
  end

  return "Trader 2: "..value
end

-- Dissect: Trader 2
bme_bmeequities_marketandorder_bmegate_v1_6.trader_2.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.trader_2.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz()
  else
    value = range:string()
  end

  local display = bme_bmeequities_marketandorder_bmegate_v1_6.trader_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.trader_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Obligation: Trading obligation. Indicates whether the security has to be traded in a
-- regulated exchange

bme_bmeequities_marketandorder_bmegate_v1_6.trading_obligation = {}

-- Size: Trading Obligation
bme_bmeequities_marketandorder_bmegate_v1_6.trading_obligation.size = 1

-- Parse: Trading Obligation
bme_bmeequities_marketandorder_bmegate_v1_6.trading_obligation.parse = TvbRange.uint

-- Display: Trading Obligation
bme_bmeequities_marketandorder_bmegate_v1_6.trading_obligation.display = function(value)
  if value == 0 then
    return "Trading Obligation: False (0)"
  end
  if value == 1 then
    return "Trading Obligation: True (1)"
  end
  if value == 255 then
    return "Trading Obligation: No Value"
  end

  return "Trading Obligation: Unknown("..value..")"
end

-- Dissect: Trading Obligation
bme_bmeequities_marketandorder_bmegate_v1_6.trading_obligation.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.trading_obligation.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.trading_obligation.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.trading_obligation.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.trading_obligation, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Scope

bme_bmeequities_marketandorder_bmegate_v1_6.trading_scope = {}

-- Size: Trading Scope
bme_bmeequities_marketandorder_bmegate_v1_6.trading_scope.size = 1

-- Parse: Trading Scope
bme_bmeequities_marketandorder_bmegate_v1_6.trading_scope.parse = TvbRange.uint

-- Display: Trading Scope
bme_bmeequities_marketandorder_bmegate_v1_6.trading_scope.display = function(value)
  if value == 1 then
    return "Trading Scope: Valencia (1)"
  end
  if value == 2 then
    return "Trading Scope: Bilbao (2)"
  end
  if value == 3 then
    return "Trading Scope: Valencia And Bilbao (3)"
  end
  if value == 4 then
    return "Trading Scope: Barcelona (4)"
  end
  if value == 5 then
    return "Trading Scope: Valencia And Barcelona (5)"
  end
  if value == 6 then
    return "Trading Scope: Bilbao And Barcelona (6)"
  end
  if value == 7 then
    return "Trading Scope: Valencia Bilbao And Barcelona (7)"
  end
  if value == 8 then
    return "Trading Scope: Madrid (8)"
  end
  if value == 9 then
    return "Trading Scope: Valencia And Madrid (9)"
  end
  if value == 0xA then
    return "Trading Scope: Bilbao And Madrid (0xA)"
  end
  if value == 0xB then
    return "Trading Scope: Valencia Bilbao And Madrid (0xB)"
  end
  if value == 0xC then
    return "Trading Scope: Barcelona And Madrid (0xC)"
  end
  if value == 0xD then
    return "Trading Scope: Valencia Barcelona And Madrid (0xD)"
  end
  if value == 0xE then
    return "Trading Scope: Bilbao Barcelona And Madrid (0xE)"
  end
  if value == 0xF then
    return "Trading Scope: Valencia Bilbao Barcelona And Madrid (0xF)"
  end

  return "Trading Scope: Unknown("..value..")"
end

-- Dissect: Trading Scope
bme_bmeequities_marketandorder_bmegate_v1_6.trading_scope.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.trading_scope.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.trading_scope.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.trading_scope.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.trading_scope, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Session Id: Trading mode

bme_bmeequities_marketandorder_bmegate_v1_6.trading_session_id = {}

-- Size: Trading Session Id
bme_bmeequities_marketandorder_bmegate_v1_6.trading_session_id.size = 1

-- Parse: Trading Session Id
bme_bmeequities_marketandorder_bmegate_v1_6.trading_session_id.parse = TvbRange.uint

-- Display: Trading Session Id
bme_bmeequities_marketandorder_bmegate_v1_6.trading_session_id.labels = {
  [100] = "Trading Session Id: Continuous Trading (100)",
  [101] = "Trading Session Id: Fixing (101)",
  [102] = "Trading Session Id: Block Trades (102)",
  [103] = "Trading Session Id: Special Operations (103)",
  [104] = "Trading Session Id: Positions At Net Asset Value (104)",
  [113] = "Trading Session Id: Fixing Funds (113)",
  [119] = "Trading Session Id: Single Fixing (119)",
}

bme_bmeequities_marketandorder_bmegate_v1_6.trading_session_id.display = function(value)
  return bme_bmeequities_marketandorder_bmegate_v1_6.trading_session_id.labels[value] or "Trading Session Id: Unknown("..value..")"
end

-- Dissect: Trading Session Id
bme_bmeequities_marketandorder_bmegate_v1_6.trading_session_id.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.trading_session_id.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.trading_session_id.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.trading_session_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.trading_session_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Session Sub Id: Session phase

bme_bmeequities_marketandorder_bmegate_v1_6.trading_session_sub_id = {}

-- Size: Trading Session Sub Id
bme_bmeequities_marketandorder_bmegate_v1_6.trading_session_sub_id.size = 1

-- Parse: Trading Session Sub Id
bme_bmeequities_marketandorder_bmegate_v1_6.trading_session_sub_id.parse = TvbRange.uint

-- Display: Trading Session Sub Id
bme_bmeequities_marketandorder_bmegate_v1_6.trading_session_sub_id.labels = {
  [1] = "Trading Session Sub Id: Pre Trading Not Started (1)",
  [2] = "Trading Session Sub Id: Scheduled Opening Auction (2)",
  [3] = "Trading Session Sub Id: Continuous Trading (3)",
  [4] = "Trading Session Sub Id: Scheduled Closing Auction (4)",
  [5] = "Trading Session Sub Id: Post Trading (5)",
  [6] = "Trading Session Sub Id: Scheduled Intraday Auction (6)",
  [9] = "Trading Session Sub Id: Unscheduled Intraday Auction (9)",
  [100] = "Trading Session Sub Id: Trading Period At Closing Price Tal (100)",
  [101] = "Trading Session Sub Id: End Of Closing Auction Beginning Of TAL (101)",
  [201] = "Trading Session Sub Id: Publication Of Previous Day Special Operations (201)",
  [202] = "Trading Session Sub Id: Not Started (202)",
  [203] = "Trading Session Sub Id: Open (203)",
  [204] = "Trading Session Sub Id: Closed (204)",
}

bme_bmeequities_marketandorder_bmegate_v1_6.trading_session_sub_id.display = function(value)
  return bme_bmeequities_marketandorder_bmegate_v1_6.trading_session_sub_id.labels[value] or "Trading Session Sub Id: Unknown("..value..")"
end

-- Dissect: Trading Session Sub Id
bme_bmeequities_marketandorder_bmegate_v1_6.trading_session_sub_id.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.trading_session_sub_id.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.trading_session_sub_id.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.trading_session_sub_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.trading_session_sub_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Unit: Trading unit ID in the central systems

bme_bmeequities_marketandorder_bmegate_v1_6.trading_unit = {}

-- Size: Trading Unit
bme_bmeequities_marketandorder_bmegate_v1_6.trading_unit.size = 1

-- Parse: Trading Unit
bme_bmeequities_marketandorder_bmegate_v1_6.trading_unit.parse = TvbRange.uint

-- Display: Trading Unit
bme_bmeequities_marketandorder_bmegate_v1_6.trading_unit.display = function(value)
  return "Trading Unit: "..value
end

-- Dissect: Trading Unit
bme_bmeequities_marketandorder_bmegate_v1_6.trading_unit.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.trading_unit.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.trading_unit.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.trading_unit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.trading_unit, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Transaction Category

bme_bmeequities_marketandorder_bmegate_v1_6.transaction_category = {}

-- Size: Transaction Category
bme_bmeequities_marketandorder_bmegate_v1_6.transaction_category.size = 1

-- Parse: Transaction Category
bme_bmeequities_marketandorder_bmegate_v1_6.transaction_category.parse = TvbRange.string

-- Display: Transaction Category
bme_bmeequities_marketandorder_bmegate_v1_6.transaction_category.display = function(value)
  if value == " " then
    return "Transaction Category: Normal Category (<whitespace>)"
  end
  if value == "D" then
    return "Transaction Category: Dark Trade (D)"
  end

  return "Transaction Category: Unknown("..value..")"
end

-- Dissect: Transaction Category
bme_bmeequities_marketandorder_bmegate_v1_6.transaction_category.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.transaction_category.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.transaction_category.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.transaction_category.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.transaction_category, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Transaction Date And Time: Transaction Date and Time in nanoseconds since 1-jan-1970 UTC

bme_bmeequities_marketandorder_bmegate_v1_6.transaction_date_and_time = {}

-- Size: Transaction Date And Time
bme_bmeequities_marketandorder_bmegate_v1_6.transaction_date_and_time.size = 8

-- Parse: Transaction Date And Time
bme_bmeequities_marketandorder_bmegate_v1_6.transaction_date_and_time.parse = TvbRange.le_int64

-- Dissect: Transaction Date And Time
bme_bmeequities_marketandorder_bmegate_v1_6.transaction_date_and_time.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.transaction_date_and_time.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.transaction_date_and_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.transaction_date_and_time
  if bme_bmeequities_marketandorder_bmegate_v1_6.timestamp_format == 3 then field = omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.transaction_date_and_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Trd Match Id: System Trade Number

bme_bmeequities_marketandorder_bmegate_v1_6.trd_match_id = {}

-- Size: Trd Match Id
bme_bmeequities_marketandorder_bmegate_v1_6.trd_match_id.size = 4

-- Parse: Trd Match Id
bme_bmeequities_marketandorder_bmegate_v1_6.trd_match_id.parse = TvbRange.le_uint

-- Display: Trd Match Id
bme_bmeequities_marketandorder_bmegate_v1_6.trd_match_id.display = function(value)
  return "Trd Match Id: "..value
end

-- Dissect: Trd Match Id
bme_bmeequities_marketandorder_bmegate_v1_6.trd_match_id.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.trd_match_id.size
  local range = buffer(offset, length)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.trd_match_id.parse(range)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.trd_match_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.trd_match_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trigger Barrier: Trigger Lower Barrier

bme_bmeequities_marketandorder_bmegate_v1_6.trigger_barrier = {}

-- Size: Trigger Barrier
bme_bmeequities_marketandorder_bmegate_v1_6.trigger_barrier.size = 8

-- Parse: Trigger Barrier
bme_bmeequities_marketandorder_bmegate_v1_6.trigger_barrier.parse = TvbRange.le_int64

-- Display: Trigger Barrier
bme_bmeequities_marketandorder_bmegate_v1_6.trigger_barrier.display = function(value)
  return "Trigger Barrier: "..value
end

-- Translate: Trigger Barrier
bme_bmeequities_marketandorder_bmegate_v1_6.trigger_barrier.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Trigger Barrier
bme_bmeequities_marketandorder_bmegate_v1_6.trigger_barrier.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.trigger_barrier.size
  local range = buffer(offset, length)
  local raw = bme_bmeequities_marketandorder_bmegate_v1_6.trigger_barrier.parse(range)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.trigger_barrier.translate(raw)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.trigger_barrier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.trigger_barrier, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trigger Upper Barrier

bme_bmeequities_marketandorder_bmegate_v1_6.trigger_upper_barrier = {}

-- Size: Trigger Upper Barrier
bme_bmeequities_marketandorder_bmegate_v1_6.trigger_upper_barrier.size = 8

-- Parse: Trigger Upper Barrier
bme_bmeequities_marketandorder_bmegate_v1_6.trigger_upper_barrier.parse = TvbRange.le_int64

-- Display: Trigger Upper Barrier
bme_bmeequities_marketandorder_bmegate_v1_6.trigger_upper_barrier.display = function(value)
  return "Trigger Upper Barrier: "..value
end

-- Translate: Trigger Upper Barrier
bme_bmeequities_marketandorder_bmegate_v1_6.trigger_upper_barrier.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Trigger Upper Barrier
bme_bmeequities_marketandorder_bmegate_v1_6.trigger_upper_barrier.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.trigger_upper_barrier.size
  local range = buffer(offset, length)
  local raw = bme_bmeequities_marketandorder_bmegate_v1_6.trigger_upper_barrier.parse(range)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.trigger_upper_barrier.translate(raw)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.trigger_upper_barrier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.trigger_upper_barrier, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying Currency: Underlying Strike Currency

bme_bmeequities_marketandorder_bmegate_v1_6.underlying_currency = {}

-- Size: Underlying Currency
bme_bmeequities_marketandorder_bmegate_v1_6.underlying_currency.size = 3

-- Display: Underlying Currency
bme_bmeequities_marketandorder_bmegate_v1_6.underlying_currency.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Underlying Currency: No Value"
  end

  return "Underlying Currency: "..value
end

-- Dissect: Underlying Currency
bme_bmeequities_marketandorder_bmegate_v1_6.underlying_currency.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.underlying_currency.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz()
  else
    value = range:string()
  end

  local display = bme_bmeequities_marketandorder_bmegate_v1_6.underlying_currency.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.underlying_currency, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying Isin: Underlying ISIN Code

bme_bmeequities_marketandorder_bmegate_v1_6.underlying_isin = {}

-- Size: Underlying Isin
bme_bmeequities_marketandorder_bmegate_v1_6.underlying_isin.size = 12

-- Display: Underlying Isin
bme_bmeequities_marketandorder_bmegate_v1_6.underlying_isin.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Underlying Isin: No Value"
  end

  return "Underlying Isin: "..value
end

-- Dissect: Underlying Isin
bme_bmeequities_marketandorder_bmegate_v1_6.underlying_isin.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.underlying_isin.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz()
  else
    value = range:string()
  end

  local display = bme_bmeequities_marketandorder_bmegate_v1_6.underlying_isin.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.underlying_isin, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying Symbol

bme_bmeequities_marketandorder_bmegate_v1_6.underlying_symbol = {}

-- Size: Underlying Symbol
bme_bmeequities_marketandorder_bmegate_v1_6.underlying_symbol.size = 22

-- Display: Underlying Symbol
bme_bmeequities_marketandorder_bmegate_v1_6.underlying_symbol.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Underlying Symbol: No Value"
  end

  return "Underlying Symbol: "..value
end

-- Dissect: Underlying Symbol
bme_bmeequities_marketandorder_bmegate_v1_6.underlying_symbol.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.underlying_symbol.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz()
  else
    value = range:string()
  end

  local display = bme_bmeequities_marketandorder_bmegate_v1_6.underlying_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.underlying_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Username: Identifier of the user as assigned by BME

bme_bmeequities_marketandorder_bmegate_v1_6.username = {}

-- Size: Username
bme_bmeequities_marketandorder_bmegate_v1_6.username.size = 7

-- Display: Username
bme_bmeequities_marketandorder_bmegate_v1_6.username.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Username: No Value"
  end

  return "Username: "..value
end

-- Dissect: Username
bme_bmeequities_marketandorder_bmegate_v1_6.username.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.username.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz()
  else
    value = range:string()
  end

  local display = bme_bmeequities_marketandorder_bmegate_v1_6.username.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.username, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Volume Float: Volume with decimal places

bme_bmeequities_marketandorder_bmegate_v1_6.volume_float = {}

-- Size: Volume Float
bme_bmeequities_marketandorder_bmegate_v1_6.volume_float.size = 8

-- Parse: Volume Float
bme_bmeequities_marketandorder_bmegate_v1_6.volume_float.parse = TvbRange.le_uint64

-- Display: Volume Float
bme_bmeequities_marketandorder_bmegate_v1_6.volume_float.display = function(value)
  return "Volume Float: "..value
end

-- Translate: Volume Float
bme_bmeequities_marketandorder_bmegate_v1_6.volume_float.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Volume Float
bme_bmeequities_marketandorder_bmegate_v1_6.volume_float.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmeequities_marketandorder_bmegate_v1_6.volume_float.size
  local range = buffer(offset, length)
  local raw = bme_bmeequities_marketandorder_bmegate_v1_6.volume_float.parse(range)
  local value = bme_bmeequities_marketandorder_bmegate_v1_6.volume_float.translate(raw)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.volume_float.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.volume_float, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Bme BmeEquities MarketAndOrder BmeGate 1.6
-----------------------------------------------------------------------

-- ***********************************************************************
-- Execution Private Information 1 Leg Sell Market Order Message: Sent by the server to inform about
-- a trade where the user is involved as Seller. In the order where the member is not involved, only
-- the market information is sent, so that the application can update the books

bme_bmeequities_marketandorder_bmegate_v1_6.execution_private_information_1_leg_sell_market_order_message = {}

-- Size: Execution Private Information 1 Leg Sell Market Order Message
bme_bmeequities_marketandorder_bmegate_v1_6.execution_private_information_1_leg_sell_market_order_message.size =
  bme_bmeequities_marketandorder_bmegate_v1_6.sequence_number.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.security_code.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.transaction_date_and_time.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.market_segment_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.trading_session_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.trd_match_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.trade_type.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.last_px.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.last_qty.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.gross_trade_amt.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.designation.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.market_mechanism.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.algo_flag.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.buyer_bolsa_code.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.settl_date.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.transaction_category.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.secondary_order_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.entry_date.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.priority.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.price.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.display_qty.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.retail_flag.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.secondary_order_id_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.entry_date_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.priority_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.price_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.display_qty_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.order_id_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.secondary_exec_id_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.order_qty_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.ord_status_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.ccp_code_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.aggressor_indicator_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.request_id_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.client_data_id_2.size

-- Display: Execution Private Information 1 Leg Sell Market Order Message
bme_bmeequities_marketandorder_bmegate_v1_6.execution_private_information_1_leg_sell_market_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Execution Private Information 1 Leg Sell Market Order Message
bme_bmeequities_marketandorder_bmegate_v1_6.execution_private_information_1_leg_sell_market_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number: U
  index, sequence_number = bme_bmeequities_marketandorder_bmegate_v1_6.sequence_number.dissect(buffer, index, packet, parent)

  -- Security Code: U
  index, security_code = bme_bmeequities_marketandorder_bmegate_v1_6.security_code.dissect(buffer, index, packet, parent)

  -- Transaction Date And Time: T
  index, transaction_date_and_time = bme_bmeequities_marketandorder_bmegate_v1_6.transaction_date_and_time.dissect(buffer, index, packet, parent)

  -- Market Segment Id: C
  index, market_segment_id = bme_bmeequities_marketandorder_bmegate_v1_6.market_segment_id.dissect(buffer, index, packet, parent)

  -- Trading Session Id: U
  index, trading_session_id = bme_bmeequities_marketandorder_bmegate_v1_6.trading_session_id.dissect(buffer, index, packet, parent)

  -- Trd Match Id: U
  index, trd_match_id = bme_bmeequities_marketandorder_bmegate_v1_6.trd_match_id.dissect(buffer, index, packet, parent)

  -- Trade Type: C
  index, trade_type = bme_bmeequities_marketandorder_bmegate_v1_6.trade_type.dissect(buffer, index, packet, parent)

  -- Last Px: P
  index, last_px = bme_bmeequities_marketandorder_bmegate_v1_6.last_px.dissect(buffer, index, packet, parent)

  -- Last Qty: Q
  index, last_qty = bme_bmeequities_marketandorder_bmegate_v1_6.last_qty.dissect(buffer, index, packet, parent)

  -- Gross Trade Amt: A
  index, gross_trade_amt = bme_bmeequities_marketandorder_bmegate_v1_6.gross_trade_amt.dissect(buffer, index, packet, parent)

  -- Designation: C
  index, designation = bme_bmeequities_marketandorder_bmegate_v1_6.designation.dissect(buffer, index, packet, parent)

  -- Market Mechanism: C
  index, market_mechanism = bme_bmeequities_marketandorder_bmegate_v1_6.market_mechanism.dissect(buffer, index, packet, parent)

  -- Algo Flag: F
  index, algo_flag = bme_bmeequities_marketandorder_bmegate_v1_6.algo_flag.dissect(buffer, index, packet, parent)

  -- Buyer Bolsa Code: C
  index, buyer_bolsa_code = bme_bmeequities_marketandorder_bmegate_v1_6.buyer_bolsa_code.dissect(buffer, index, packet, parent)

  -- Settl Date: D
  index, settl_date = bme_bmeequities_marketandorder_bmegate_v1_6.settl_date.dissect(buffer, index, packet, parent)

  -- Transaction Category: C
  index, transaction_category = bme_bmeequities_marketandorder_bmegate_v1_6.transaction_category.dissect(buffer, index, packet, parent)

  -- Secondary Order Id: U
  index, secondary_order_id = bme_bmeequities_marketandorder_bmegate_v1_6.secondary_order_id.dissect(buffer, index, packet, parent)

  -- Entry Date: D
  index, entry_date = bme_bmeequities_marketandorder_bmegate_v1_6.entry_date.dissect(buffer, index, packet, parent)

  -- Priority: U
  index, priority = bme_bmeequities_marketandorder_bmegate_v1_6.priority.dissect(buffer, index, packet, parent)

  -- Price: P
  index, price = bme_bmeequities_marketandorder_bmegate_v1_6.price.dissect(buffer, index, packet, parent)

  -- Display Qty: Q
  index, display_qty = bme_bmeequities_marketandorder_bmegate_v1_6.display_qty.dissect(buffer, index, packet, parent)

  -- Retail Flag: F
  index, retail_flag = bme_bmeequities_marketandorder_bmegate_v1_6.retail_flag.dissect(buffer, index, packet, parent)

  -- Secondary Order Id 2: U
  index, secondary_order_id_2 = bme_bmeequities_marketandorder_bmegate_v1_6.secondary_order_id_2.dissect(buffer, index, packet, parent)

  -- Entry Date 2: D
  index, entry_date_2 = bme_bmeequities_marketandorder_bmegate_v1_6.entry_date_2.dissect(buffer, index, packet, parent)

  -- Priority 2: U
  index, priority_2 = bme_bmeequities_marketandorder_bmegate_v1_6.priority_2.dissect(buffer, index, packet, parent)

  -- Price 2: P
  index, price_2 = bme_bmeequities_marketandorder_bmegate_v1_6.price_2.dissect(buffer, index, packet, parent)

  -- Display Qty 2: Q
  index, display_qty_2 = bme_bmeequities_marketandorder_bmegate_v1_6.display_qty_2.dissect(buffer, index, packet, parent)

  -- Order Id 2: U
  index, order_id_2 = bme_bmeequities_marketandorder_bmegate_v1_6.order_id_2.dissect(buffer, index, packet, parent)

  -- Secondary Exec Id 2: U
  index, secondary_exec_id_2 = bme_bmeequities_marketandorder_bmegate_v1_6.secondary_exec_id_2.dissect(buffer, index, packet, parent)

  -- Order Qty 2: Q
  index, order_qty_2 = bme_bmeequities_marketandorder_bmegate_v1_6.order_qty_2.dissect(buffer, index, packet, parent)

  -- Ord Status 2: C
  index, ord_status_2 = bme_bmeequities_marketandorder_bmegate_v1_6.ord_status_2.dissect(buffer, index, packet, parent)

  -- Ccp Code 2: C
  index, ccp_code_2 = bme_bmeequities_marketandorder_bmegate_v1_6.ccp_code_2.dissect(buffer, index, packet, parent)

  -- Aggressor Indicator 2: C
  index, aggressor_indicator_2 = bme_bmeequities_marketandorder_bmegate_v1_6.aggressor_indicator_2.dissect(buffer, index, packet, parent)

  -- Request Id 2: U
  index, request_id_2 = bme_bmeequities_marketandorder_bmegate_v1_6.request_id_2.dissect(buffer, index, packet, parent)

  -- Client Data Id 2: U
  index, client_data_id_2 = bme_bmeequities_marketandorder_bmegate_v1_6.client_data_id_2.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Execution Private Information 1 Leg Sell Market Order Message
bme_bmeequities_marketandorder_bmegate_v1_6.execution_private_information_1_leg_sell_market_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.execution_private_information_1_leg_sell_market_order_message, buffer(offset, 0))
    local index = bme_bmeequities_marketandorder_bmegate_v1_6.execution_private_information_1_leg_sell_market_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bme_bmeequities_marketandorder_bmegate_v1_6.execution_private_information_1_leg_sell_market_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bme_bmeequities_marketandorder_bmegate_v1_6.execution_private_information_1_leg_sell_market_order_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Execution Private Information 1 Leg Buy Market Order Message: Sent by the server to inform about
-- a trade where the user is involved as Buyer. In the order where the member is not involved, only
-- the market information is sent, so that the application can update the books

bme_bmeequities_marketandorder_bmegate_v1_6.execution_private_information_1_leg_buy_market_order_message = {}

-- Size: Execution Private Information 1 Leg Buy Market Order Message
bme_bmeequities_marketandorder_bmegate_v1_6.execution_private_information_1_leg_buy_market_order_message.size =
  bme_bmeequities_marketandorder_bmegate_v1_6.sequence_number.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.security_code.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.transaction_date_and_time.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.market_segment_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.trading_session_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.trd_match_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.trade_type.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.last_px.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.last_qty.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.gross_trade_amt.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.designation.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.market_mechanism.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.algo_flag.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.buyer_bolsa_code.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.settl_date.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.transaction_category.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.secondary_order_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.entry_date.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.priority.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.price.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.display_qty.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.order_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.secondary_exec_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.order_qty.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.ord_status.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.ccp_code.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.aggressor_indicator.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.request_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.client_data_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.secondary_order_id_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.entry_date_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.priority_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.price_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.display_qty_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.retail_flag_2.size

-- Display: Execution Private Information 1 Leg Buy Market Order Message
bme_bmeequities_marketandorder_bmegate_v1_6.execution_private_information_1_leg_buy_market_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Execution Private Information 1 Leg Buy Market Order Message
bme_bmeequities_marketandorder_bmegate_v1_6.execution_private_information_1_leg_buy_market_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number: U
  index, sequence_number = bme_bmeequities_marketandorder_bmegate_v1_6.sequence_number.dissect(buffer, index, packet, parent)

  -- Security Code: U
  index, security_code = bme_bmeequities_marketandorder_bmegate_v1_6.security_code.dissect(buffer, index, packet, parent)

  -- Transaction Date And Time: T
  index, transaction_date_and_time = bme_bmeequities_marketandorder_bmegate_v1_6.transaction_date_and_time.dissect(buffer, index, packet, parent)

  -- Market Segment Id: C
  index, market_segment_id = bme_bmeequities_marketandorder_bmegate_v1_6.market_segment_id.dissect(buffer, index, packet, parent)

  -- Trading Session Id: U
  index, trading_session_id = bme_bmeequities_marketandorder_bmegate_v1_6.trading_session_id.dissect(buffer, index, packet, parent)

  -- Trd Match Id: U
  index, trd_match_id = bme_bmeequities_marketandorder_bmegate_v1_6.trd_match_id.dissect(buffer, index, packet, parent)

  -- Trade Type: C
  index, trade_type = bme_bmeequities_marketandorder_bmegate_v1_6.trade_type.dissect(buffer, index, packet, parent)

  -- Last Px: P
  index, last_px = bme_bmeequities_marketandorder_bmegate_v1_6.last_px.dissect(buffer, index, packet, parent)

  -- Last Qty: Q
  index, last_qty = bme_bmeequities_marketandorder_bmegate_v1_6.last_qty.dissect(buffer, index, packet, parent)

  -- Gross Trade Amt: A
  index, gross_trade_amt = bme_bmeequities_marketandorder_bmegate_v1_6.gross_trade_amt.dissect(buffer, index, packet, parent)

  -- Designation: C
  index, designation = bme_bmeequities_marketandorder_bmegate_v1_6.designation.dissect(buffer, index, packet, parent)

  -- Market Mechanism: C
  index, market_mechanism = bme_bmeequities_marketandorder_bmegate_v1_6.market_mechanism.dissect(buffer, index, packet, parent)

  -- Algo Flag: F
  index, algo_flag = bme_bmeequities_marketandorder_bmegate_v1_6.algo_flag.dissect(buffer, index, packet, parent)

  -- Buyer Bolsa Code: C
  index, buyer_bolsa_code = bme_bmeequities_marketandorder_bmegate_v1_6.buyer_bolsa_code.dissect(buffer, index, packet, parent)

  -- Settl Date: D
  index, settl_date = bme_bmeequities_marketandorder_bmegate_v1_6.settl_date.dissect(buffer, index, packet, parent)

  -- Transaction Category: C
  index, transaction_category = bme_bmeequities_marketandorder_bmegate_v1_6.transaction_category.dissect(buffer, index, packet, parent)

  -- Secondary Order Id: U
  index, secondary_order_id = bme_bmeequities_marketandorder_bmegate_v1_6.secondary_order_id.dissect(buffer, index, packet, parent)

  -- Entry Date: D
  index, entry_date = bme_bmeequities_marketandorder_bmegate_v1_6.entry_date.dissect(buffer, index, packet, parent)

  -- Priority: U
  index, priority = bme_bmeequities_marketandorder_bmegate_v1_6.priority.dissect(buffer, index, packet, parent)

  -- Price: P
  index, price = bme_bmeequities_marketandorder_bmegate_v1_6.price.dissect(buffer, index, packet, parent)

  -- Display Qty: Q
  index, display_qty = bme_bmeequities_marketandorder_bmegate_v1_6.display_qty.dissect(buffer, index, packet, parent)

  -- Order Id: U
  index, order_id = bme_bmeequities_marketandorder_bmegate_v1_6.order_id.dissect(buffer, index, packet, parent)

  -- Secondary Exec Id: U
  index, secondary_exec_id = bme_bmeequities_marketandorder_bmegate_v1_6.secondary_exec_id.dissect(buffer, index, packet, parent)

  -- Order Qty: Q
  index, order_qty = bme_bmeequities_marketandorder_bmegate_v1_6.order_qty.dissect(buffer, index, packet, parent)

  -- Ord Status: C
  index, ord_status = bme_bmeequities_marketandorder_bmegate_v1_6.ord_status.dissect(buffer, index, packet, parent)

  -- Ccp Code: C
  index, ccp_code = bme_bmeequities_marketandorder_bmegate_v1_6.ccp_code.dissect(buffer, index, packet, parent)

  -- Aggressor Indicator: C
  index, aggressor_indicator = bme_bmeequities_marketandorder_bmegate_v1_6.aggressor_indicator.dissect(buffer, index, packet, parent)

  -- Request Id: U
  index, request_id = bme_bmeequities_marketandorder_bmegate_v1_6.request_id.dissect(buffer, index, packet, parent)

  -- Client Data Id: U
  index, client_data_id = bme_bmeequities_marketandorder_bmegate_v1_6.client_data_id.dissect(buffer, index, packet, parent)

  -- Secondary Order Id 2: U
  index, secondary_order_id_2 = bme_bmeequities_marketandorder_bmegate_v1_6.secondary_order_id_2.dissect(buffer, index, packet, parent)

  -- Entry Date 2: D
  index, entry_date_2 = bme_bmeequities_marketandorder_bmegate_v1_6.entry_date_2.dissect(buffer, index, packet, parent)

  -- Priority 2: U
  index, priority_2 = bme_bmeequities_marketandorder_bmegate_v1_6.priority_2.dissect(buffer, index, packet, parent)

  -- Price 2: P
  index, price_2 = bme_bmeequities_marketandorder_bmegate_v1_6.price_2.dissect(buffer, index, packet, parent)

  -- Display Qty 2: Q
  index, display_qty_2 = bme_bmeequities_marketandorder_bmegate_v1_6.display_qty_2.dissect(buffer, index, packet, parent)

  -- Retail Flag 2: F
  index, retail_flag_2 = bme_bmeequities_marketandorder_bmegate_v1_6.retail_flag_2.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Execution Private Information 1 Leg Buy Market Order Message
bme_bmeequities_marketandorder_bmegate_v1_6.execution_private_information_1_leg_buy_market_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.execution_private_information_1_leg_buy_market_order_message, buffer(offset, 0))
    local index = bme_bmeequities_marketandorder_bmegate_v1_6.execution_private_information_1_leg_buy_market_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bme_bmeequities_marketandorder_bmegate_v1_6.execution_private_information_1_leg_buy_market_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bme_bmeequities_marketandorder_bmegate_v1_6.execution_private_information_1_leg_buy_market_order_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Trade Amendment Or Cancellation 2 Legs Private Information Message: Sent by the server to
-- inform about a trade produced due to any reason other than order matching, also to inform about
-- trades produced due to order matching in a Dark pool. The user is involved in the trade both as
-- Buyer and Seller

bme_bmeequities_marketandorder_bmegate_v1_6.trade_trade_amendment_or_cancellation_2_legs_private_information_message = {}

-- Size: Trade Trade Amendment Or Cancellation 2 Legs Private Information Message
bme_bmeequities_marketandorder_bmegate_v1_6.trade_trade_amendment_or_cancellation_2_legs_private_information_message.size =
  bme_bmeequities_marketandorder_bmegate_v1_6.sequence_number.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.security_code.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.transaction_date_and_time.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.market_segment_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.trading_session_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.trd_match_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.trade_type.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.last_px.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.last_qty.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.gross_trade_amt.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.designation.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.market_mechanism.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.algo_flag.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.buyer_bolsa_code.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.settl_date.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.transaction_category.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.last_change_flag.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.benc_rfpt_flag.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.trade_price_condition.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.pre_trade_transparency_waiver.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.deferral_waiver.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.publish_date_and_time.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.trade_date.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.trade_session_date.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.volume_float.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.sicav_fund_counterparty_side.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.amended_trade_type.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.exec_ref_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.amended_trade_date.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.secondary_order_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.entry_date.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.priority.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.price.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.display_qty.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.order_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.secondary_exec_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.order_qty.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.ord_status.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.ccp_code.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.aggressor_indicator.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.request_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.client_data_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.algorithmic_trade_indicator.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.client_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.account_bolsa.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.account.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.dea_flag.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.decisor_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.executor_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.liquidity_provision_activity.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.give_in_member.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.firm_mnemonic.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.alloc_text.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.last_capacity.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.self_match_prevention_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.automatic_order_filter_flag.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.received_dept_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.persistence.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.account_type.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.self_match_prevention_type.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.member.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.trader.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.sub_member.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.cross_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.bolsa_code.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.csdbic.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.participant.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.cta_liq.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.ccv.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.order_security_code.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.external_member.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.secondary_order_id_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.entry_date_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.priority_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.price_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.display_qty_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.order_id_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.secondary_exec_id_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.order_qty_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.ord_status_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.ccp_code_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.aggressor_indicator_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.request_id_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.client_data_id_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.algorithmic_trade_indicator_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.client_id_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.account_bolsa_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.account_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.dea_flag_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.decisor_id_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.executor_id_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.liquidity_provision_activity_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.give_in_member_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.firm_mnemonic_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.alloc_text_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.last_capacity_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.self_match_prevention_id_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.automatic_order_filter_flag_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.received_dept_id_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.persistence_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.account_type_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.self_match_prevention_type_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.member_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.trader_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.sub_member_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.cross_id_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.bolsa_code_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.csdbic_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.participant_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.cta_liq_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.ccv_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.order_security_code_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.external_member_2.size

-- Display: Trade Trade Amendment Or Cancellation 2 Legs Private Information Message
bme_bmeequities_marketandorder_bmegate_v1_6.trade_trade_amendment_or_cancellation_2_legs_private_information_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Trade Amendment Or Cancellation 2 Legs Private Information Message
bme_bmeequities_marketandorder_bmegate_v1_6.trade_trade_amendment_or_cancellation_2_legs_private_information_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number: U
  index, sequence_number = bme_bmeequities_marketandorder_bmegate_v1_6.sequence_number.dissect(buffer, index, packet, parent)

  -- Security Code: U
  index, security_code = bme_bmeequities_marketandorder_bmegate_v1_6.security_code.dissect(buffer, index, packet, parent)

  -- Transaction Date And Time: T
  index, transaction_date_and_time = bme_bmeequities_marketandorder_bmegate_v1_6.transaction_date_and_time.dissect(buffer, index, packet, parent)

  -- Market Segment Id: C
  index, market_segment_id = bme_bmeequities_marketandorder_bmegate_v1_6.market_segment_id.dissect(buffer, index, packet, parent)

  -- Trading Session Id: U
  index, trading_session_id = bme_bmeequities_marketandorder_bmegate_v1_6.trading_session_id.dissect(buffer, index, packet, parent)

  -- Trd Match Id: U
  index, trd_match_id = bme_bmeequities_marketandorder_bmegate_v1_6.trd_match_id.dissect(buffer, index, packet, parent)

  -- Trade Type: C
  index, trade_type = bme_bmeequities_marketandorder_bmegate_v1_6.trade_type.dissect(buffer, index, packet, parent)

  -- Last Px: P
  index, last_px = bme_bmeequities_marketandorder_bmegate_v1_6.last_px.dissect(buffer, index, packet, parent)

  -- Last Qty: Q
  index, last_qty = bme_bmeequities_marketandorder_bmegate_v1_6.last_qty.dissect(buffer, index, packet, parent)

  -- Gross Trade Amt: A
  index, gross_trade_amt = bme_bmeequities_marketandorder_bmegate_v1_6.gross_trade_amt.dissect(buffer, index, packet, parent)

  -- Designation: C
  index, designation = bme_bmeequities_marketandorder_bmegate_v1_6.designation.dissect(buffer, index, packet, parent)

  -- Market Mechanism: C
  index, market_mechanism = bme_bmeequities_marketandorder_bmegate_v1_6.market_mechanism.dissect(buffer, index, packet, parent)

  -- Algo Flag: F
  index, algo_flag = bme_bmeequities_marketandorder_bmegate_v1_6.algo_flag.dissect(buffer, index, packet, parent)

  -- Buyer Bolsa Code: C
  index, buyer_bolsa_code = bme_bmeequities_marketandorder_bmegate_v1_6.buyer_bolsa_code.dissect(buffer, index, packet, parent)

  -- Settl Date: D
  index, settl_date = bme_bmeequities_marketandorder_bmegate_v1_6.settl_date.dissect(buffer, index, packet, parent)

  -- Transaction Category: C
  index, transaction_category = bme_bmeequities_marketandorder_bmegate_v1_6.transaction_category.dissect(buffer, index, packet, parent)

  -- Last Change Flag: F
  index, last_change_flag = bme_bmeequities_marketandorder_bmegate_v1_6.last_change_flag.dissect(buffer, index, packet, parent)

  -- Benc Rfpt Flag: C
  index, benc_rfpt_flag = bme_bmeequities_marketandorder_bmegate_v1_6.benc_rfpt_flag.dissect(buffer, index, packet, parent)

  -- Trade Price Condition: C
  index, trade_price_condition = bme_bmeequities_marketandorder_bmegate_v1_6.trade_price_condition.dissect(buffer, index, packet, parent)

  -- Pre Trade Transparency Waiver: C
  index, pre_trade_transparency_waiver = bme_bmeequities_marketandorder_bmegate_v1_6.pre_trade_transparency_waiver.dissect(buffer, index, packet, parent)

  -- Deferral Waiver: C
  index, deferral_waiver = bme_bmeequities_marketandorder_bmegate_v1_6.deferral_waiver.dissect(buffer, index, packet, parent)

  -- Publish Date And Time: T
  index, publish_date_and_time = bme_bmeequities_marketandorder_bmegate_v1_6.publish_date_and_time.dissect(buffer, index, packet, parent)

  -- Trade Date: T
  index, trade_date = bme_bmeequities_marketandorder_bmegate_v1_6.trade_date.dissect(buffer, index, packet, parent)

  -- Trade Session Date: D
  index, trade_session_date = bme_bmeequities_marketandorder_bmegate_v1_6.trade_session_date.dissect(buffer, index, packet, parent)

  -- Volume Float: V
  index, volume_float = bme_bmeequities_marketandorder_bmegate_v1_6.volume_float.dissect(buffer, index, packet, parent)

  -- Sicav Fund Counterparty Side: C
  index, sicav_fund_counterparty_side = bme_bmeequities_marketandorder_bmegate_v1_6.sicav_fund_counterparty_side.dissect(buffer, index, packet, parent)

  -- Amended Trade Type: C
  index, amended_trade_type = bme_bmeequities_marketandorder_bmegate_v1_6.amended_trade_type.dissect(buffer, index, packet, parent)

  -- Exec Ref Id: U
  index, exec_ref_id = bme_bmeequities_marketandorder_bmegate_v1_6.exec_ref_id.dissect(buffer, index, packet, parent)

  -- Amended Trade Date: D
  index, amended_trade_date = bme_bmeequities_marketandorder_bmegate_v1_6.amended_trade_date.dissect(buffer, index, packet, parent)

  -- Secondary Order Id: U
  index, secondary_order_id = bme_bmeequities_marketandorder_bmegate_v1_6.secondary_order_id.dissect(buffer, index, packet, parent)

  -- Entry Date: D
  index, entry_date = bme_bmeequities_marketandorder_bmegate_v1_6.entry_date.dissect(buffer, index, packet, parent)

  -- Priority: U
  index, priority = bme_bmeequities_marketandorder_bmegate_v1_6.priority.dissect(buffer, index, packet, parent)

  -- Price: P
  index, price = bme_bmeequities_marketandorder_bmegate_v1_6.price.dissect(buffer, index, packet, parent)

  -- Display Qty: Q
  index, display_qty = bme_bmeequities_marketandorder_bmegate_v1_6.display_qty.dissect(buffer, index, packet, parent)

  -- Order Id: U
  index, order_id = bme_bmeequities_marketandorder_bmegate_v1_6.order_id.dissect(buffer, index, packet, parent)

  -- Secondary Exec Id: U
  index, secondary_exec_id = bme_bmeequities_marketandorder_bmegate_v1_6.secondary_exec_id.dissect(buffer, index, packet, parent)

  -- Order Qty: Q
  index, order_qty = bme_bmeequities_marketandorder_bmegate_v1_6.order_qty.dissect(buffer, index, packet, parent)

  -- Ord Status: C
  index, ord_status = bme_bmeequities_marketandorder_bmegate_v1_6.ord_status.dissect(buffer, index, packet, parent)

  -- Ccp Code: C
  index, ccp_code = bme_bmeequities_marketandorder_bmegate_v1_6.ccp_code.dissect(buffer, index, packet, parent)

  -- Aggressor Indicator: C
  index, aggressor_indicator = bme_bmeequities_marketandorder_bmegate_v1_6.aggressor_indicator.dissect(buffer, index, packet, parent)

  -- Request Id: U
  index, request_id = bme_bmeequities_marketandorder_bmegate_v1_6.request_id.dissect(buffer, index, packet, parent)

  -- Client Data Id: U
  index, client_data_id = bme_bmeequities_marketandorder_bmegate_v1_6.client_data_id.dissect(buffer, index, packet, parent)

  -- Algorithmic Trade Indicator: F
  index, algorithmic_trade_indicator = bme_bmeequities_marketandorder_bmegate_v1_6.algorithmic_trade_indicator.dissect(buffer, index, packet, parent)

  -- Client Id: U
  index, client_id = bme_bmeequities_marketandorder_bmegate_v1_6.client_id.dissect(buffer, index, packet, parent)

  -- Account Bolsa: C
  index, account_bolsa = bme_bmeequities_marketandorder_bmegate_v1_6.account_bolsa.dissect(buffer, index, packet, parent)

  -- Account: C
  index, account = bme_bmeequities_marketandorder_bmegate_v1_6.account.dissect(buffer, index, packet, parent)

  -- Dea Flag: F
  index, dea_flag = bme_bmeequities_marketandorder_bmegate_v1_6.dea_flag.dissect(buffer, index, packet, parent)

  -- Decisor Id: U
  index, decisor_id = bme_bmeequities_marketandorder_bmegate_v1_6.decisor_id.dissect(buffer, index, packet, parent)

  -- Executor Id: U
  index, executor_id = bme_bmeequities_marketandorder_bmegate_v1_6.executor_id.dissect(buffer, index, packet, parent)

  -- Liquidity Provision Activity: F
  index, liquidity_provision_activity = bme_bmeequities_marketandorder_bmegate_v1_6.liquidity_provision_activity.dissect(buffer, index, packet, parent)

  -- Give In Member: C
  index, give_in_member = bme_bmeequities_marketandorder_bmegate_v1_6.give_in_member.dissect(buffer, index, packet, parent)

  -- Firm Mnemonic: C
  index, firm_mnemonic = bme_bmeequities_marketandorder_bmegate_v1_6.firm_mnemonic.dissect(buffer, index, packet, parent)

  -- Alloc Text: C
  index, alloc_text = bme_bmeequities_marketandorder_bmegate_v1_6.alloc_text.dissect(buffer, index, packet, parent)

  -- Last Capacity: C
  index, last_capacity = bme_bmeequities_marketandorder_bmegate_v1_6.last_capacity.dissect(buffer, index, packet, parent)

  -- Self Match Prevention Id: U
  index, self_match_prevention_id = bme_bmeequities_marketandorder_bmegate_v1_6.self_match_prevention_id.dissect(buffer, index, packet, parent)

  -- Automatic Order Filter Flag: C
  index, automatic_order_filter_flag = bme_bmeequities_marketandorder_bmegate_v1_6.automatic_order_filter_flag.dissect(buffer, index, packet, parent)

  -- Received Dept Id: C
  index, received_dept_id = bme_bmeequities_marketandorder_bmegate_v1_6.received_dept_id.dissect(buffer, index, packet, parent)

  -- Persistence: C
  index, persistence = bme_bmeequities_marketandorder_bmegate_v1_6.persistence.dissect(buffer, index, packet, parent)

  -- Account Type: C
  index, account_type = bme_bmeequities_marketandorder_bmegate_v1_6.account_type.dissect(buffer, index, packet, parent)

  -- Self Match Prevention Type: C
  index, self_match_prevention_type = bme_bmeequities_marketandorder_bmegate_v1_6.self_match_prevention_type.dissect(buffer, index, packet, parent)

  -- Member: C
  index, member = bme_bmeequities_marketandorder_bmegate_v1_6.member.dissect(buffer, index, packet, parent)

  -- Trader: C
  index, trader = bme_bmeequities_marketandorder_bmegate_v1_6.trader.dissect(buffer, index, packet, parent)

  -- Sub Member: C
  index, sub_member = bme_bmeequities_marketandorder_bmegate_v1_6.sub_member.dissect(buffer, index, packet, parent)

  -- Cross Id: U
  index, cross_id = bme_bmeequities_marketandorder_bmegate_v1_6.cross_id.dissect(buffer, index, packet, parent)

  -- Bolsa Code: C
  index, bolsa_code = bme_bmeequities_marketandorder_bmegate_v1_6.bolsa_code.dissect(buffer, index, packet, parent)

  -- Csdbic: C
  index, csdbic = bme_bmeequities_marketandorder_bmegate_v1_6.csdbic.dissect(buffer, index, packet, parent)

  -- Participant: C
  index, participant = bme_bmeequities_marketandorder_bmegate_v1_6.participant.dissect(buffer, index, packet, parent)

  -- Cta Liq: C
  index, cta_liq = bme_bmeequities_marketandorder_bmegate_v1_6.cta_liq.dissect(buffer, index, packet, parent)

  -- Ccv: C
  index, ccv = bme_bmeequities_marketandorder_bmegate_v1_6.ccv.dissect(buffer, index, packet, parent)

  -- Order Security Code: U
  index, order_security_code = bme_bmeequities_marketandorder_bmegate_v1_6.order_security_code.dissect(buffer, index, packet, parent)

  -- External Member: C
  index, external_member = bme_bmeequities_marketandorder_bmegate_v1_6.external_member.dissect(buffer, index, packet, parent)

  -- Secondary Order Id 2: U
  index, secondary_order_id_2 = bme_bmeequities_marketandorder_bmegate_v1_6.secondary_order_id_2.dissect(buffer, index, packet, parent)

  -- Entry Date 2: D
  index, entry_date_2 = bme_bmeequities_marketandorder_bmegate_v1_6.entry_date_2.dissect(buffer, index, packet, parent)

  -- Priority 2: U
  index, priority_2 = bme_bmeequities_marketandorder_bmegate_v1_6.priority_2.dissect(buffer, index, packet, parent)

  -- Price 2: P
  index, price_2 = bme_bmeequities_marketandorder_bmegate_v1_6.price_2.dissect(buffer, index, packet, parent)

  -- Display Qty 2: Q
  index, display_qty_2 = bme_bmeequities_marketandorder_bmegate_v1_6.display_qty_2.dissect(buffer, index, packet, parent)

  -- Order Id 2: U
  index, order_id_2 = bme_bmeequities_marketandorder_bmegate_v1_6.order_id_2.dissect(buffer, index, packet, parent)

  -- Secondary Exec Id 2: U
  index, secondary_exec_id_2 = bme_bmeequities_marketandorder_bmegate_v1_6.secondary_exec_id_2.dissect(buffer, index, packet, parent)

  -- Order Qty 2: Q
  index, order_qty_2 = bme_bmeequities_marketandorder_bmegate_v1_6.order_qty_2.dissect(buffer, index, packet, parent)

  -- Ord Status 2: C
  index, ord_status_2 = bme_bmeequities_marketandorder_bmegate_v1_6.ord_status_2.dissect(buffer, index, packet, parent)

  -- Ccp Code 2: C
  index, ccp_code_2 = bme_bmeequities_marketandorder_bmegate_v1_6.ccp_code_2.dissect(buffer, index, packet, parent)

  -- Aggressor Indicator 2: C
  index, aggressor_indicator_2 = bme_bmeequities_marketandorder_bmegate_v1_6.aggressor_indicator_2.dissect(buffer, index, packet, parent)

  -- Request Id 2: U
  index, request_id_2 = bme_bmeequities_marketandorder_bmegate_v1_6.request_id_2.dissect(buffer, index, packet, parent)

  -- Client Data Id 2: U
  index, client_data_id_2 = bme_bmeequities_marketandorder_bmegate_v1_6.client_data_id_2.dissect(buffer, index, packet, parent)

  -- Algorithmic Trade Indicator 2: F
  index, algorithmic_trade_indicator_2 = bme_bmeequities_marketandorder_bmegate_v1_6.algorithmic_trade_indicator_2.dissect(buffer, index, packet, parent)

  -- Client Id 2: U
  index, client_id_2 = bme_bmeequities_marketandorder_bmegate_v1_6.client_id_2.dissect(buffer, index, packet, parent)

  -- Account Bolsa 2: C
  index, account_bolsa_2 = bme_bmeequities_marketandorder_bmegate_v1_6.account_bolsa_2.dissect(buffer, index, packet, parent)

  -- Account 2: C
  index, account_2 = bme_bmeequities_marketandorder_bmegate_v1_6.account_2.dissect(buffer, index, packet, parent)

  -- Dea Flag 2: F
  index, dea_flag_2 = bme_bmeequities_marketandorder_bmegate_v1_6.dea_flag_2.dissect(buffer, index, packet, parent)

  -- Decisor Id 2: U
  index, decisor_id_2 = bme_bmeequities_marketandorder_bmegate_v1_6.decisor_id_2.dissect(buffer, index, packet, parent)

  -- Executor Id 2: U
  index, executor_id_2 = bme_bmeequities_marketandorder_bmegate_v1_6.executor_id_2.dissect(buffer, index, packet, parent)

  -- Liquidity Provision Activity 2: F
  index, liquidity_provision_activity_2 = bme_bmeequities_marketandorder_bmegate_v1_6.liquidity_provision_activity_2.dissect(buffer, index, packet, parent)

  -- Give In Member 2: C
  index, give_in_member_2 = bme_bmeequities_marketandorder_bmegate_v1_6.give_in_member_2.dissect(buffer, index, packet, parent)

  -- Firm Mnemonic 2: C
  index, firm_mnemonic_2 = bme_bmeequities_marketandorder_bmegate_v1_6.firm_mnemonic_2.dissect(buffer, index, packet, parent)

  -- Alloc Text 2: C
  index, alloc_text_2 = bme_bmeequities_marketandorder_bmegate_v1_6.alloc_text_2.dissect(buffer, index, packet, parent)

  -- Last Capacity 2: C
  index, last_capacity_2 = bme_bmeequities_marketandorder_bmegate_v1_6.last_capacity_2.dissect(buffer, index, packet, parent)

  -- Self Match Prevention Id 2: U
  index, self_match_prevention_id_2 = bme_bmeequities_marketandorder_bmegate_v1_6.self_match_prevention_id_2.dissect(buffer, index, packet, parent)

  -- Automatic Order Filter Flag 2: C
  index, automatic_order_filter_flag_2 = bme_bmeequities_marketandorder_bmegate_v1_6.automatic_order_filter_flag_2.dissect(buffer, index, packet, parent)

  -- Received Dept Id 2: C
  index, received_dept_id_2 = bme_bmeequities_marketandorder_bmegate_v1_6.received_dept_id_2.dissect(buffer, index, packet, parent)

  -- Persistence 2: C
  index, persistence_2 = bme_bmeequities_marketandorder_bmegate_v1_6.persistence_2.dissect(buffer, index, packet, parent)

  -- Account Type 2: C
  index, account_type_2 = bme_bmeequities_marketandorder_bmegate_v1_6.account_type_2.dissect(buffer, index, packet, parent)

  -- Self Match Prevention Type 2: C
  index, self_match_prevention_type_2 = bme_bmeequities_marketandorder_bmegate_v1_6.self_match_prevention_type_2.dissect(buffer, index, packet, parent)

  -- Member 2: C
  index, member_2 = bme_bmeequities_marketandorder_bmegate_v1_6.member_2.dissect(buffer, index, packet, parent)

  -- Trader 2: C
  index, trader_2 = bme_bmeequities_marketandorder_bmegate_v1_6.trader_2.dissect(buffer, index, packet, parent)

  -- Sub Member 2: C
  index, sub_member_2 = bme_bmeequities_marketandorder_bmegate_v1_6.sub_member_2.dissect(buffer, index, packet, parent)

  -- Cross Id 2: U
  index, cross_id_2 = bme_bmeequities_marketandorder_bmegate_v1_6.cross_id_2.dissect(buffer, index, packet, parent)

  -- Bolsa Code 2: C
  index, bolsa_code_2 = bme_bmeequities_marketandorder_bmegate_v1_6.bolsa_code_2.dissect(buffer, index, packet, parent)

  -- Csdbic 2: C
  index, csdbic_2 = bme_bmeequities_marketandorder_bmegate_v1_6.csdbic_2.dissect(buffer, index, packet, parent)

  -- Participant 2: C
  index, participant_2 = bme_bmeequities_marketandorder_bmegate_v1_6.participant_2.dissect(buffer, index, packet, parent)

  -- Cta Liq 2: C
  index, cta_liq_2 = bme_bmeequities_marketandorder_bmegate_v1_6.cta_liq_2.dissect(buffer, index, packet, parent)

  -- Ccv 2: C
  index, ccv_2 = bme_bmeequities_marketandorder_bmegate_v1_6.ccv_2.dissect(buffer, index, packet, parent)

  -- Order Security Code 2: U
  index, order_security_code_2 = bme_bmeequities_marketandorder_bmegate_v1_6.order_security_code_2.dissect(buffer, index, packet, parent)

  -- External Member 2: C
  index, external_member_2 = bme_bmeequities_marketandorder_bmegate_v1_6.external_member_2.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Trade Amendment Or Cancellation 2 Legs Private Information Message
bme_bmeequities_marketandorder_bmegate_v1_6.trade_trade_amendment_or_cancellation_2_legs_private_information_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.trade_trade_amendment_or_cancellation_2_legs_private_information_message, buffer(offset, 0))
    local index = bme_bmeequities_marketandorder_bmegate_v1_6.trade_trade_amendment_or_cancellation_2_legs_private_information_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bme_bmeequities_marketandorder_bmegate_v1_6.trade_trade_amendment_or_cancellation_2_legs_private_information_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bme_bmeequities_marketandorder_bmegate_v1_6.trade_trade_amendment_or_cancellation_2_legs_private_information_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Trade Amendment Or Cancellation 1 Leg Sell Private Information Message: Sent by the server
-- to inform about a trade produced due to any reason other than order matching, also to inform
-- about trades produced due to order matching in a Dark pool. The user is involved in the trade as
-- Seller

bme_bmeequities_marketandorder_bmegate_v1_6.trade_trade_amendment_or_cancellation_1_leg_sell_private_information_message = {}

-- Size: Trade Trade Amendment Or Cancellation 1 Leg Sell Private Information Message
bme_bmeequities_marketandorder_bmegate_v1_6.trade_trade_amendment_or_cancellation_1_leg_sell_private_information_message.size =
  bme_bmeequities_marketandorder_bmegate_v1_6.sequence_number.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.security_code.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.transaction_date_and_time.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.market_segment_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.trading_session_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.trd_match_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.trade_type.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.last_px.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.last_qty.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.gross_trade_amt.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.designation.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.market_mechanism.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.algo_flag.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.buyer_bolsa_code.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.settl_date.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.transaction_category.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.last_change_flag.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.benc_rfpt_flag.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.trade_price_condition.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.pre_trade_transparency_waiver.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.deferral_waiver.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.publish_date_and_time.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.trade_date.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.trade_session_date.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.volume_float.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.sicav_fund_counterparty_side.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.amended_trade_type.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.exec_ref_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.amended_trade_date.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.secondary_order_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.entry_date.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.priority.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.price.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.display_qty.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.order_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.secondary_exec_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.order_qty.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.ord_status.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.ccp_code.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.aggressor_indicator.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.request_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.client_data_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.algorithmic_trade_indicator.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.client_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.account_bolsa.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.account.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.dea_flag.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.decisor_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.executor_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.liquidity_provision_activity.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.give_in_member.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.firm_mnemonic.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.alloc_text.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.last_capacity.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.self_match_prevention_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.automatic_order_filter_flag.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.received_dept_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.persistence.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.account_type.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.self_match_prevention_type.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.member.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.trader.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.sub_member.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.cross_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.bolsa_code.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.csdbic.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.participant.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.cta_liq.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.ccv.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.order_security_code.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.external_member.size

-- Display: Trade Trade Amendment Or Cancellation 1 Leg Sell Private Information Message
bme_bmeequities_marketandorder_bmegate_v1_6.trade_trade_amendment_or_cancellation_1_leg_sell_private_information_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Trade Amendment Or Cancellation 1 Leg Sell Private Information Message
bme_bmeequities_marketandorder_bmegate_v1_6.trade_trade_amendment_or_cancellation_1_leg_sell_private_information_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number: U
  index, sequence_number = bme_bmeequities_marketandorder_bmegate_v1_6.sequence_number.dissect(buffer, index, packet, parent)

  -- Security Code: U
  index, security_code = bme_bmeequities_marketandorder_bmegate_v1_6.security_code.dissect(buffer, index, packet, parent)

  -- Transaction Date And Time: T
  index, transaction_date_and_time = bme_bmeequities_marketandorder_bmegate_v1_6.transaction_date_and_time.dissect(buffer, index, packet, parent)

  -- Market Segment Id: C
  index, market_segment_id = bme_bmeequities_marketandorder_bmegate_v1_6.market_segment_id.dissect(buffer, index, packet, parent)

  -- Trading Session Id: U
  index, trading_session_id = bme_bmeequities_marketandorder_bmegate_v1_6.trading_session_id.dissect(buffer, index, packet, parent)

  -- Trd Match Id: U
  index, trd_match_id = bme_bmeequities_marketandorder_bmegate_v1_6.trd_match_id.dissect(buffer, index, packet, parent)

  -- Trade Type: C
  index, trade_type = bme_bmeequities_marketandorder_bmegate_v1_6.trade_type.dissect(buffer, index, packet, parent)

  -- Last Px: P
  index, last_px = bme_bmeequities_marketandorder_bmegate_v1_6.last_px.dissect(buffer, index, packet, parent)

  -- Last Qty: Q
  index, last_qty = bme_bmeequities_marketandorder_bmegate_v1_6.last_qty.dissect(buffer, index, packet, parent)

  -- Gross Trade Amt: A
  index, gross_trade_amt = bme_bmeequities_marketandorder_bmegate_v1_6.gross_trade_amt.dissect(buffer, index, packet, parent)

  -- Designation: C
  index, designation = bme_bmeequities_marketandorder_bmegate_v1_6.designation.dissect(buffer, index, packet, parent)

  -- Market Mechanism: C
  index, market_mechanism = bme_bmeequities_marketandorder_bmegate_v1_6.market_mechanism.dissect(buffer, index, packet, parent)

  -- Algo Flag: F
  index, algo_flag = bme_bmeequities_marketandorder_bmegate_v1_6.algo_flag.dissect(buffer, index, packet, parent)

  -- Buyer Bolsa Code: C
  index, buyer_bolsa_code = bme_bmeequities_marketandorder_bmegate_v1_6.buyer_bolsa_code.dissect(buffer, index, packet, parent)

  -- Settl Date: D
  index, settl_date = bme_bmeequities_marketandorder_bmegate_v1_6.settl_date.dissect(buffer, index, packet, parent)

  -- Transaction Category: C
  index, transaction_category = bme_bmeequities_marketandorder_bmegate_v1_6.transaction_category.dissect(buffer, index, packet, parent)

  -- Last Change Flag: F
  index, last_change_flag = bme_bmeequities_marketandorder_bmegate_v1_6.last_change_flag.dissect(buffer, index, packet, parent)

  -- Benc Rfpt Flag: C
  index, benc_rfpt_flag = bme_bmeequities_marketandorder_bmegate_v1_6.benc_rfpt_flag.dissect(buffer, index, packet, parent)

  -- Trade Price Condition: C
  index, trade_price_condition = bme_bmeequities_marketandorder_bmegate_v1_6.trade_price_condition.dissect(buffer, index, packet, parent)

  -- Pre Trade Transparency Waiver: C
  index, pre_trade_transparency_waiver = bme_bmeequities_marketandorder_bmegate_v1_6.pre_trade_transparency_waiver.dissect(buffer, index, packet, parent)

  -- Deferral Waiver: C
  index, deferral_waiver = bme_bmeequities_marketandorder_bmegate_v1_6.deferral_waiver.dissect(buffer, index, packet, parent)

  -- Publish Date And Time: T
  index, publish_date_and_time = bme_bmeequities_marketandorder_bmegate_v1_6.publish_date_and_time.dissect(buffer, index, packet, parent)

  -- Trade Date: T
  index, trade_date = bme_bmeequities_marketandorder_bmegate_v1_6.trade_date.dissect(buffer, index, packet, parent)

  -- Trade Session Date: D
  index, trade_session_date = bme_bmeequities_marketandorder_bmegate_v1_6.trade_session_date.dissect(buffer, index, packet, parent)

  -- Volume Float: V
  index, volume_float = bme_bmeequities_marketandorder_bmegate_v1_6.volume_float.dissect(buffer, index, packet, parent)

  -- Sicav Fund Counterparty Side: C
  index, sicav_fund_counterparty_side = bme_bmeequities_marketandorder_bmegate_v1_6.sicav_fund_counterparty_side.dissect(buffer, index, packet, parent)

  -- Amended Trade Type: C
  index, amended_trade_type = bme_bmeequities_marketandorder_bmegate_v1_6.amended_trade_type.dissect(buffer, index, packet, parent)

  -- Exec Ref Id: U
  index, exec_ref_id = bme_bmeequities_marketandorder_bmegate_v1_6.exec_ref_id.dissect(buffer, index, packet, parent)

  -- Amended Trade Date: D
  index, amended_trade_date = bme_bmeequities_marketandorder_bmegate_v1_6.amended_trade_date.dissect(buffer, index, packet, parent)

  -- Secondary Order Id: U
  index, secondary_order_id = bme_bmeequities_marketandorder_bmegate_v1_6.secondary_order_id.dissect(buffer, index, packet, parent)

  -- Entry Date: D
  index, entry_date = bme_bmeequities_marketandorder_bmegate_v1_6.entry_date.dissect(buffer, index, packet, parent)

  -- Priority: U
  index, priority = bme_bmeequities_marketandorder_bmegate_v1_6.priority.dissect(buffer, index, packet, parent)

  -- Price: P
  index, price = bme_bmeequities_marketandorder_bmegate_v1_6.price.dissect(buffer, index, packet, parent)

  -- Display Qty: Q
  index, display_qty = bme_bmeequities_marketandorder_bmegate_v1_6.display_qty.dissect(buffer, index, packet, parent)

  -- Order Id: U
  index, order_id = bme_bmeequities_marketandorder_bmegate_v1_6.order_id.dissect(buffer, index, packet, parent)

  -- Secondary Exec Id: U
  index, secondary_exec_id = bme_bmeequities_marketandorder_bmegate_v1_6.secondary_exec_id.dissect(buffer, index, packet, parent)

  -- Order Qty: Q
  index, order_qty = bme_bmeequities_marketandorder_bmegate_v1_6.order_qty.dissect(buffer, index, packet, parent)

  -- Ord Status: C
  index, ord_status = bme_bmeequities_marketandorder_bmegate_v1_6.ord_status.dissect(buffer, index, packet, parent)

  -- Ccp Code: C
  index, ccp_code = bme_bmeequities_marketandorder_bmegate_v1_6.ccp_code.dissect(buffer, index, packet, parent)

  -- Aggressor Indicator: C
  index, aggressor_indicator = bme_bmeequities_marketandorder_bmegate_v1_6.aggressor_indicator.dissect(buffer, index, packet, parent)

  -- Request Id: U
  index, request_id = bme_bmeequities_marketandorder_bmegate_v1_6.request_id.dissect(buffer, index, packet, parent)

  -- Client Data Id: U
  index, client_data_id = bme_bmeequities_marketandorder_bmegate_v1_6.client_data_id.dissect(buffer, index, packet, parent)

  -- Algorithmic Trade Indicator: F
  index, algorithmic_trade_indicator = bme_bmeequities_marketandorder_bmegate_v1_6.algorithmic_trade_indicator.dissect(buffer, index, packet, parent)

  -- Client Id: U
  index, client_id = bme_bmeequities_marketandorder_bmegate_v1_6.client_id.dissect(buffer, index, packet, parent)

  -- Account Bolsa: C
  index, account_bolsa = bme_bmeequities_marketandorder_bmegate_v1_6.account_bolsa.dissect(buffer, index, packet, parent)

  -- Account: C
  index, account = bme_bmeequities_marketandorder_bmegate_v1_6.account.dissect(buffer, index, packet, parent)

  -- Dea Flag: F
  index, dea_flag = bme_bmeequities_marketandorder_bmegate_v1_6.dea_flag.dissect(buffer, index, packet, parent)

  -- Decisor Id: U
  index, decisor_id = bme_bmeequities_marketandorder_bmegate_v1_6.decisor_id.dissect(buffer, index, packet, parent)

  -- Executor Id: U
  index, executor_id = bme_bmeequities_marketandorder_bmegate_v1_6.executor_id.dissect(buffer, index, packet, parent)

  -- Liquidity Provision Activity: F
  index, liquidity_provision_activity = bme_bmeequities_marketandorder_bmegate_v1_6.liquidity_provision_activity.dissect(buffer, index, packet, parent)

  -- Give In Member: C
  index, give_in_member = bme_bmeequities_marketandorder_bmegate_v1_6.give_in_member.dissect(buffer, index, packet, parent)

  -- Firm Mnemonic: C
  index, firm_mnemonic = bme_bmeequities_marketandorder_bmegate_v1_6.firm_mnemonic.dissect(buffer, index, packet, parent)

  -- Alloc Text: C
  index, alloc_text = bme_bmeequities_marketandorder_bmegate_v1_6.alloc_text.dissect(buffer, index, packet, parent)

  -- Last Capacity: C
  index, last_capacity = bme_bmeequities_marketandorder_bmegate_v1_6.last_capacity.dissect(buffer, index, packet, parent)

  -- Self Match Prevention Id: U
  index, self_match_prevention_id = bme_bmeequities_marketandorder_bmegate_v1_6.self_match_prevention_id.dissect(buffer, index, packet, parent)

  -- Automatic Order Filter Flag: C
  index, automatic_order_filter_flag = bme_bmeequities_marketandorder_bmegate_v1_6.automatic_order_filter_flag.dissect(buffer, index, packet, parent)

  -- Received Dept Id: C
  index, received_dept_id = bme_bmeequities_marketandorder_bmegate_v1_6.received_dept_id.dissect(buffer, index, packet, parent)

  -- Persistence: C
  index, persistence = bme_bmeequities_marketandorder_bmegate_v1_6.persistence.dissect(buffer, index, packet, parent)

  -- Account Type: C
  index, account_type = bme_bmeequities_marketandorder_bmegate_v1_6.account_type.dissect(buffer, index, packet, parent)

  -- Self Match Prevention Type: C
  index, self_match_prevention_type = bme_bmeequities_marketandorder_bmegate_v1_6.self_match_prevention_type.dissect(buffer, index, packet, parent)

  -- Member: C
  index, member = bme_bmeequities_marketandorder_bmegate_v1_6.member.dissect(buffer, index, packet, parent)

  -- Trader: C
  index, trader = bme_bmeequities_marketandorder_bmegate_v1_6.trader.dissect(buffer, index, packet, parent)

  -- Sub Member: C
  index, sub_member = bme_bmeequities_marketandorder_bmegate_v1_6.sub_member.dissect(buffer, index, packet, parent)

  -- Cross Id: U
  index, cross_id = bme_bmeequities_marketandorder_bmegate_v1_6.cross_id.dissect(buffer, index, packet, parent)

  -- Bolsa Code: C
  index, bolsa_code = bme_bmeequities_marketandorder_bmegate_v1_6.bolsa_code.dissect(buffer, index, packet, parent)

  -- Csdbic: C
  index, csdbic = bme_bmeequities_marketandorder_bmegate_v1_6.csdbic.dissect(buffer, index, packet, parent)

  -- Participant: C
  index, participant = bme_bmeequities_marketandorder_bmegate_v1_6.participant.dissect(buffer, index, packet, parent)

  -- Cta Liq: C
  index, cta_liq = bme_bmeequities_marketandorder_bmegate_v1_6.cta_liq.dissect(buffer, index, packet, parent)

  -- Ccv: C
  index, ccv = bme_bmeequities_marketandorder_bmegate_v1_6.ccv.dissect(buffer, index, packet, parent)

  -- Order Security Code: U
  index, order_security_code = bme_bmeequities_marketandorder_bmegate_v1_6.order_security_code.dissect(buffer, index, packet, parent)

  -- External Member: C
  index, external_member = bme_bmeequities_marketandorder_bmegate_v1_6.external_member.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Trade Amendment Or Cancellation 1 Leg Sell Private Information Message
bme_bmeequities_marketandorder_bmegate_v1_6.trade_trade_amendment_or_cancellation_1_leg_sell_private_information_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.trade_trade_amendment_or_cancellation_1_leg_sell_private_information_message, buffer(offset, 0))
    local index = bme_bmeequities_marketandorder_bmegate_v1_6.trade_trade_amendment_or_cancellation_1_leg_sell_private_information_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bme_bmeequities_marketandorder_bmegate_v1_6.trade_trade_amendment_or_cancellation_1_leg_sell_private_information_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bme_bmeequities_marketandorder_bmegate_v1_6.trade_trade_amendment_or_cancellation_1_leg_sell_private_information_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Trade Amendment Or Cancellation 1 Leg Buy Private Information Message: Sent by the server
-- to inform about a trade produced due to any reason other than order matching, also to inform
-- about trades produced due to order matching in a Dark pool. The user is involved in the trade as
-- Buyer. It is also sent to inform about the amendment or cancellation of whatever origin trade
-- where the user is involved as Buyer. Shares the same layout as the next message

bme_bmeequities_marketandorder_bmegate_v1_6.trade_trade_amendment_or_cancellation_1_leg_buy_private_information_message = {}

-- Size: Trade Trade Amendment Or Cancellation 1 Leg Buy Private Information Message
bme_bmeequities_marketandorder_bmegate_v1_6.trade_trade_amendment_or_cancellation_1_leg_buy_private_information_message.size =
  bme_bmeequities_marketandorder_bmegate_v1_6.sequence_number.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.security_code.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.transaction_date_and_time.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.market_segment_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.trading_session_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.trd_match_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.trade_type.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.last_px.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.last_qty.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.gross_trade_amt.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.designation.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.market_mechanism.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.algo_flag.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.buyer_bolsa_code.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.settl_date.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.transaction_category.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.last_change_flag.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.benc_rfpt_flag.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.trade_price_condition.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.pre_trade_transparency_waiver.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.deferral_waiver.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.publish_date_and_time.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.trade_date.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.trade_session_date.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.volume_float.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.sicav_fund_counterparty_side.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.amended_trade_type.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.exec_ref_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.amended_trade_date.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.secondary_order_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.entry_date.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.priority.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.price.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.display_qty.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.order_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.secondary_exec_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.order_qty.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.ord_status.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.ccp_code.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.aggressor_indicator.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.request_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.client_data_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.algorithmic_trade_indicator.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.client_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.account_bolsa.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.account.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.dea_flag.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.decisor_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.executor_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.liquidity_provision_activity.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.give_in_member.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.firm_mnemonic.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.alloc_text.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.last_capacity.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.self_match_prevention_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.automatic_order_filter_flag.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.received_dept_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.persistence.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.account_type.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.self_match_prevention_type.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.member.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.trader.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.sub_member.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.cross_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.bolsa_code.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.csdbic.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.participant.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.cta_liq.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.ccv.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.order_security_code.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.external_member.size

-- Display: Trade Trade Amendment Or Cancellation 1 Leg Buy Private Information Message
bme_bmeequities_marketandorder_bmegate_v1_6.trade_trade_amendment_or_cancellation_1_leg_buy_private_information_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Trade Amendment Or Cancellation 1 Leg Buy Private Information Message
bme_bmeequities_marketandorder_bmegate_v1_6.trade_trade_amendment_or_cancellation_1_leg_buy_private_information_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number: U
  index, sequence_number = bme_bmeequities_marketandorder_bmegate_v1_6.sequence_number.dissect(buffer, index, packet, parent)

  -- Security Code: U
  index, security_code = bme_bmeequities_marketandorder_bmegate_v1_6.security_code.dissect(buffer, index, packet, parent)

  -- Transaction Date And Time: T
  index, transaction_date_and_time = bme_bmeequities_marketandorder_bmegate_v1_6.transaction_date_and_time.dissect(buffer, index, packet, parent)

  -- Market Segment Id: C
  index, market_segment_id = bme_bmeequities_marketandorder_bmegate_v1_6.market_segment_id.dissect(buffer, index, packet, parent)

  -- Trading Session Id: U
  index, trading_session_id = bme_bmeequities_marketandorder_bmegate_v1_6.trading_session_id.dissect(buffer, index, packet, parent)

  -- Trd Match Id: U
  index, trd_match_id = bme_bmeequities_marketandorder_bmegate_v1_6.trd_match_id.dissect(buffer, index, packet, parent)

  -- Trade Type: C
  index, trade_type = bme_bmeequities_marketandorder_bmegate_v1_6.trade_type.dissect(buffer, index, packet, parent)

  -- Last Px: P
  index, last_px = bme_bmeequities_marketandorder_bmegate_v1_6.last_px.dissect(buffer, index, packet, parent)

  -- Last Qty: Q
  index, last_qty = bme_bmeequities_marketandorder_bmegate_v1_6.last_qty.dissect(buffer, index, packet, parent)

  -- Gross Trade Amt: A
  index, gross_trade_amt = bme_bmeequities_marketandorder_bmegate_v1_6.gross_trade_amt.dissect(buffer, index, packet, parent)

  -- Designation: C
  index, designation = bme_bmeequities_marketandorder_bmegate_v1_6.designation.dissect(buffer, index, packet, parent)

  -- Market Mechanism: C
  index, market_mechanism = bme_bmeequities_marketandorder_bmegate_v1_6.market_mechanism.dissect(buffer, index, packet, parent)

  -- Algo Flag: F
  index, algo_flag = bme_bmeequities_marketandorder_bmegate_v1_6.algo_flag.dissect(buffer, index, packet, parent)

  -- Buyer Bolsa Code: C
  index, buyer_bolsa_code = bme_bmeequities_marketandorder_bmegate_v1_6.buyer_bolsa_code.dissect(buffer, index, packet, parent)

  -- Settl Date: D
  index, settl_date = bme_bmeequities_marketandorder_bmegate_v1_6.settl_date.dissect(buffer, index, packet, parent)

  -- Transaction Category: C
  index, transaction_category = bme_bmeequities_marketandorder_bmegate_v1_6.transaction_category.dissect(buffer, index, packet, parent)

  -- Last Change Flag: F
  index, last_change_flag = bme_bmeequities_marketandorder_bmegate_v1_6.last_change_flag.dissect(buffer, index, packet, parent)

  -- Benc Rfpt Flag: C
  index, benc_rfpt_flag = bme_bmeequities_marketandorder_bmegate_v1_6.benc_rfpt_flag.dissect(buffer, index, packet, parent)

  -- Trade Price Condition: C
  index, trade_price_condition = bme_bmeequities_marketandorder_bmegate_v1_6.trade_price_condition.dissect(buffer, index, packet, parent)

  -- Pre Trade Transparency Waiver: C
  index, pre_trade_transparency_waiver = bme_bmeequities_marketandorder_bmegate_v1_6.pre_trade_transparency_waiver.dissect(buffer, index, packet, parent)

  -- Deferral Waiver: C
  index, deferral_waiver = bme_bmeequities_marketandorder_bmegate_v1_6.deferral_waiver.dissect(buffer, index, packet, parent)

  -- Publish Date And Time: T
  index, publish_date_and_time = bme_bmeequities_marketandorder_bmegate_v1_6.publish_date_and_time.dissect(buffer, index, packet, parent)

  -- Trade Date: T
  index, trade_date = bme_bmeequities_marketandorder_bmegate_v1_6.trade_date.dissect(buffer, index, packet, parent)

  -- Trade Session Date: D
  index, trade_session_date = bme_bmeequities_marketandorder_bmegate_v1_6.trade_session_date.dissect(buffer, index, packet, parent)

  -- Volume Float: V
  index, volume_float = bme_bmeequities_marketandorder_bmegate_v1_6.volume_float.dissect(buffer, index, packet, parent)

  -- Sicav Fund Counterparty Side: C
  index, sicav_fund_counterparty_side = bme_bmeequities_marketandorder_bmegate_v1_6.sicav_fund_counterparty_side.dissect(buffer, index, packet, parent)

  -- Amended Trade Type: C
  index, amended_trade_type = bme_bmeequities_marketandorder_bmegate_v1_6.amended_trade_type.dissect(buffer, index, packet, parent)

  -- Exec Ref Id: U
  index, exec_ref_id = bme_bmeequities_marketandorder_bmegate_v1_6.exec_ref_id.dissect(buffer, index, packet, parent)

  -- Amended Trade Date: D
  index, amended_trade_date = bme_bmeequities_marketandorder_bmegate_v1_6.amended_trade_date.dissect(buffer, index, packet, parent)

  -- Secondary Order Id: U
  index, secondary_order_id = bme_bmeequities_marketandorder_bmegate_v1_6.secondary_order_id.dissect(buffer, index, packet, parent)

  -- Entry Date: D
  index, entry_date = bme_bmeequities_marketandorder_bmegate_v1_6.entry_date.dissect(buffer, index, packet, parent)

  -- Priority: U
  index, priority = bme_bmeequities_marketandorder_bmegate_v1_6.priority.dissect(buffer, index, packet, parent)

  -- Price: P
  index, price = bme_bmeequities_marketandorder_bmegate_v1_6.price.dissect(buffer, index, packet, parent)

  -- Display Qty: Q
  index, display_qty = bme_bmeequities_marketandorder_bmegate_v1_6.display_qty.dissect(buffer, index, packet, parent)

  -- Order Id: U
  index, order_id = bme_bmeequities_marketandorder_bmegate_v1_6.order_id.dissect(buffer, index, packet, parent)

  -- Secondary Exec Id: U
  index, secondary_exec_id = bme_bmeequities_marketandorder_bmegate_v1_6.secondary_exec_id.dissect(buffer, index, packet, parent)

  -- Order Qty: Q
  index, order_qty = bme_bmeequities_marketandorder_bmegate_v1_6.order_qty.dissect(buffer, index, packet, parent)

  -- Ord Status: C
  index, ord_status = bme_bmeequities_marketandorder_bmegate_v1_6.ord_status.dissect(buffer, index, packet, parent)

  -- Ccp Code: C
  index, ccp_code = bme_bmeequities_marketandorder_bmegate_v1_6.ccp_code.dissect(buffer, index, packet, parent)

  -- Aggressor Indicator: C
  index, aggressor_indicator = bme_bmeequities_marketandorder_bmegate_v1_6.aggressor_indicator.dissect(buffer, index, packet, parent)

  -- Request Id: U
  index, request_id = bme_bmeequities_marketandorder_bmegate_v1_6.request_id.dissect(buffer, index, packet, parent)

  -- Client Data Id: U
  index, client_data_id = bme_bmeequities_marketandorder_bmegate_v1_6.client_data_id.dissect(buffer, index, packet, parent)

  -- Algorithmic Trade Indicator: F
  index, algorithmic_trade_indicator = bme_bmeequities_marketandorder_bmegate_v1_6.algorithmic_trade_indicator.dissect(buffer, index, packet, parent)

  -- Client Id: U
  index, client_id = bme_bmeequities_marketandorder_bmegate_v1_6.client_id.dissect(buffer, index, packet, parent)

  -- Account Bolsa: C
  index, account_bolsa = bme_bmeequities_marketandorder_bmegate_v1_6.account_bolsa.dissect(buffer, index, packet, parent)

  -- Account: C
  index, account = bme_bmeequities_marketandorder_bmegate_v1_6.account.dissect(buffer, index, packet, parent)

  -- Dea Flag: F
  index, dea_flag = bme_bmeequities_marketandorder_bmegate_v1_6.dea_flag.dissect(buffer, index, packet, parent)

  -- Decisor Id: U
  index, decisor_id = bme_bmeequities_marketandorder_bmegate_v1_6.decisor_id.dissect(buffer, index, packet, parent)

  -- Executor Id: U
  index, executor_id = bme_bmeequities_marketandorder_bmegate_v1_6.executor_id.dissect(buffer, index, packet, parent)

  -- Liquidity Provision Activity: F
  index, liquidity_provision_activity = bme_bmeequities_marketandorder_bmegate_v1_6.liquidity_provision_activity.dissect(buffer, index, packet, parent)

  -- Give In Member: C
  index, give_in_member = bme_bmeequities_marketandorder_bmegate_v1_6.give_in_member.dissect(buffer, index, packet, parent)

  -- Firm Mnemonic: C
  index, firm_mnemonic = bme_bmeequities_marketandorder_bmegate_v1_6.firm_mnemonic.dissect(buffer, index, packet, parent)

  -- Alloc Text: C
  index, alloc_text = bme_bmeequities_marketandorder_bmegate_v1_6.alloc_text.dissect(buffer, index, packet, parent)

  -- Last Capacity: C
  index, last_capacity = bme_bmeequities_marketandorder_bmegate_v1_6.last_capacity.dissect(buffer, index, packet, parent)

  -- Self Match Prevention Id: U
  index, self_match_prevention_id = bme_bmeequities_marketandorder_bmegate_v1_6.self_match_prevention_id.dissect(buffer, index, packet, parent)

  -- Automatic Order Filter Flag: C
  index, automatic_order_filter_flag = bme_bmeequities_marketandorder_bmegate_v1_6.automatic_order_filter_flag.dissect(buffer, index, packet, parent)

  -- Received Dept Id: C
  index, received_dept_id = bme_bmeequities_marketandorder_bmegate_v1_6.received_dept_id.dissect(buffer, index, packet, parent)

  -- Persistence: C
  index, persistence = bme_bmeequities_marketandorder_bmegate_v1_6.persistence.dissect(buffer, index, packet, parent)

  -- Account Type: C
  index, account_type = bme_bmeequities_marketandorder_bmegate_v1_6.account_type.dissect(buffer, index, packet, parent)

  -- Self Match Prevention Type: C
  index, self_match_prevention_type = bme_bmeequities_marketandorder_bmegate_v1_6.self_match_prevention_type.dissect(buffer, index, packet, parent)

  -- Member: C
  index, member = bme_bmeequities_marketandorder_bmegate_v1_6.member.dissect(buffer, index, packet, parent)

  -- Trader: C
  index, trader = bme_bmeequities_marketandorder_bmegate_v1_6.trader.dissect(buffer, index, packet, parent)

  -- Sub Member: C
  index, sub_member = bme_bmeequities_marketandorder_bmegate_v1_6.sub_member.dissect(buffer, index, packet, parent)

  -- Cross Id: U
  index, cross_id = bme_bmeequities_marketandorder_bmegate_v1_6.cross_id.dissect(buffer, index, packet, parent)

  -- Bolsa Code: C
  index, bolsa_code = bme_bmeequities_marketandorder_bmegate_v1_6.bolsa_code.dissect(buffer, index, packet, parent)

  -- Csdbic: C
  index, csdbic = bme_bmeequities_marketandorder_bmegate_v1_6.csdbic.dissect(buffer, index, packet, parent)

  -- Participant: C
  index, participant = bme_bmeequities_marketandorder_bmegate_v1_6.participant.dissect(buffer, index, packet, parent)

  -- Cta Liq: C
  index, cta_liq = bme_bmeequities_marketandorder_bmegate_v1_6.cta_liq.dissect(buffer, index, packet, parent)

  -- Ccv: C
  index, ccv = bme_bmeequities_marketandorder_bmegate_v1_6.ccv.dissect(buffer, index, packet, parent)

  -- Order Security Code: U
  index, order_security_code = bme_bmeequities_marketandorder_bmegate_v1_6.order_security_code.dissect(buffer, index, packet, parent)

  -- External Member: C
  index, external_member = bme_bmeequities_marketandorder_bmegate_v1_6.external_member.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Trade Amendment Or Cancellation 1 Leg Buy Private Information Message
bme_bmeequities_marketandorder_bmegate_v1_6.trade_trade_amendment_or_cancellation_1_leg_buy_private_information_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.trade_trade_amendment_or_cancellation_1_leg_buy_private_information_message, buffer(offset, 0))
    local index = bme_bmeequities_marketandorder_bmegate_v1_6.trade_trade_amendment_or_cancellation_1_leg_buy_private_information_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bme_bmeequities_marketandorder_bmegate_v1_6.trade_trade_amendment_or_cancellation_1_leg_buy_private_information_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bme_bmeequities_marketandorder_bmegate_v1_6.trade_trade_amendment_or_cancellation_1_leg_buy_private_information_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Execution Private Information 2 Legs Message: Sent by the server to inform about a trade where
-- two orders of the user are involved both as Buyer and Seller

bme_bmeequities_marketandorder_bmegate_v1_6.execution_private_information_2_legs_message = {}

-- Size: Execution Private Information 2 Legs Message
bme_bmeequities_marketandorder_bmegate_v1_6.execution_private_information_2_legs_message.size =
  bme_bmeequities_marketandorder_bmegate_v1_6.sequence_number.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.security_code.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.transaction_date_and_time.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.market_segment_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.trading_session_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.trd_match_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.trade_type.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.last_px.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.last_qty.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.gross_trade_amt.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.designation.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.market_mechanism.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.algo_flag.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.buyer_bolsa_code.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.settl_date.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.transaction_category.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.secondary_order_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.entry_date.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.priority.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.price.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.display_qty.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.order_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.secondary_exec_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.order_qty.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.ord_status.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.ccp_code.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.aggressor_indicator.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.request_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.client_data_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.secondary_order_id_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.entry_date_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.priority_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.price_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.display_qty_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.order_id_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.secondary_exec_id_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.order_qty_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.ord_status_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.ccp_code_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.aggressor_indicator_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.request_id_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.client_data_id_2.size

-- Display: Execution Private Information 2 Legs Message
bme_bmeequities_marketandorder_bmegate_v1_6.execution_private_information_2_legs_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Execution Private Information 2 Legs Message
bme_bmeequities_marketandorder_bmegate_v1_6.execution_private_information_2_legs_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number: U
  index, sequence_number = bme_bmeequities_marketandorder_bmegate_v1_6.sequence_number.dissect(buffer, index, packet, parent)

  -- Security Code: U
  index, security_code = bme_bmeequities_marketandorder_bmegate_v1_6.security_code.dissect(buffer, index, packet, parent)

  -- Transaction Date And Time: T
  index, transaction_date_and_time = bme_bmeequities_marketandorder_bmegate_v1_6.transaction_date_and_time.dissect(buffer, index, packet, parent)

  -- Market Segment Id: C
  index, market_segment_id = bme_bmeequities_marketandorder_bmegate_v1_6.market_segment_id.dissect(buffer, index, packet, parent)

  -- Trading Session Id: U
  index, trading_session_id = bme_bmeequities_marketandorder_bmegate_v1_6.trading_session_id.dissect(buffer, index, packet, parent)

  -- Trd Match Id: U
  index, trd_match_id = bme_bmeequities_marketandorder_bmegate_v1_6.trd_match_id.dissect(buffer, index, packet, parent)

  -- Trade Type: C
  index, trade_type = bme_bmeequities_marketandorder_bmegate_v1_6.trade_type.dissect(buffer, index, packet, parent)

  -- Last Px: P
  index, last_px = bme_bmeequities_marketandorder_bmegate_v1_6.last_px.dissect(buffer, index, packet, parent)

  -- Last Qty: Q
  index, last_qty = bme_bmeequities_marketandorder_bmegate_v1_6.last_qty.dissect(buffer, index, packet, parent)

  -- Gross Trade Amt: A
  index, gross_trade_amt = bme_bmeequities_marketandorder_bmegate_v1_6.gross_trade_amt.dissect(buffer, index, packet, parent)

  -- Designation: C
  index, designation = bme_bmeequities_marketandorder_bmegate_v1_6.designation.dissect(buffer, index, packet, parent)

  -- Market Mechanism: C
  index, market_mechanism = bme_bmeequities_marketandorder_bmegate_v1_6.market_mechanism.dissect(buffer, index, packet, parent)

  -- Algo Flag: F
  index, algo_flag = bme_bmeequities_marketandorder_bmegate_v1_6.algo_flag.dissect(buffer, index, packet, parent)

  -- Buyer Bolsa Code: C
  index, buyer_bolsa_code = bme_bmeequities_marketandorder_bmegate_v1_6.buyer_bolsa_code.dissect(buffer, index, packet, parent)

  -- Settl Date: D
  index, settl_date = bme_bmeequities_marketandorder_bmegate_v1_6.settl_date.dissect(buffer, index, packet, parent)

  -- Transaction Category: C
  index, transaction_category = bme_bmeequities_marketandorder_bmegate_v1_6.transaction_category.dissect(buffer, index, packet, parent)

  -- Secondary Order Id: U
  index, secondary_order_id = bme_bmeequities_marketandorder_bmegate_v1_6.secondary_order_id.dissect(buffer, index, packet, parent)

  -- Entry Date: D
  index, entry_date = bme_bmeequities_marketandorder_bmegate_v1_6.entry_date.dissect(buffer, index, packet, parent)

  -- Priority: U
  index, priority = bme_bmeequities_marketandorder_bmegate_v1_6.priority.dissect(buffer, index, packet, parent)

  -- Price: P
  index, price = bme_bmeequities_marketandorder_bmegate_v1_6.price.dissect(buffer, index, packet, parent)

  -- Display Qty: Q
  index, display_qty = bme_bmeequities_marketandorder_bmegate_v1_6.display_qty.dissect(buffer, index, packet, parent)

  -- Order Id: U
  index, order_id = bme_bmeequities_marketandorder_bmegate_v1_6.order_id.dissect(buffer, index, packet, parent)

  -- Secondary Exec Id: U
  index, secondary_exec_id = bme_bmeequities_marketandorder_bmegate_v1_6.secondary_exec_id.dissect(buffer, index, packet, parent)

  -- Order Qty: Q
  index, order_qty = bme_bmeequities_marketandorder_bmegate_v1_6.order_qty.dissect(buffer, index, packet, parent)

  -- Ord Status: C
  index, ord_status = bme_bmeequities_marketandorder_bmegate_v1_6.ord_status.dissect(buffer, index, packet, parent)

  -- Ccp Code: C
  index, ccp_code = bme_bmeequities_marketandorder_bmegate_v1_6.ccp_code.dissect(buffer, index, packet, parent)

  -- Aggressor Indicator: C
  index, aggressor_indicator = bme_bmeequities_marketandorder_bmegate_v1_6.aggressor_indicator.dissect(buffer, index, packet, parent)

  -- Request Id: U
  index, request_id = bme_bmeequities_marketandorder_bmegate_v1_6.request_id.dissect(buffer, index, packet, parent)

  -- Client Data Id: U
  index, client_data_id = bme_bmeequities_marketandorder_bmegate_v1_6.client_data_id.dissect(buffer, index, packet, parent)

  -- Secondary Order Id 2: U
  index, secondary_order_id_2 = bme_bmeequities_marketandorder_bmegate_v1_6.secondary_order_id_2.dissect(buffer, index, packet, parent)

  -- Entry Date 2: D
  index, entry_date_2 = bme_bmeequities_marketandorder_bmegate_v1_6.entry_date_2.dissect(buffer, index, packet, parent)

  -- Priority 2: U
  index, priority_2 = bme_bmeequities_marketandorder_bmegate_v1_6.priority_2.dissect(buffer, index, packet, parent)

  -- Price 2: P
  index, price_2 = bme_bmeequities_marketandorder_bmegate_v1_6.price_2.dissect(buffer, index, packet, parent)

  -- Display Qty 2: Q
  index, display_qty_2 = bme_bmeequities_marketandorder_bmegate_v1_6.display_qty_2.dissect(buffer, index, packet, parent)

  -- Order Id 2: U
  index, order_id_2 = bme_bmeequities_marketandorder_bmegate_v1_6.order_id_2.dissect(buffer, index, packet, parent)

  -- Secondary Exec Id 2: U
  index, secondary_exec_id_2 = bme_bmeequities_marketandorder_bmegate_v1_6.secondary_exec_id_2.dissect(buffer, index, packet, parent)

  -- Order Qty 2: Q
  index, order_qty_2 = bme_bmeequities_marketandorder_bmegate_v1_6.order_qty_2.dissect(buffer, index, packet, parent)

  -- Ord Status 2: C
  index, ord_status_2 = bme_bmeequities_marketandorder_bmegate_v1_6.ord_status_2.dissect(buffer, index, packet, parent)

  -- Ccp Code 2: C
  index, ccp_code_2 = bme_bmeequities_marketandorder_bmegate_v1_6.ccp_code_2.dissect(buffer, index, packet, parent)

  -- Aggressor Indicator 2: C
  index, aggressor_indicator_2 = bme_bmeequities_marketandorder_bmegate_v1_6.aggressor_indicator_2.dissect(buffer, index, packet, parent)

  -- Request Id 2: U
  index, request_id_2 = bme_bmeequities_marketandorder_bmegate_v1_6.request_id_2.dissect(buffer, index, packet, parent)

  -- Client Data Id 2: U
  index, client_data_id_2 = bme_bmeequities_marketandorder_bmegate_v1_6.client_data_id_2.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Execution Private Information 2 Legs Message
bme_bmeequities_marketandorder_bmegate_v1_6.execution_private_information_2_legs_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.execution_private_information_2_legs_message, buffer(offset, 0))
    local index = bme_bmeequities_marketandorder_bmegate_v1_6.execution_private_information_2_legs_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bme_bmeequities_marketandorder_bmegate_v1_6.execution_private_information_2_legs_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bme_bmeequities_marketandorder_bmegate_v1_6.execution_private_information_2_legs_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Business Message Reject Message: It may be sent by the server to inform about the rejection of a
-- supported message that is syntactically correct in an unsupported situation

bme_bmeequities_marketandorder_bmegate_v1_6.business_message_reject_message = {}

-- Size: Business Message Reject Message
bme_bmeequities_marketandorder_bmegate_v1_6.business_message_reject_message.size =
  bme_bmeequities_marketandorder_bmegate_v1_6.sequence_number.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.transaction_date_and_time.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.ref_msg_type.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.business_reject_reason.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.text_c_65.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.request_id.size

-- Display: Business Message Reject Message
bme_bmeequities_marketandorder_bmegate_v1_6.business_message_reject_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Business Message Reject Message
bme_bmeequities_marketandorder_bmegate_v1_6.business_message_reject_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number: U
  index, sequence_number = bme_bmeequities_marketandorder_bmegate_v1_6.sequence_number.dissect(buffer, index, packet, parent)

  -- Transaction Date And Time: T
  index, transaction_date_and_time = bme_bmeequities_marketandorder_bmegate_v1_6.transaction_date_and_time.dissect(buffer, index, packet, parent)

  -- Ref Msg Type: U
  index, ref_msg_type = bme_bmeequities_marketandorder_bmegate_v1_6.ref_msg_type.dissect(buffer, index, packet, parent)

  -- Business Reject Reason: U
  index, business_reject_reason = bme_bmeequities_marketandorder_bmegate_v1_6.business_reject_reason.dissect(buffer, index, packet, parent)

  -- Text C 65: C
  index, text_c_65 = bme_bmeequities_marketandorder_bmegate_v1_6.text_c_65.dissect(buffer, index, packet, parent)

  -- Request Id: U
  index, request_id = bme_bmeequities_marketandorder_bmegate_v1_6.request_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Business Message Reject Message
bme_bmeequities_marketandorder_bmegate_v1_6.business_message_reject_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.business_message_reject_message, buffer(offset, 0))
    local index = bme_bmeequities_marketandorder_bmegate_v1_6.business_message_reject_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bme_bmeequities_marketandorder_bmegate_v1_6.business_message_reject_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bme_bmeequities_marketandorder_bmegate_v1_6.business_message_reject_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Mass Orderquote Cancellation Reject Message: Message reporting the rejection of a mass order
-- cancellation request. More than one message may be sent for a single RequestID

bme_bmeequities_marketandorder_bmegate_v1_6.mass_orderquote_cancellation_reject_message = {}

-- Size: Mass Orderquote Cancellation Reject Message
bme_bmeequities_marketandorder_bmegate_v1_6.mass_orderquote_cancellation_reject_message.size =
  bme_bmeequities_marketandorder_bmegate_v1_6.sequence_number.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.transaction_date_and_time.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.trading_unit.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.mass_cancel_reject_reason.size

-- Display: Mass Orderquote Cancellation Reject Message
bme_bmeequities_marketandorder_bmegate_v1_6.mass_orderquote_cancellation_reject_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mass Orderquote Cancellation Reject Message
bme_bmeequities_marketandorder_bmegate_v1_6.mass_orderquote_cancellation_reject_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number: U
  index, sequence_number = bme_bmeequities_marketandorder_bmegate_v1_6.sequence_number.dissect(buffer, index, packet, parent)

  -- Transaction Date And Time: T
  index, transaction_date_and_time = bme_bmeequities_marketandorder_bmegate_v1_6.transaction_date_and_time.dissect(buffer, index, packet, parent)

  -- Trading Unit: U
  index, trading_unit = bme_bmeequities_marketandorder_bmegate_v1_6.trading_unit.dissect(buffer, index, packet, parent)

  -- Mass Cancel Reject Reason: C
  index, mass_cancel_reject_reason = bme_bmeequities_marketandorder_bmegate_v1_6.mass_cancel_reject_reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mass Orderquote Cancellation Reject Message
bme_bmeequities_marketandorder_bmegate_v1_6.mass_orderquote_cancellation_reject_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.mass_orderquote_cancellation_reject_message, buffer(offset, 0))
    local index = bme_bmeequities_marketandorder_bmegate_v1_6.mass_orderquote_cancellation_reject_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bme_bmeequities_marketandorder_bmegate_v1_6.mass_orderquote_cancellation_reject_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bme_bmeequities_marketandorder_bmegate_v1_6.mass_orderquote_cancellation_reject_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Mass Orderquote Cancellation Completion Message: Message reporting the completion of a valid mass
-- order cancellation request. More than one message may be sent for a single RequestID

bme_bmeequities_marketandorder_bmegate_v1_6.mass_orderquote_cancellation_completion_message = {}

-- Size: Mass Orderquote Cancellation Completion Message
bme_bmeequities_marketandorder_bmegate_v1_6.mass_orderquote_cancellation_completion_message.size =
  bme_bmeequities_marketandorder_bmegate_v1_6.sequence_number.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.transaction_date_and_time.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.trading_unit.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.order_or_quote_cancel.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.request_id.size

-- Display: Mass Orderquote Cancellation Completion Message
bme_bmeequities_marketandorder_bmegate_v1_6.mass_orderquote_cancellation_completion_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mass Orderquote Cancellation Completion Message
bme_bmeequities_marketandorder_bmegate_v1_6.mass_orderquote_cancellation_completion_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number: U
  index, sequence_number = bme_bmeequities_marketandorder_bmegate_v1_6.sequence_number.dissect(buffer, index, packet, parent)

  -- Transaction Date And Time: T
  index, transaction_date_and_time = bme_bmeequities_marketandorder_bmegate_v1_6.transaction_date_and_time.dissect(buffer, index, packet, parent)

  -- Trading Unit: U
  index, trading_unit = bme_bmeequities_marketandorder_bmegate_v1_6.trading_unit.dissect(buffer, index, packet, parent)

  -- Order Or Quote Cancel: C
  index, order_or_quote_cancel = bme_bmeequities_marketandorder_bmegate_v1_6.order_or_quote_cancel.dissect(buffer, index, packet, parent)

  -- Request Id: U
  index, request_id = bme_bmeequities_marketandorder_bmegate_v1_6.request_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mass Orderquote Cancellation Completion Message
bme_bmeequities_marketandorder_bmegate_v1_6.mass_orderquote_cancellation_completion_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.mass_orderquote_cancellation_completion_message, buffer(offset, 0))
    local index = bme_bmeequities_marketandorder_bmegate_v1_6.mass_orderquote_cancellation_completion_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bme_bmeequities_marketandorder_bmegate_v1_6.mass_orderquote_cancellation_completion_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bme_bmeequities_marketandorder_bmegate_v1_6.mass_orderquote_cancellation_completion_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Cancel Reject Message: Sent by the server to inform about the rejection of a Simple order
-- modification (MsgType = 0x47) or an Order cancellation request (MsgType = 0x46)

bme_bmeequities_marketandorder_bmegate_v1_6.order_cancel_reject_message = {}

-- Size: Order Cancel Reject Message
bme_bmeequities_marketandorder_bmegate_v1_6.order_cancel_reject_message.size =
  bme_bmeequities_marketandorder_bmegate_v1_6.sequence_number.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.transaction_date_and_time.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.order_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.ord_status.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.cxl_rej_response_to.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.cxl_rej_reason.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.request_id.size

-- Display: Order Cancel Reject Message
bme_bmeequities_marketandorder_bmegate_v1_6.order_cancel_reject_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Cancel Reject Message
bme_bmeequities_marketandorder_bmegate_v1_6.order_cancel_reject_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number: U
  index, sequence_number = bme_bmeequities_marketandorder_bmegate_v1_6.sequence_number.dissect(buffer, index, packet, parent)

  -- Transaction Date And Time: T
  index, transaction_date_and_time = bme_bmeequities_marketandorder_bmegate_v1_6.transaction_date_and_time.dissect(buffer, index, packet, parent)

  -- Order Id: U
  index, order_id = bme_bmeequities_marketandorder_bmegate_v1_6.order_id.dissect(buffer, index, packet, parent)

  -- Ord Status: C
  index, ord_status = bme_bmeequities_marketandorder_bmegate_v1_6.ord_status.dissect(buffer, index, packet, parent)

  -- Cxl Rej Response To: C
  index, cxl_rej_response_to = bme_bmeequities_marketandorder_bmegate_v1_6.cxl_rej_response_to.dissect(buffer, index, packet, parent)

  -- Cxl Rej Reason: C
  index, cxl_rej_reason = bme_bmeequities_marketandorder_bmegate_v1_6.cxl_rej_reason.dissect(buffer, index, packet, parent)

  -- Request Id: U
  index, request_id = bme_bmeequities_marketandorder_bmegate_v1_6.request_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Cancel Reject Message
bme_bmeequities_marketandorder_bmegate_v1_6.order_cancel_reject_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.order_cancel_reject_message, buffer(offset, 0))
    local index = bme_bmeequities_marketandorder_bmegate_v1_6.order_cancel_reject_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bme_bmeequities_marketandorder_bmegate_v1_6.order_cancel_reject_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bme_bmeequities_marketandorder_bmegate_v1_6.order_cancel_reject_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Quote Status Message: Sent by the server to inform about the status of a Quote

bme_bmeequities_marketandorder_bmegate_v1_6.quote_status_message = {}

-- Size: Quote Status Message
bme_bmeequities_marketandorder_bmegate_v1_6.quote_status_message.size =
  bme_bmeequities_marketandorder_bmegate_v1_6.sequence_number.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.security_code.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.transaction_date_and_time.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.secondary_order_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.secondary_order_id_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.priority.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.price.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.display_qty.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.priority_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.price_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.display_qty_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.order_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.secondary_exec_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.order_qty.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.ord_status.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.ord_rej_reason.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.exec_type.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.order_id_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.secondary_exec_id_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.order_qty_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.ord_status_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.ord_rej_reason_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.exec_type_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.request_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.client_data_id.size

-- Display: Quote Status Message
bme_bmeequities_marketandorder_bmegate_v1_6.quote_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Quote Status Message
bme_bmeequities_marketandorder_bmegate_v1_6.quote_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number: U
  index, sequence_number = bme_bmeequities_marketandorder_bmegate_v1_6.sequence_number.dissect(buffer, index, packet, parent)

  -- Security Code: U
  index, security_code = bme_bmeequities_marketandorder_bmegate_v1_6.security_code.dissect(buffer, index, packet, parent)

  -- Transaction Date And Time: T
  index, transaction_date_and_time = bme_bmeequities_marketandorder_bmegate_v1_6.transaction_date_and_time.dissect(buffer, index, packet, parent)

  -- Secondary Order Id: U
  index, secondary_order_id = bme_bmeequities_marketandorder_bmegate_v1_6.secondary_order_id.dissect(buffer, index, packet, parent)

  -- Secondary Order Id 2: U
  index, secondary_order_id_2 = bme_bmeequities_marketandorder_bmegate_v1_6.secondary_order_id_2.dissect(buffer, index, packet, parent)

  -- Priority: U
  index, priority = bme_bmeequities_marketandorder_bmegate_v1_6.priority.dissect(buffer, index, packet, parent)

  -- Price: P
  index, price = bme_bmeequities_marketandorder_bmegate_v1_6.price.dissect(buffer, index, packet, parent)

  -- Display Qty: Q
  index, display_qty = bme_bmeequities_marketandorder_bmegate_v1_6.display_qty.dissect(buffer, index, packet, parent)

  -- Priority 2: U
  index, priority_2 = bme_bmeequities_marketandorder_bmegate_v1_6.priority_2.dissect(buffer, index, packet, parent)

  -- Price 2: P
  index, price_2 = bme_bmeequities_marketandorder_bmegate_v1_6.price_2.dissect(buffer, index, packet, parent)

  -- Display Qty 2: Q
  index, display_qty_2 = bme_bmeequities_marketandorder_bmegate_v1_6.display_qty_2.dissect(buffer, index, packet, parent)

  -- Order Id: U
  index, order_id = bme_bmeequities_marketandorder_bmegate_v1_6.order_id.dissect(buffer, index, packet, parent)

  -- Secondary Exec Id: U
  index, secondary_exec_id = bme_bmeequities_marketandorder_bmegate_v1_6.secondary_exec_id.dissect(buffer, index, packet, parent)

  -- Order Qty: Q
  index, order_qty = bme_bmeequities_marketandorder_bmegate_v1_6.order_qty.dissect(buffer, index, packet, parent)

  -- Ord Status: C
  index, ord_status = bme_bmeequities_marketandorder_bmegate_v1_6.ord_status.dissect(buffer, index, packet, parent)

  -- Ord Rej Reason: C
  index, ord_rej_reason = bme_bmeequities_marketandorder_bmegate_v1_6.ord_rej_reason.dissect(buffer, index, packet, parent)

  -- Exec Type: C
  index, exec_type = bme_bmeequities_marketandorder_bmegate_v1_6.exec_type.dissect(buffer, index, packet, parent)

  -- Order Id 2: U
  index, order_id_2 = bme_bmeequities_marketandorder_bmegate_v1_6.order_id_2.dissect(buffer, index, packet, parent)

  -- Secondary Exec Id 2: U
  index, secondary_exec_id_2 = bme_bmeequities_marketandorder_bmegate_v1_6.secondary_exec_id_2.dissect(buffer, index, packet, parent)

  -- Order Qty 2: Q
  index, order_qty_2 = bme_bmeequities_marketandorder_bmegate_v1_6.order_qty_2.dissect(buffer, index, packet, parent)

  -- Ord Status 2: C
  index, ord_status_2 = bme_bmeequities_marketandorder_bmegate_v1_6.ord_status_2.dissect(buffer, index, packet, parent)

  -- Ord Rej Reason 2: C
  index, ord_rej_reason_2 = bme_bmeequities_marketandorder_bmegate_v1_6.ord_rej_reason_2.dissect(buffer, index, packet, parent)

  -- Exec Type 2: C
  index, exec_type_2 = bme_bmeequities_marketandorder_bmegate_v1_6.exec_type_2.dissect(buffer, index, packet, parent)

  -- Request Id: U
  index, request_id = bme_bmeequities_marketandorder_bmegate_v1_6.request_id.dissect(buffer, index, packet, parent)

  -- Client Data Id: U
  index, client_data_id = bme_bmeequities_marketandorder_bmegate_v1_6.client_data_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Quote Status Message
bme_bmeequities_marketandorder_bmegate_v1_6.quote_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.quote_status_message, buffer(offset, 0))
    local index = bme_bmeequities_marketandorder_bmegate_v1_6.quote_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bme_bmeequities_marketandorder_bmegate_v1_6.quote_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bme_bmeequities_marketandorder_bmegate_v1_6.quote_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Simple Order Status Message: Sent by the server to inform about the order status. Please note
-- that the first fields of this message are the same as the ones for Order Market Pre- Transparency
-- Information (Msg Type = 0x03) (see section 5.4.12)

bme_bmeequities_marketandorder_bmegate_v1_6.simple_order_status_message = {}

-- Size: Simple Order Status Message
bme_bmeequities_marketandorder_bmegate_v1_6.simple_order_status_message.size =
  bme_bmeequities_marketandorder_bmegate_v1_6.sequence_number.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.security_code.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.transaction_date_and_time.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.secondary_order_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.entry_date.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.side.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.priority.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.price.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.display_qty.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.order_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.secondary_exec_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.order_qty.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.ord_status.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.ord_rej_reason.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.exec_type.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.request_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.client_data_id.size

-- Display: Simple Order Status Message
bme_bmeequities_marketandorder_bmegate_v1_6.simple_order_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Simple Order Status Message
bme_bmeequities_marketandorder_bmegate_v1_6.simple_order_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number: U
  index, sequence_number = bme_bmeequities_marketandorder_bmegate_v1_6.sequence_number.dissect(buffer, index, packet, parent)

  -- Security Code: U
  index, security_code = bme_bmeequities_marketandorder_bmegate_v1_6.security_code.dissect(buffer, index, packet, parent)

  -- Transaction Date And Time: T
  index, transaction_date_and_time = bme_bmeequities_marketandorder_bmegate_v1_6.transaction_date_and_time.dissect(buffer, index, packet, parent)

  -- Secondary Order Id: U
  index, secondary_order_id = bme_bmeequities_marketandorder_bmegate_v1_6.secondary_order_id.dissect(buffer, index, packet, parent)

  -- Entry Date: D
  index, entry_date = bme_bmeequities_marketandorder_bmegate_v1_6.entry_date.dissect(buffer, index, packet, parent)

  -- Side: C
  index, side = bme_bmeequities_marketandorder_bmegate_v1_6.side.dissect(buffer, index, packet, parent)

  -- Priority: U
  index, priority = bme_bmeequities_marketandorder_bmegate_v1_6.priority.dissect(buffer, index, packet, parent)

  -- Price: P
  index, price = bme_bmeequities_marketandorder_bmegate_v1_6.price.dissect(buffer, index, packet, parent)

  -- Display Qty: Q
  index, display_qty = bme_bmeequities_marketandorder_bmegate_v1_6.display_qty.dissect(buffer, index, packet, parent)

  -- Order Id: U
  index, order_id = bme_bmeequities_marketandorder_bmegate_v1_6.order_id.dissect(buffer, index, packet, parent)

  -- Secondary Exec Id: U
  index, secondary_exec_id = bme_bmeequities_marketandorder_bmegate_v1_6.secondary_exec_id.dissect(buffer, index, packet, parent)

  -- Order Qty: Q
  index, order_qty = bme_bmeequities_marketandorder_bmegate_v1_6.order_qty.dissect(buffer, index, packet, parent)

  -- Ord Status: C
  index, ord_status = bme_bmeequities_marketandorder_bmegate_v1_6.ord_status.dissect(buffer, index, packet, parent)

  -- Ord Rej Reason: C
  index, ord_rej_reason = bme_bmeequities_marketandorder_bmegate_v1_6.ord_rej_reason.dissect(buffer, index, packet, parent)

  -- Exec Type: C
  index, exec_type = bme_bmeequities_marketandorder_bmegate_v1_6.exec_type.dissect(buffer, index, packet, parent)

  -- Request Id: U
  index, request_id = bme_bmeequities_marketandorder_bmegate_v1_6.request_id.dissect(buffer, index, packet, parent)

  -- Client Data Id: U
  index, client_data_id = bme_bmeequities_marketandorder_bmegate_v1_6.client_data_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Simple Order Status Message
bme_bmeequities_marketandorder_bmegate_v1_6.simple_order_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.simple_order_status_message, buffer(offset, 0))
    local index = bme_bmeequities_marketandorder_bmegate_v1_6.simple_order_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bme_bmeequities_marketandorder_bmegate_v1_6.simple_order_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bme_bmeequities_marketandorder_bmegate_v1_6.simple_order_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order And Quote Client Data Parameters Ack Nack Message: Sent by the server to confirm an Order
-- and Quote Client Data Parameters message

bme_bmeequities_marketandorder_bmegate_v1_6.order_and_quote_client_data_parameters_ack_nack_message = {}

-- Size: Order And Quote Client Data Parameters Ack Nack Message
bme_bmeequities_marketandorder_bmegate_v1_6.order_and_quote_client_data_parameters_ack_nack_message.size =
  bme_bmeequities_marketandorder_bmegate_v1_6.sequence_number.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.request_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.status.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.client_data_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.algorithmic_trade_indicator.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.client_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.account_bolsa.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.account.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.dea_flag.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.decisor_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.executor_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.liquidity_provision_activity.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.give_in_member.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.firm_mnemonic.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.alloc_text.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.last_capacity.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.self_match_prevention_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.automatic_order_filter_flag.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.received_dept_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.persistence.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.account_type.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.self_match_prevention_type.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.client_data_reference.size

-- Display: Order And Quote Client Data Parameters Ack Nack Message
bme_bmeequities_marketandorder_bmegate_v1_6.order_and_quote_client_data_parameters_ack_nack_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order And Quote Client Data Parameters Ack Nack Message
bme_bmeequities_marketandorder_bmegate_v1_6.order_and_quote_client_data_parameters_ack_nack_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number: U
  index, sequence_number = bme_bmeequities_marketandorder_bmegate_v1_6.sequence_number.dissect(buffer, index, packet, parent)

  -- Request Id: U
  index, request_id = bme_bmeequities_marketandorder_bmegate_v1_6.request_id.dissect(buffer, index, packet, parent)

  -- Status: F
  index, status = bme_bmeequities_marketandorder_bmegate_v1_6.status.dissect(buffer, index, packet, parent)

  -- Client Data Id: U
  index, client_data_id = bme_bmeequities_marketandorder_bmegate_v1_6.client_data_id.dissect(buffer, index, packet, parent)

  -- Algorithmic Trade Indicator: F
  index, algorithmic_trade_indicator = bme_bmeequities_marketandorder_bmegate_v1_6.algorithmic_trade_indicator.dissect(buffer, index, packet, parent)

  -- Client Id: U
  index, client_id = bme_bmeequities_marketandorder_bmegate_v1_6.client_id.dissect(buffer, index, packet, parent)

  -- Account Bolsa: C
  index, account_bolsa = bme_bmeequities_marketandorder_bmegate_v1_6.account_bolsa.dissect(buffer, index, packet, parent)

  -- Account: C
  index, account = bme_bmeequities_marketandorder_bmegate_v1_6.account.dissect(buffer, index, packet, parent)

  -- Dea Flag: F
  index, dea_flag = bme_bmeequities_marketandorder_bmegate_v1_6.dea_flag.dissect(buffer, index, packet, parent)

  -- Decisor Id: U
  index, decisor_id = bme_bmeequities_marketandorder_bmegate_v1_6.decisor_id.dissect(buffer, index, packet, parent)

  -- Executor Id: U
  index, executor_id = bme_bmeequities_marketandorder_bmegate_v1_6.executor_id.dissect(buffer, index, packet, parent)

  -- Liquidity Provision Activity: F
  index, liquidity_provision_activity = bme_bmeequities_marketandorder_bmegate_v1_6.liquidity_provision_activity.dissect(buffer, index, packet, parent)

  -- Give In Member: C
  index, give_in_member = bme_bmeequities_marketandorder_bmegate_v1_6.give_in_member.dissect(buffer, index, packet, parent)

  -- Firm Mnemonic: C
  index, firm_mnemonic = bme_bmeequities_marketandorder_bmegate_v1_6.firm_mnemonic.dissect(buffer, index, packet, parent)

  -- Alloc Text: C
  index, alloc_text = bme_bmeequities_marketandorder_bmegate_v1_6.alloc_text.dissect(buffer, index, packet, parent)

  -- Last Capacity: C
  index, last_capacity = bme_bmeequities_marketandorder_bmegate_v1_6.last_capacity.dissect(buffer, index, packet, parent)

  -- Self Match Prevention Id: U
  index, self_match_prevention_id = bme_bmeequities_marketandorder_bmegate_v1_6.self_match_prevention_id.dissect(buffer, index, packet, parent)

  -- Automatic Order Filter Flag: C
  index, automatic_order_filter_flag = bme_bmeequities_marketandorder_bmegate_v1_6.automatic_order_filter_flag.dissect(buffer, index, packet, parent)

  -- Received Dept Id: C
  index, received_dept_id = bme_bmeequities_marketandorder_bmegate_v1_6.received_dept_id.dissect(buffer, index, packet, parent)

  -- Persistence: C
  index, persistence = bme_bmeequities_marketandorder_bmegate_v1_6.persistence.dissect(buffer, index, packet, parent)

  -- Account Type: C
  index, account_type = bme_bmeequities_marketandorder_bmegate_v1_6.account_type.dissect(buffer, index, packet, parent)

  -- Self Match Prevention Type: C
  index, self_match_prevention_type = bme_bmeequities_marketandorder_bmegate_v1_6.self_match_prevention_type.dissect(buffer, index, packet, parent)

  -- Client Data Reference: C
  index, client_data_reference = bme_bmeequities_marketandorder_bmegate_v1_6.client_data_reference.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order And Quote Client Data Parameters Ack Nack Message
bme_bmeequities_marketandorder_bmegate_v1_6.order_and_quote_client_data_parameters_ack_nack_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.order_and_quote_client_data_parameters_ack_nack_message, buffer(offset, 0))
    local index = bme_bmeequities_marketandorder_bmegate_v1_6.order_and_quote_client_data_parameters_ack_nack_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bme_bmeequities_marketandorder_bmegate_v1_6.order_and_quote_client_data_parameters_ack_nack_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bme_bmeequities_marketandorder_bmegate_v1_6.order_and_quote_client_data_parameters_ack_nack_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Mass Orderquote Cancellation Message: Message sent by the client to request the cancellation of
-- multiple orders and or quotes, based on the specified selection criteria

bme_bmeequities_marketandorder_bmegate_v1_6.mass_orderquote_cancellation_message = {}

-- Size: Mass Orderquote Cancellation Message
bme_bmeequities_marketandorder_bmegate_v1_6.mass_orderquote_cancellation_message.size =
  bme_bmeequities_marketandorder_bmegate_v1_6.request_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.security_code.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.side.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.issuer.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.account_bolsa.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.order_or_quote_cancel.size

-- Display: Mass Orderquote Cancellation Message
bme_bmeequities_marketandorder_bmegate_v1_6.mass_orderquote_cancellation_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mass Orderquote Cancellation Message
bme_bmeequities_marketandorder_bmegate_v1_6.mass_orderquote_cancellation_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Request Id: U
  index, request_id = bme_bmeequities_marketandorder_bmegate_v1_6.request_id.dissect(buffer, index, packet, parent)

  -- Security Code: U
  index, security_code = bme_bmeequities_marketandorder_bmegate_v1_6.security_code.dissect(buffer, index, packet, parent)

  -- Side: C
  index, side = bme_bmeequities_marketandorder_bmegate_v1_6.side.dissect(buffer, index, packet, parent)

  -- Issuer: C
  index, issuer = bme_bmeequities_marketandorder_bmegate_v1_6.issuer.dissect(buffer, index, packet, parent)

  -- Account Bolsa: C
  index, account_bolsa = bme_bmeequities_marketandorder_bmegate_v1_6.account_bolsa.dissect(buffer, index, packet, parent)

  -- Order Or Quote Cancel: C
  index, order_or_quote_cancel = bme_bmeequities_marketandorder_bmegate_v1_6.order_or_quote_cancel.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mass Orderquote Cancellation Message
bme_bmeequities_marketandorder_bmegate_v1_6.mass_orderquote_cancellation_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.mass_orderquote_cancellation_message, buffer(offset, 0))
    local index = bme_bmeequities_marketandorder_bmegate_v1_6.mass_orderquote_cancellation_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bme_bmeequities_marketandorder_bmegate_v1_6.mass_orderquote_cancellation_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bme_bmeequities_marketandorder_bmegate_v1_6.mass_orderquote_cancellation_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Quote Cancellation Request Message: Message sent by the client to cancel a quote

bme_bmeequities_marketandorder_bmegate_v1_6.quote_cancellation_request_message = {}

-- Size: Quote Cancellation Request Message
bme_bmeequities_marketandorder_bmegate_v1_6.quote_cancellation_request_message.size =
  bme_bmeequities_marketandorder_bmegate_v1_6.request_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.security_code.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.client_data_id.size

-- Display: Quote Cancellation Request Message
bme_bmeequities_marketandorder_bmegate_v1_6.quote_cancellation_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Quote Cancellation Request Message
bme_bmeequities_marketandorder_bmegate_v1_6.quote_cancellation_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Request Id: U
  index, request_id = bme_bmeequities_marketandorder_bmegate_v1_6.request_id.dissect(buffer, index, packet, parent)

  -- Security Code: U
  index, security_code = bme_bmeequities_marketandorder_bmegate_v1_6.security_code.dissect(buffer, index, packet, parent)

  -- Client Data Id: U
  index, client_data_id = bme_bmeequities_marketandorder_bmegate_v1_6.client_data_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Quote Cancellation Request Message
bme_bmeequities_marketandorder_bmegate_v1_6.quote_cancellation_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.quote_cancellation_request_message, buffer(offset, 0))
    local index = bme_bmeequities_marketandorder_bmegate_v1_6.quote_cancellation_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bme_bmeequities_marketandorder_bmegate_v1_6.quote_cancellation_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bme_bmeequities_marketandorder_bmegate_v1_6.quote_cancellation_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Quote Modification Request Message: Message sent by the client to modify a quote. Field
-- ClientDataID is required in RF to identify a quote

bme_bmeequities_marketandorder_bmegate_v1_6.quote_modification_request_message = {}

-- Size: Quote Modification Request Message
bme_bmeequities_marketandorder_bmegate_v1_6.quote_modification_request_message.size =
  bme_bmeequities_marketandorder_bmegate_v1_6.request_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.security_code.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.client_data_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.bid_px_1.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.ask_px_1.size

-- Display: Quote Modification Request Message
bme_bmeequities_marketandorder_bmegate_v1_6.quote_modification_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Quote Modification Request Message
bme_bmeequities_marketandorder_bmegate_v1_6.quote_modification_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Request Id: U
  index, request_id = bme_bmeequities_marketandorder_bmegate_v1_6.request_id.dissect(buffer, index, packet, parent)

  -- Security Code: U
  index, security_code = bme_bmeequities_marketandorder_bmegate_v1_6.security_code.dissect(buffer, index, packet, parent)

  -- Client Data Id: U
  index, client_data_id = bme_bmeequities_marketandorder_bmegate_v1_6.client_data_id.dissect(buffer, index, packet, parent)

  -- Bid Px 1: P
  index, bid_px_1 = bme_bmeequities_marketandorder_bmegate_v1_6.bid_px_1.dissect(buffer, index, packet, parent)

  -- Ask Px 1: P
  index, ask_px_1 = bme_bmeequities_marketandorder_bmegate_v1_6.ask_px_1.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Quote Modification Request Message
bme_bmeequities_marketandorder_bmegate_v1_6.quote_modification_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.quote_modification_request_message, buffer(offset, 0))
    local index = bme_bmeequities_marketandorder_bmegate_v1_6.quote_modification_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bme_bmeequities_marketandorder_bmegate_v1_6.quote_modification_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bme_bmeequities_marketandorder_bmegate_v1_6.quote_modification_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- New Quote Message: Message sent by the client application to create a new quote. A new quote by
-- the same user on the same SecurityCode and with the same ClientDataID cancels the previous one

bme_bmeequities_marketandorder_bmegate_v1_6.new_quote_message = {}

-- Size: New Quote Message
bme_bmeequities_marketandorder_bmegate_v1_6.new_quote_message.size =
  bme_bmeequities_marketandorder_bmegate_v1_6.request_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.security_code.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.client_data_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.bid_size_1.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.bid_px_1.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.ask_size_1.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.ask_px_1.size

-- Display: New Quote Message
bme_bmeequities_marketandorder_bmegate_v1_6.new_quote_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: New Quote Message
bme_bmeequities_marketandorder_bmegate_v1_6.new_quote_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Request Id: U
  index, request_id = bme_bmeequities_marketandorder_bmegate_v1_6.request_id.dissect(buffer, index, packet, parent)

  -- Security Code: U
  index, security_code = bme_bmeequities_marketandorder_bmegate_v1_6.security_code.dissect(buffer, index, packet, parent)

  -- Client Data Id: U
  index, client_data_id = bme_bmeequities_marketandorder_bmegate_v1_6.client_data_id.dissect(buffer, index, packet, parent)

  -- Bid Size 1: Q
  index, bid_size_1 = bme_bmeequities_marketandorder_bmegate_v1_6.bid_size_1.dissect(buffer, index, packet, parent)

  -- Bid Px 1: P
  index, bid_px_1 = bme_bmeequities_marketandorder_bmegate_v1_6.bid_px_1.dissect(buffer, index, packet, parent)

  -- Ask Size 1: Q
  index, ask_size_1 = bme_bmeequities_marketandorder_bmegate_v1_6.ask_size_1.dissect(buffer, index, packet, parent)

  -- Ask Px 1: P
  index, ask_px_1 = bme_bmeequities_marketandorder_bmegate_v1_6.ask_px_1.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: New Quote Message
bme_bmeequities_marketandorder_bmegate_v1_6.new_quote_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.new_quote_message, buffer(offset, 0))
    local index = bme_bmeequities_marketandorder_bmegate_v1_6.new_quote_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bme_bmeequities_marketandorder_bmegate_v1_6.new_quote_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bme_bmeequities_marketandorder_bmegate_v1_6.new_quote_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Cancellation Request Message: Message sent by the client to cancel an order. The field
-- OrderID must contain a reference to the order that is to be cancelled

bme_bmeequities_marketandorder_bmegate_v1_6.order_cancellation_request_message = {}

-- Size: Order Cancellation Request Message
bme_bmeequities_marketandorder_bmegate_v1_6.order_cancellation_request_message.size =
  bme_bmeequities_marketandorder_bmegate_v1_6.request_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.security_code.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.order_id.size

-- Display: Order Cancellation Request Message
bme_bmeequities_marketandorder_bmegate_v1_6.order_cancellation_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Cancellation Request Message
bme_bmeequities_marketandorder_bmegate_v1_6.order_cancellation_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Request Id: U
  index, request_id = bme_bmeequities_marketandorder_bmegate_v1_6.request_id.dissect(buffer, index, packet, parent)

  -- Security Code: U
  index, security_code = bme_bmeequities_marketandorder_bmegate_v1_6.security_code.dissect(buffer, index, packet, parent)

  -- Order Id: U
  index, order_id = bme_bmeequities_marketandorder_bmegate_v1_6.order_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Cancellation Request Message
bme_bmeequities_marketandorder_bmegate_v1_6.order_cancellation_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.order_cancellation_request_message, buffer(offset, 0))
    local index = bme_bmeequities_marketandorder_bmegate_v1_6.order_cancellation_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bme_bmeequities_marketandorder_bmegate_v1_6.order_cancellation_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bme_bmeequities_marketandorder_bmegate_v1_6.order_cancellation_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Simple Order Modification With Client Data Message: Message sent by the client to modify an
-- order. The field OrderID must contain the client reference of the order that is to be modified

bme_bmeequities_marketandorder_bmegate_v1_6.simple_order_modification_with_client_data_message = {}

-- Size: Simple Order Modification With Client Data Message
bme_bmeequities_marketandorder_bmegate_v1_6.simple_order_modification_with_client_data_message.size =
  bme_bmeequities_marketandorder_bmegate_v1_6.request_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.security_code.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.order_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.side.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.price.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.order_qty.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.algorithmic_trade_indicator.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.client_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.account_bolsa.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.account.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.dea_flag.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.decisor_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.executor_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.liquidity_provision_activity.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.give_in_member.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.firm_mnemonic.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.alloc_text.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.last_capacity.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.self_match_prevention_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.automatic_order_filter_flag.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.received_dept_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.persistence.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.account_type.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.self_match_prevention_type.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.client_data_reference.size

-- Display: Simple Order Modification With Client Data Message
bme_bmeequities_marketandorder_bmegate_v1_6.simple_order_modification_with_client_data_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Simple Order Modification With Client Data Message
bme_bmeequities_marketandorder_bmegate_v1_6.simple_order_modification_with_client_data_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Request Id: U
  index, request_id = bme_bmeequities_marketandorder_bmegate_v1_6.request_id.dissect(buffer, index, packet, parent)

  -- Security Code: U
  index, security_code = bme_bmeequities_marketandorder_bmegate_v1_6.security_code.dissect(buffer, index, packet, parent)

  -- Order Id: U
  index, order_id = bme_bmeequities_marketandorder_bmegate_v1_6.order_id.dissect(buffer, index, packet, parent)

  -- Side: C
  index, side = bme_bmeequities_marketandorder_bmegate_v1_6.side.dissect(buffer, index, packet, parent)

  -- Price: P
  index, price = bme_bmeequities_marketandorder_bmegate_v1_6.price.dissect(buffer, index, packet, parent)

  -- Order Qty: Q
  index, order_qty = bme_bmeequities_marketandorder_bmegate_v1_6.order_qty.dissect(buffer, index, packet, parent)

  -- Algorithmic Trade Indicator: F
  index, algorithmic_trade_indicator = bme_bmeequities_marketandorder_bmegate_v1_6.algorithmic_trade_indicator.dissect(buffer, index, packet, parent)

  -- Client Id: U
  index, client_id = bme_bmeequities_marketandorder_bmegate_v1_6.client_id.dissect(buffer, index, packet, parent)

  -- Account Bolsa: C
  index, account_bolsa = bme_bmeequities_marketandorder_bmegate_v1_6.account_bolsa.dissect(buffer, index, packet, parent)

  -- Account: C
  index, account = bme_bmeequities_marketandorder_bmegate_v1_6.account.dissect(buffer, index, packet, parent)

  -- Dea Flag: F
  index, dea_flag = bme_bmeequities_marketandorder_bmegate_v1_6.dea_flag.dissect(buffer, index, packet, parent)

  -- Decisor Id: U
  index, decisor_id = bme_bmeequities_marketandorder_bmegate_v1_6.decisor_id.dissect(buffer, index, packet, parent)

  -- Executor Id: U
  index, executor_id = bme_bmeequities_marketandorder_bmegate_v1_6.executor_id.dissect(buffer, index, packet, parent)

  -- Liquidity Provision Activity: F
  index, liquidity_provision_activity = bme_bmeequities_marketandorder_bmegate_v1_6.liquidity_provision_activity.dissect(buffer, index, packet, parent)

  -- Give In Member: C
  index, give_in_member = bme_bmeequities_marketandorder_bmegate_v1_6.give_in_member.dissect(buffer, index, packet, parent)

  -- Firm Mnemonic: C
  index, firm_mnemonic = bme_bmeequities_marketandorder_bmegate_v1_6.firm_mnemonic.dissect(buffer, index, packet, parent)

  -- Alloc Text: C
  index, alloc_text = bme_bmeequities_marketandorder_bmegate_v1_6.alloc_text.dissect(buffer, index, packet, parent)

  -- Last Capacity: C
  index, last_capacity = bme_bmeequities_marketandorder_bmegate_v1_6.last_capacity.dissect(buffer, index, packet, parent)

  -- Self Match Prevention Id: U
  index, self_match_prevention_id = bme_bmeequities_marketandorder_bmegate_v1_6.self_match_prevention_id.dissect(buffer, index, packet, parent)

  -- Automatic Order Filter Flag: C
  index, automatic_order_filter_flag = bme_bmeequities_marketandorder_bmegate_v1_6.automatic_order_filter_flag.dissect(buffer, index, packet, parent)

  -- Received Dept Id: C
  index, received_dept_id = bme_bmeequities_marketandorder_bmegate_v1_6.received_dept_id.dissect(buffer, index, packet, parent)

  -- Persistence: C
  index, persistence = bme_bmeequities_marketandorder_bmegate_v1_6.persistence.dissect(buffer, index, packet, parent)

  -- Account Type: C
  index, account_type = bme_bmeequities_marketandorder_bmegate_v1_6.account_type.dissect(buffer, index, packet, parent)

  -- Self Match Prevention Type: C
  index, self_match_prevention_type = bme_bmeequities_marketandorder_bmegate_v1_6.self_match_prevention_type.dissect(buffer, index, packet, parent)

  -- Client Data Reference: C
  index, client_data_reference = bme_bmeequities_marketandorder_bmegate_v1_6.client_data_reference.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Simple Order Modification With Client Data Message
bme_bmeequities_marketandorder_bmegate_v1_6.simple_order_modification_with_client_data_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.simple_order_modification_with_client_data_message, buffer(offset, 0))
    local index = bme_bmeequities_marketandorder_bmegate_v1_6.simple_order_modification_with_client_data_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bme_bmeequities_marketandorder_bmegate_v1_6.simple_order_modification_with_client_data_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bme_bmeequities_marketandorder_bmegate_v1_6.simple_order_modification_with_client_data_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Simple Order Modification Message: Message sent by the client to modify an order. The field
-- OrderID must contain the client reference of the order that is to be modified

bme_bmeequities_marketandorder_bmegate_v1_6.simple_order_modification_message = {}

-- Size: Simple Order Modification Message
bme_bmeequities_marketandorder_bmegate_v1_6.simple_order_modification_message.size =
  bme_bmeequities_marketandorder_bmegate_v1_6.request_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.security_code.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.order_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.side.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.price.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.order_qty.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.client_data_id.size

-- Display: Simple Order Modification Message
bme_bmeequities_marketandorder_bmegate_v1_6.simple_order_modification_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Simple Order Modification Message
bme_bmeequities_marketandorder_bmegate_v1_6.simple_order_modification_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Request Id: U
  index, request_id = bme_bmeequities_marketandorder_bmegate_v1_6.request_id.dissect(buffer, index, packet, parent)

  -- Security Code: U
  index, security_code = bme_bmeequities_marketandorder_bmegate_v1_6.security_code.dissect(buffer, index, packet, parent)

  -- Order Id: U
  index, order_id = bme_bmeequities_marketandorder_bmegate_v1_6.order_id.dissect(buffer, index, packet, parent)

  -- Side: C
  index, side = bme_bmeequities_marketandorder_bmegate_v1_6.side.dissect(buffer, index, packet, parent)

  -- Price: P
  index, price = bme_bmeequities_marketandorder_bmegate_v1_6.price.dissect(buffer, index, packet, parent)

  -- Order Qty: Q
  index, order_qty = bme_bmeequities_marketandorder_bmegate_v1_6.order_qty.dissect(buffer, index, packet, parent)

  -- Client Data Id: U
  index, client_data_id = bme_bmeequities_marketandorder_bmegate_v1_6.client_data_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Simple Order Modification Message
bme_bmeequities_marketandorder_bmegate_v1_6.simple_order_modification_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.simple_order_modification_message, buffer(offset, 0))
    local index = bme_bmeequities_marketandorder_bmegate_v1_6.simple_order_modification_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bme_bmeequities_marketandorder_bmegate_v1_6.simple_order_modification_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bme_bmeequities_marketandorder_bmegate_v1_6.simple_order_modification_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Simple New Order With Client Data Message: Message sent by the client to enter a new order and,
-- at the same time, the values for the Client Data parmeters. Note that no ClientDataID may be
-- assigned

bme_bmeequities_marketandorder_bmegate_v1_6.simple_new_order_with_client_data_message = {}

-- Size: Simple New Order With Client Data Message
bme_bmeequities_marketandorder_bmegate_v1_6.simple_new_order_with_client_data_message.size =
  bme_bmeequities_marketandorder_bmegate_v1_6.request_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.security_code.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.order_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.side.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.price.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.order_qty.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.time_in_force.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.order_placement.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.algorithmic_trade_indicator.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.client_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.account_bolsa.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.account.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.dea_flag.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.decisor_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.executor_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.liquidity_provision_activity.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.give_in_member.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.firm_mnemonic.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.alloc_text.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.last_capacity.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.self_match_prevention_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.automatic_order_filter_flag.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.received_dept_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.persistence.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.account_type.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.self_match_prevention_type.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.client_data_reference.size

-- Display: Simple New Order With Client Data Message
bme_bmeequities_marketandorder_bmegate_v1_6.simple_new_order_with_client_data_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Simple New Order With Client Data Message
bme_bmeequities_marketandorder_bmegate_v1_6.simple_new_order_with_client_data_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Request Id: U
  index, request_id = bme_bmeequities_marketandorder_bmegate_v1_6.request_id.dissect(buffer, index, packet, parent)

  -- Security Code: U
  index, security_code = bme_bmeequities_marketandorder_bmegate_v1_6.security_code.dissect(buffer, index, packet, parent)

  -- Order Id: U
  index, order_id = bme_bmeequities_marketandorder_bmegate_v1_6.order_id.dissect(buffer, index, packet, parent)

  -- Side: C
  index, side = bme_bmeequities_marketandorder_bmegate_v1_6.side.dissect(buffer, index, packet, parent)

  -- Price: P
  index, price = bme_bmeequities_marketandorder_bmegate_v1_6.price.dissect(buffer, index, packet, parent)

  -- Order Qty: Q
  index, order_qty = bme_bmeequities_marketandorder_bmegate_v1_6.order_qty.dissect(buffer, index, packet, parent)

  -- Time In Force: C
  index, time_in_force = bme_bmeequities_marketandorder_bmegate_v1_6.time_in_force.dissect(buffer, index, packet, parent)

  -- Order Placement: U
  index, order_placement = bme_bmeequities_marketandorder_bmegate_v1_6.order_placement.dissect(buffer, index, packet, parent)

  -- Algorithmic Trade Indicator: F
  index, algorithmic_trade_indicator = bme_bmeequities_marketandorder_bmegate_v1_6.algorithmic_trade_indicator.dissect(buffer, index, packet, parent)

  -- Client Id: U
  index, client_id = bme_bmeequities_marketandorder_bmegate_v1_6.client_id.dissect(buffer, index, packet, parent)

  -- Account Bolsa: C
  index, account_bolsa = bme_bmeequities_marketandorder_bmegate_v1_6.account_bolsa.dissect(buffer, index, packet, parent)

  -- Account: C
  index, account = bme_bmeequities_marketandorder_bmegate_v1_6.account.dissect(buffer, index, packet, parent)

  -- Dea Flag: F
  index, dea_flag = bme_bmeequities_marketandorder_bmegate_v1_6.dea_flag.dissect(buffer, index, packet, parent)

  -- Decisor Id: U
  index, decisor_id = bme_bmeequities_marketandorder_bmegate_v1_6.decisor_id.dissect(buffer, index, packet, parent)

  -- Executor Id: U
  index, executor_id = bme_bmeequities_marketandorder_bmegate_v1_6.executor_id.dissect(buffer, index, packet, parent)

  -- Liquidity Provision Activity: F
  index, liquidity_provision_activity = bme_bmeequities_marketandorder_bmegate_v1_6.liquidity_provision_activity.dissect(buffer, index, packet, parent)

  -- Give In Member: C
  index, give_in_member = bme_bmeequities_marketandorder_bmegate_v1_6.give_in_member.dissect(buffer, index, packet, parent)

  -- Firm Mnemonic: C
  index, firm_mnemonic = bme_bmeequities_marketandorder_bmegate_v1_6.firm_mnemonic.dissect(buffer, index, packet, parent)

  -- Alloc Text: C
  index, alloc_text = bme_bmeequities_marketandorder_bmegate_v1_6.alloc_text.dissect(buffer, index, packet, parent)

  -- Last Capacity: C
  index, last_capacity = bme_bmeequities_marketandorder_bmegate_v1_6.last_capacity.dissect(buffer, index, packet, parent)

  -- Self Match Prevention Id: U
  index, self_match_prevention_id = bme_bmeequities_marketandorder_bmegate_v1_6.self_match_prevention_id.dissect(buffer, index, packet, parent)

  -- Automatic Order Filter Flag: C
  index, automatic_order_filter_flag = bme_bmeequities_marketandorder_bmegate_v1_6.automatic_order_filter_flag.dissect(buffer, index, packet, parent)

  -- Received Dept Id: C
  index, received_dept_id = bme_bmeequities_marketandorder_bmegate_v1_6.received_dept_id.dissect(buffer, index, packet, parent)

  -- Persistence: C
  index, persistence = bme_bmeequities_marketandorder_bmegate_v1_6.persistence.dissect(buffer, index, packet, parent)

  -- Account Type: C
  index, account_type = bme_bmeequities_marketandorder_bmegate_v1_6.account_type.dissect(buffer, index, packet, parent)

  -- Self Match Prevention Type: C
  index, self_match_prevention_type = bme_bmeequities_marketandorder_bmegate_v1_6.self_match_prevention_type.dissect(buffer, index, packet, parent)

  -- Client Data Reference: C
  index, client_data_reference = bme_bmeequities_marketandorder_bmegate_v1_6.client_data_reference.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Simple New Order With Client Data Message
bme_bmeequities_marketandorder_bmegate_v1_6.simple_new_order_with_client_data_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.simple_new_order_with_client_data_message, buffer(offset, 0))
    local index = bme_bmeequities_marketandorder_bmegate_v1_6.simple_new_order_with_client_data_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bme_bmeequities_marketandorder_bmegate_v1_6.simple_new_order_with_client_data_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bme_bmeequities_marketandorder_bmegate_v1_6.simple_new_order_with_client_data_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Simple New Order Message: Message sent by the client to enter a new order

bme_bmeequities_marketandorder_bmegate_v1_6.simple_new_order_message = {}

-- Size: Simple New Order Message
bme_bmeequities_marketandorder_bmegate_v1_6.simple_new_order_message.size =
  bme_bmeequities_marketandorder_bmegate_v1_6.request_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.security_code.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.client_data_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.order_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.side.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.price.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.order_qty.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.time_in_force.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.order_placement.size

-- Display: Simple New Order Message
bme_bmeequities_marketandorder_bmegate_v1_6.simple_new_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Simple New Order Message
bme_bmeequities_marketandorder_bmegate_v1_6.simple_new_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Request Id: U
  index, request_id = bme_bmeequities_marketandorder_bmegate_v1_6.request_id.dissect(buffer, index, packet, parent)

  -- Security Code: U
  index, security_code = bme_bmeequities_marketandorder_bmegate_v1_6.security_code.dissect(buffer, index, packet, parent)

  -- Client Data Id: U
  index, client_data_id = bme_bmeequities_marketandorder_bmegate_v1_6.client_data_id.dissect(buffer, index, packet, parent)

  -- Order Id: U
  index, order_id = bme_bmeequities_marketandorder_bmegate_v1_6.order_id.dissect(buffer, index, packet, parent)

  -- Side: C
  index, side = bme_bmeequities_marketandorder_bmegate_v1_6.side.dissect(buffer, index, packet, parent)

  -- Price: P
  index, price = bme_bmeequities_marketandorder_bmegate_v1_6.price.dissect(buffer, index, packet, parent)

  -- Order Qty: Q
  index, order_qty = bme_bmeequities_marketandorder_bmegate_v1_6.order_qty.dissect(buffer, index, packet, parent)

  -- Time In Force: C
  index, time_in_force = bme_bmeequities_marketandorder_bmegate_v1_6.time_in_force.dissect(buffer, index, packet, parent)

  -- Order Placement: U
  index, order_placement = bme_bmeequities_marketandorder_bmegate_v1_6.order_placement.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Simple New Order Message
bme_bmeequities_marketandorder_bmegate_v1_6.simple_new_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.simple_new_order_message, buffer(offset, 0))
    local index = bme_bmeequities_marketandorder_bmegate_v1_6.simple_new_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bme_bmeequities_marketandorder_bmegate_v1_6.simple_new_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bme_bmeequities_marketandorder_bmegate_v1_6.simple_new_order_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order And Quote Client Data Message: Sent by the client to set default attributes for subsequent
-- orders and quotes. Please note that in Fixed Income it is possible to enter orders on behalf of
-- other members (AccountMember), based on the corresponding brokerage permissions

bme_bmeequities_marketandorder_bmegate_v1_6.order_and_quote_client_data_message = {}

-- Size: Order And Quote Client Data Message
bme_bmeequities_marketandorder_bmegate_v1_6.order_and_quote_client_data_message.size =
  bme_bmeequities_marketandorder_bmegate_v1_6.request_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.client_data_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.algorithmic_trade_indicator.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.client_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.account_bolsa.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.account.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.dea_flag.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.decisor_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.executor_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.liquidity_provision_activity.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.give_in_member.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.firm_mnemonic.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.alloc_text.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.last_capacity.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.self_match_prevention_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.automatic_order_filter_flag.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.received_dept_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.persistence.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.account_type.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.self_match_prevention_type.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.client_data_reference.size

-- Display: Order And Quote Client Data Message
bme_bmeequities_marketandorder_bmegate_v1_6.order_and_quote_client_data_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order And Quote Client Data Message
bme_bmeequities_marketandorder_bmegate_v1_6.order_and_quote_client_data_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Request Id: U
  index, request_id = bme_bmeequities_marketandorder_bmegate_v1_6.request_id.dissect(buffer, index, packet, parent)

  -- Client Data Id: U
  index, client_data_id = bme_bmeequities_marketandorder_bmegate_v1_6.client_data_id.dissect(buffer, index, packet, parent)

  -- Algorithmic Trade Indicator: F
  index, algorithmic_trade_indicator = bme_bmeequities_marketandorder_bmegate_v1_6.algorithmic_trade_indicator.dissect(buffer, index, packet, parent)

  -- Client Id: U
  index, client_id = bme_bmeequities_marketandorder_bmegate_v1_6.client_id.dissect(buffer, index, packet, parent)

  -- Account Bolsa: C
  index, account_bolsa = bme_bmeequities_marketandorder_bmegate_v1_6.account_bolsa.dissect(buffer, index, packet, parent)

  -- Account: C
  index, account = bme_bmeequities_marketandorder_bmegate_v1_6.account.dissect(buffer, index, packet, parent)

  -- Dea Flag: F
  index, dea_flag = bme_bmeequities_marketandorder_bmegate_v1_6.dea_flag.dissect(buffer, index, packet, parent)

  -- Decisor Id: U
  index, decisor_id = bme_bmeequities_marketandorder_bmegate_v1_6.decisor_id.dissect(buffer, index, packet, parent)

  -- Executor Id: U
  index, executor_id = bme_bmeequities_marketandorder_bmegate_v1_6.executor_id.dissect(buffer, index, packet, parent)

  -- Liquidity Provision Activity: F
  index, liquidity_provision_activity = bme_bmeequities_marketandorder_bmegate_v1_6.liquidity_provision_activity.dissect(buffer, index, packet, parent)

  -- Give In Member: C
  index, give_in_member = bme_bmeequities_marketandorder_bmegate_v1_6.give_in_member.dissect(buffer, index, packet, parent)

  -- Firm Mnemonic: C
  index, firm_mnemonic = bme_bmeequities_marketandorder_bmegate_v1_6.firm_mnemonic.dissect(buffer, index, packet, parent)

  -- Alloc Text: C
  index, alloc_text = bme_bmeequities_marketandorder_bmegate_v1_6.alloc_text.dissect(buffer, index, packet, parent)

  -- Last Capacity: C
  index, last_capacity = bme_bmeequities_marketandorder_bmegate_v1_6.last_capacity.dissect(buffer, index, packet, parent)

  -- Self Match Prevention Id: U
  index, self_match_prevention_id = bme_bmeequities_marketandorder_bmegate_v1_6.self_match_prevention_id.dissect(buffer, index, packet, parent)

  -- Automatic Order Filter Flag: C
  index, automatic_order_filter_flag = bme_bmeequities_marketandorder_bmegate_v1_6.automatic_order_filter_flag.dissect(buffer, index, packet, parent)

  -- Received Dept Id: C
  index, received_dept_id = bme_bmeequities_marketandorder_bmegate_v1_6.received_dept_id.dissect(buffer, index, packet, parent)

  -- Persistence: C
  index, persistence = bme_bmeequities_marketandorder_bmegate_v1_6.persistence.dissect(buffer, index, packet, parent)

  -- Account Type: C
  index, account_type = bme_bmeequities_marketandorder_bmegate_v1_6.account_type.dissect(buffer, index, packet, parent)

  -- Self Match Prevention Type: C
  index, self_match_prevention_type = bme_bmeequities_marketandorder_bmegate_v1_6.self_match_prevention_type.dissect(buffer, index, packet, parent)

  -- Client Data Reference: C
  index, client_data_reference = bme_bmeequities_marketandorder_bmegate_v1_6.client_data_reference.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order And Quote Client Data Message
bme_bmeequities_marketandorder_bmegate_v1_6.order_and_quote_client_data_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.order_and_quote_client_data_message, buffer(offset, 0))
    local index = bme_bmeequities_marketandorder_bmegate_v1_6.order_and_quote_client_data_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bme_bmeequities_marketandorder_bmegate_v1_6.order_and_quote_client_data_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bme_bmeequities_marketandorder_bmegate_v1_6.order_and_quote_client_data_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Top Of Book Message: Used by the UDP Servers to communicate Top-of-book price information during
-- auctions. When there is an indicative match price, the fields BidPx1 and AskPx1 will have the
-- same value

bme_bmeequities_marketandorder_bmegate_v1_6.top_of_book_message = {}

-- Size: Top Of Book Message
bme_bmeequities_marketandorder_bmegate_v1_6.top_of_book_message.size =
  bme_bmeequities_marketandorder_bmegate_v1_6.sequence_number.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.security_code.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.transaction_date_and_time.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.bid_orders_1.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.bid_size_1.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.bid_px_1.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.ask_orders_1.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.ask_size_1.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.ask_px_1.size

-- Display: Top Of Book Message
bme_bmeequities_marketandorder_bmegate_v1_6.top_of_book_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Top Of Book Message
bme_bmeequities_marketandorder_bmegate_v1_6.top_of_book_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number: U
  index, sequence_number = bme_bmeequities_marketandorder_bmegate_v1_6.sequence_number.dissect(buffer, index, packet, parent)

  -- Security Code: U
  index, security_code = bme_bmeequities_marketandorder_bmegate_v1_6.security_code.dissect(buffer, index, packet, parent)

  -- Transaction Date And Time: T
  index, transaction_date_and_time = bme_bmeequities_marketandorder_bmegate_v1_6.transaction_date_and_time.dissect(buffer, index, packet, parent)

  -- Bid Orders 1: U
  index, bid_orders_1 = bme_bmeequities_marketandorder_bmegate_v1_6.bid_orders_1.dissect(buffer, index, packet, parent)

  -- Bid Size 1: Q
  index, bid_size_1 = bme_bmeequities_marketandorder_bmegate_v1_6.bid_size_1.dissect(buffer, index, packet, parent)

  -- Bid Px 1: P
  index, bid_px_1 = bme_bmeequities_marketandorder_bmegate_v1_6.bid_px_1.dissect(buffer, index, packet, parent)

  -- Ask Orders 1: U
  index, ask_orders_1 = bme_bmeequities_marketandorder_bmegate_v1_6.ask_orders_1.dissect(buffer, index, packet, parent)

  -- Ask Size 1: Q
  index, ask_size_1 = bme_bmeequities_marketandorder_bmegate_v1_6.ask_size_1.dissect(buffer, index, packet, parent)

  -- Ask Px 1: P
  index, ask_px_1 = bme_bmeequities_marketandorder_bmegate_v1_6.ask_px_1.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Top Of Book Message
bme_bmeequities_marketandorder_bmegate_v1_6.top_of_book_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.top_of_book_message, buffer(offset, 0))
    local index = bme_bmeequities_marketandorder_bmegate_v1_6.top_of_book_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bme_bmeequities_marketandorder_bmegate_v1_6.top_of_book_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bme_bmeequities_marketandorder_bmegate_v1_6.top_of_book_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Market Post Transparency Information Full Depth Message: Used by the server to communicate
-- trade information related to trades resulting from order matching. The message also contains the
-- situation in which the relevant orders will remain in the books

bme_bmeequities_marketandorder_bmegate_v1_6.trade_market_post_transparency_information_full_depth_message = {}

-- Size: Trade Market Post Transparency Information Full Depth Message
bme_bmeequities_marketandorder_bmegate_v1_6.trade_market_post_transparency_information_full_depth_message.size =
  bme_bmeequities_marketandorder_bmegate_v1_6.sequence_number.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.security_code.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.transaction_date_and_time.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.market_segment_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.trading_session_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.trd_match_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.trade_type.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.last_px.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.last_qty.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.gross_trade_amt.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.designation.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.market_mechanism.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.algo_flag.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.buyer_bolsa_code.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.settl_date.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.transaction_category.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.secondary_order_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.entry_date.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.priority.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.price.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.display_qty.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.retail_flag.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.secondary_order_id_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.entry_date_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.priority_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.price_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.display_qty_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.retail_flag_2.size

-- Display: Trade Market Post Transparency Information Full Depth Message
bme_bmeequities_marketandorder_bmegate_v1_6.trade_market_post_transparency_information_full_depth_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Market Post Transparency Information Full Depth Message
bme_bmeequities_marketandorder_bmegate_v1_6.trade_market_post_transparency_information_full_depth_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number: U
  index, sequence_number = bme_bmeequities_marketandorder_bmegate_v1_6.sequence_number.dissect(buffer, index, packet, parent)

  -- Security Code: U
  index, security_code = bme_bmeequities_marketandorder_bmegate_v1_6.security_code.dissect(buffer, index, packet, parent)

  -- Transaction Date And Time: T
  index, transaction_date_and_time = bme_bmeequities_marketandorder_bmegate_v1_6.transaction_date_and_time.dissect(buffer, index, packet, parent)

  -- Market Segment Id: C
  index, market_segment_id = bme_bmeequities_marketandorder_bmegate_v1_6.market_segment_id.dissect(buffer, index, packet, parent)

  -- Trading Session Id: U
  index, trading_session_id = bme_bmeequities_marketandorder_bmegate_v1_6.trading_session_id.dissect(buffer, index, packet, parent)

  -- Trd Match Id: U
  index, trd_match_id = bme_bmeequities_marketandorder_bmegate_v1_6.trd_match_id.dissect(buffer, index, packet, parent)

  -- Trade Type: C
  index, trade_type = bme_bmeequities_marketandorder_bmegate_v1_6.trade_type.dissect(buffer, index, packet, parent)

  -- Last Px: P
  index, last_px = bme_bmeequities_marketandorder_bmegate_v1_6.last_px.dissect(buffer, index, packet, parent)

  -- Last Qty: Q
  index, last_qty = bme_bmeequities_marketandorder_bmegate_v1_6.last_qty.dissect(buffer, index, packet, parent)

  -- Gross Trade Amt: A
  index, gross_trade_amt = bme_bmeequities_marketandorder_bmegate_v1_6.gross_trade_amt.dissect(buffer, index, packet, parent)

  -- Designation: C
  index, designation = bme_bmeequities_marketandorder_bmegate_v1_6.designation.dissect(buffer, index, packet, parent)

  -- Market Mechanism: C
  index, market_mechanism = bme_bmeequities_marketandorder_bmegate_v1_6.market_mechanism.dissect(buffer, index, packet, parent)

  -- Algo Flag: F
  index, algo_flag = bme_bmeequities_marketandorder_bmegate_v1_6.algo_flag.dissect(buffer, index, packet, parent)

  -- Buyer Bolsa Code: C
  index, buyer_bolsa_code = bme_bmeequities_marketandorder_bmegate_v1_6.buyer_bolsa_code.dissect(buffer, index, packet, parent)

  -- Settl Date: D
  index, settl_date = bme_bmeequities_marketandorder_bmegate_v1_6.settl_date.dissect(buffer, index, packet, parent)

  -- Transaction Category: C
  index, transaction_category = bme_bmeequities_marketandorder_bmegate_v1_6.transaction_category.dissect(buffer, index, packet, parent)

  -- Secondary Order Id: U
  index, secondary_order_id = bme_bmeequities_marketandorder_bmegate_v1_6.secondary_order_id.dissect(buffer, index, packet, parent)

  -- Entry Date: D
  index, entry_date = bme_bmeequities_marketandorder_bmegate_v1_6.entry_date.dissect(buffer, index, packet, parent)

  -- Priority: U
  index, priority = bme_bmeequities_marketandorder_bmegate_v1_6.priority.dissect(buffer, index, packet, parent)

  -- Price: P
  index, price = bme_bmeequities_marketandorder_bmegate_v1_6.price.dissect(buffer, index, packet, parent)

  -- Display Qty: Q
  index, display_qty = bme_bmeequities_marketandorder_bmegate_v1_6.display_qty.dissect(buffer, index, packet, parent)

  -- Retail Flag: F
  index, retail_flag = bme_bmeequities_marketandorder_bmegate_v1_6.retail_flag.dissect(buffer, index, packet, parent)

  -- Secondary Order Id 2: U
  index, secondary_order_id_2 = bme_bmeequities_marketandorder_bmegate_v1_6.secondary_order_id_2.dissect(buffer, index, packet, parent)

  -- Entry Date 2: D
  index, entry_date_2 = bme_bmeequities_marketandorder_bmegate_v1_6.entry_date_2.dissect(buffer, index, packet, parent)

  -- Priority 2: U
  index, priority_2 = bme_bmeequities_marketandorder_bmegate_v1_6.priority_2.dissect(buffer, index, packet, parent)

  -- Price 2: P
  index, price_2 = bme_bmeequities_marketandorder_bmegate_v1_6.price_2.dissect(buffer, index, packet, parent)

  -- Display Qty 2: Q
  index, display_qty_2 = bme_bmeequities_marketandorder_bmegate_v1_6.display_qty_2.dissect(buffer, index, packet, parent)

  -- Retail Flag 2: F
  index, retail_flag_2 = bme_bmeequities_marketandorder_bmegate_v1_6.retail_flag_2.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Market Post Transparency Information Full Depth Message
bme_bmeequities_marketandorder_bmegate_v1_6.trade_market_post_transparency_information_full_depth_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.trade_market_post_transparency_information_full_depth_message, buffer(offset, 0))
    local index = bme_bmeequities_marketandorder_bmegate_v1_6.trade_market_post_transparency_information_full_depth_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bme_bmeequities_marketandorder_bmegate_v1_6.trade_market_post_transparency_information_full_depth_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bme_bmeequities_marketandorder_bmegate_v1_6.trade_market_post_transparency_information_full_depth_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Trade Amendment Or Cancellation Message: Sent by the server to inform about a trade
-- produced due to any reason other than order matching, also to inform about trades produced due to
-- order matching in a Dark pool. In this message, all fields with the suffix 2 refer to the sell
-- order, and the ones without the suffix refer either to both legs or the buy order

bme_bmeequities_marketandorder_bmegate_v1_6.trade_trade_amendment_or_cancellation_message = {}

-- Size: Trade Trade Amendment Or Cancellation Message
bme_bmeequities_marketandorder_bmegate_v1_6.trade_trade_amendment_or_cancellation_message.size =
  bme_bmeequities_marketandorder_bmegate_v1_6.sequence_number.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.security_code.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.transaction_date_and_time.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.market_segment_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.trading_session_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.trd_match_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.trade_type.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.last_px.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.last_qty.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.gross_trade_amt.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.designation.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.market_mechanism.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.algo_flag.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.buyer_bolsa_code.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.settl_date.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.transaction_category.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.last_change_flag.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.benc_rfpt_flag.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.trade_price_condition.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.pre_trade_transparency_waiver.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.deferral_waiver.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.publish_date_and_time.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.trade_date.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.trade_session_date.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.volume_float.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.sicav_fund_counterparty_side.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.amended_trade_type.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.exec_ref_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.amended_trade_date.size

-- Display: Trade Trade Amendment Or Cancellation Message
bme_bmeequities_marketandorder_bmegate_v1_6.trade_trade_amendment_or_cancellation_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Trade Amendment Or Cancellation Message
bme_bmeequities_marketandorder_bmegate_v1_6.trade_trade_amendment_or_cancellation_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number: U
  index, sequence_number = bme_bmeequities_marketandorder_bmegate_v1_6.sequence_number.dissect(buffer, index, packet, parent)

  -- Security Code: U
  index, security_code = bme_bmeequities_marketandorder_bmegate_v1_6.security_code.dissect(buffer, index, packet, parent)

  -- Transaction Date And Time: T
  index, transaction_date_and_time = bme_bmeequities_marketandorder_bmegate_v1_6.transaction_date_and_time.dissect(buffer, index, packet, parent)

  -- Market Segment Id: C
  index, market_segment_id = bme_bmeequities_marketandorder_bmegate_v1_6.market_segment_id.dissect(buffer, index, packet, parent)

  -- Trading Session Id: U
  index, trading_session_id = bme_bmeequities_marketandorder_bmegate_v1_6.trading_session_id.dissect(buffer, index, packet, parent)

  -- Trd Match Id: U
  index, trd_match_id = bme_bmeequities_marketandorder_bmegate_v1_6.trd_match_id.dissect(buffer, index, packet, parent)

  -- Trade Type: C
  index, trade_type = bme_bmeequities_marketandorder_bmegate_v1_6.trade_type.dissect(buffer, index, packet, parent)

  -- Last Px: P
  index, last_px = bme_bmeequities_marketandorder_bmegate_v1_6.last_px.dissect(buffer, index, packet, parent)

  -- Last Qty: Q
  index, last_qty = bme_bmeequities_marketandorder_bmegate_v1_6.last_qty.dissect(buffer, index, packet, parent)

  -- Gross Trade Amt: A
  index, gross_trade_amt = bme_bmeequities_marketandorder_bmegate_v1_6.gross_trade_amt.dissect(buffer, index, packet, parent)

  -- Designation: C
  index, designation = bme_bmeequities_marketandorder_bmegate_v1_6.designation.dissect(buffer, index, packet, parent)

  -- Market Mechanism: C
  index, market_mechanism = bme_bmeequities_marketandorder_bmegate_v1_6.market_mechanism.dissect(buffer, index, packet, parent)

  -- Algo Flag: F
  index, algo_flag = bme_bmeequities_marketandorder_bmegate_v1_6.algo_flag.dissect(buffer, index, packet, parent)

  -- Buyer Bolsa Code: C
  index, buyer_bolsa_code = bme_bmeequities_marketandorder_bmegate_v1_6.buyer_bolsa_code.dissect(buffer, index, packet, parent)

  -- Settl Date: D
  index, settl_date = bme_bmeequities_marketandorder_bmegate_v1_6.settl_date.dissect(buffer, index, packet, parent)

  -- Transaction Category: C
  index, transaction_category = bme_bmeequities_marketandorder_bmegate_v1_6.transaction_category.dissect(buffer, index, packet, parent)

  -- Last Change Flag: F
  index, last_change_flag = bme_bmeequities_marketandorder_bmegate_v1_6.last_change_flag.dissect(buffer, index, packet, parent)

  -- Benc Rfpt Flag: C
  index, benc_rfpt_flag = bme_bmeequities_marketandorder_bmegate_v1_6.benc_rfpt_flag.dissect(buffer, index, packet, parent)

  -- Trade Price Condition: C
  index, trade_price_condition = bme_bmeequities_marketandorder_bmegate_v1_6.trade_price_condition.dissect(buffer, index, packet, parent)

  -- Pre Trade Transparency Waiver: C
  index, pre_trade_transparency_waiver = bme_bmeequities_marketandorder_bmegate_v1_6.pre_trade_transparency_waiver.dissect(buffer, index, packet, parent)

  -- Deferral Waiver: C
  index, deferral_waiver = bme_bmeequities_marketandorder_bmegate_v1_6.deferral_waiver.dissect(buffer, index, packet, parent)

  -- Publish Date And Time: T
  index, publish_date_and_time = bme_bmeequities_marketandorder_bmegate_v1_6.publish_date_and_time.dissect(buffer, index, packet, parent)

  -- Trade Date: T
  index, trade_date = bme_bmeequities_marketandorder_bmegate_v1_6.trade_date.dissect(buffer, index, packet, parent)

  -- Trade Session Date: D
  index, trade_session_date = bme_bmeequities_marketandorder_bmegate_v1_6.trade_session_date.dissect(buffer, index, packet, parent)

  -- Volume Float: V
  index, volume_float = bme_bmeequities_marketandorder_bmegate_v1_6.volume_float.dissect(buffer, index, packet, parent)

  -- Sicav Fund Counterparty Side: C
  index, sicav_fund_counterparty_side = bme_bmeequities_marketandorder_bmegate_v1_6.sicav_fund_counterparty_side.dissect(buffer, index, packet, parent)

  -- Amended Trade Type: C
  index, amended_trade_type = bme_bmeequities_marketandorder_bmegate_v1_6.amended_trade_type.dissect(buffer, index, packet, parent)

  -- Exec Ref Id: U
  index, exec_ref_id = bme_bmeequities_marketandorder_bmegate_v1_6.exec_ref_id.dissect(buffer, index, packet, parent)

  -- Amended Trade Date: D
  index, amended_trade_date = bme_bmeequities_marketandorder_bmegate_v1_6.amended_trade_date.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Trade Amendment Or Cancellation Message
bme_bmeequities_marketandorder_bmegate_v1_6.trade_trade_amendment_or_cancellation_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.trade_trade_amendment_or_cancellation_message, buffer(offset, 0))
    local index = bme_bmeequities_marketandorder_bmegate_v1_6.trade_trade_amendment_or_cancellation_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bme_bmeequities_marketandorder_bmegate_v1_6.trade_trade_amendment_or_cancellation_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bme_bmeequities_marketandorder_bmegate_v1_6.trade_trade_amendment_or_cancellation_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Market Post Transparency Information Top Of Book Message: Used by the server to communicate
-- trade information related to trades resulting from order matching in channels C/D and E/F. It is
-- also used in channels A/B when the trade is the result of order matching at the end of an auction
-- period (where only top-of-book information is shown)

bme_bmeequities_marketandorder_bmegate_v1_6.trade_market_post_transparency_information_top_of_book_message = {}

-- Size: Trade Market Post Transparency Information Top Of Book Message
bme_bmeequities_marketandorder_bmegate_v1_6.trade_market_post_transparency_information_top_of_book_message.size =
  bme_bmeequities_marketandorder_bmegate_v1_6.sequence_number.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.security_code.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.transaction_date_and_time.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.market_segment_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.trading_session_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.trd_match_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.trade_type.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.last_px.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.last_qty.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.gross_trade_amt.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.designation.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.market_mechanism.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.algo_flag.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.buyer_bolsa_code.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.settl_date.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.transaction_category.size

-- Display: Trade Market Post Transparency Information Top Of Book Message
bme_bmeequities_marketandorder_bmegate_v1_6.trade_market_post_transparency_information_top_of_book_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Market Post Transparency Information Top Of Book Message
bme_bmeequities_marketandorder_bmegate_v1_6.trade_market_post_transparency_information_top_of_book_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number: U
  index, sequence_number = bme_bmeequities_marketandorder_bmegate_v1_6.sequence_number.dissect(buffer, index, packet, parent)

  -- Security Code: U
  index, security_code = bme_bmeequities_marketandorder_bmegate_v1_6.security_code.dissect(buffer, index, packet, parent)

  -- Transaction Date And Time: T
  index, transaction_date_and_time = bme_bmeequities_marketandorder_bmegate_v1_6.transaction_date_and_time.dissect(buffer, index, packet, parent)

  -- Market Segment Id: C
  index, market_segment_id = bme_bmeequities_marketandorder_bmegate_v1_6.market_segment_id.dissect(buffer, index, packet, parent)

  -- Trading Session Id: U
  index, trading_session_id = bme_bmeequities_marketandorder_bmegate_v1_6.trading_session_id.dissect(buffer, index, packet, parent)

  -- Trd Match Id: U
  index, trd_match_id = bme_bmeequities_marketandorder_bmegate_v1_6.trd_match_id.dissect(buffer, index, packet, parent)

  -- Trade Type: C
  index, trade_type = bme_bmeequities_marketandorder_bmegate_v1_6.trade_type.dissect(buffer, index, packet, parent)

  -- Last Px: P
  index, last_px = bme_bmeequities_marketandorder_bmegate_v1_6.last_px.dissect(buffer, index, packet, parent)

  -- Last Qty: Q
  index, last_qty = bme_bmeequities_marketandorder_bmegate_v1_6.last_qty.dissect(buffer, index, packet, parent)

  -- Gross Trade Amt: A
  index, gross_trade_amt = bme_bmeequities_marketandorder_bmegate_v1_6.gross_trade_amt.dissect(buffer, index, packet, parent)

  -- Designation: C
  index, designation = bme_bmeequities_marketandorder_bmegate_v1_6.designation.dissect(buffer, index, packet, parent)

  -- Market Mechanism: C
  index, market_mechanism = bme_bmeequities_marketandorder_bmegate_v1_6.market_mechanism.dissect(buffer, index, packet, parent)

  -- Algo Flag: F
  index, algo_flag = bme_bmeequities_marketandorder_bmegate_v1_6.algo_flag.dissect(buffer, index, packet, parent)

  -- Buyer Bolsa Code: C
  index, buyer_bolsa_code = bme_bmeequities_marketandorder_bmegate_v1_6.buyer_bolsa_code.dissect(buffer, index, packet, parent)

  -- Settl Date: D
  index, settl_date = bme_bmeequities_marketandorder_bmegate_v1_6.settl_date.dissect(buffer, index, packet, parent)

  -- Transaction Category: C
  index, transaction_category = bme_bmeequities_marketandorder_bmegate_v1_6.transaction_category.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Market Post Transparency Information Top Of Book Message
bme_bmeequities_marketandorder_bmegate_v1_6.trade_market_post_transparency_information_top_of_book_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.trade_market_post_transparency_information_top_of_book_message, buffer(offset, 0))
    local index = bme_bmeequities_marketandorder_bmegate_v1_6.trade_market_post_transparency_information_top_of_book_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bme_bmeequities_marketandorder_bmegate_v1_6.trade_market_post_transparency_information_top_of_book_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bme_bmeequities_marketandorder_bmegate_v1_6.trade_market_post_transparency_information_top_of_book_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Quote Cancellation Market Member Message: Used by the Server to communicate information about
-- quote cancellation. The same message is used in Full-Depth data feeds (for quote cancellations of
-- any user), in the Order Entry Server (for cancellations of user quotes) and in the Market & Order
-- Server (for quote cancellations of any user)

bme_bmeequities_marketandorder_bmegate_v1_6.quote_cancellation_market_member_message = {}

-- Size: Quote Cancellation Market Member Message
bme_bmeequities_marketandorder_bmegate_v1_6.quote_cancellation_market_member_message.size =
  bme_bmeequities_marketandorder_bmegate_v1_6.sequence_number.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.security_code.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.transaction_date_and_time.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.secondary_order_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.secondary_order_id_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.retail_flag.size

-- Display: Quote Cancellation Market Member Message
bme_bmeequities_marketandorder_bmegate_v1_6.quote_cancellation_market_member_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Quote Cancellation Market Member Message
bme_bmeequities_marketandorder_bmegate_v1_6.quote_cancellation_market_member_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number: U
  index, sequence_number = bme_bmeequities_marketandorder_bmegate_v1_6.sequence_number.dissect(buffer, index, packet, parent)

  -- Security Code: U
  index, security_code = bme_bmeequities_marketandorder_bmegate_v1_6.security_code.dissect(buffer, index, packet, parent)

  -- Transaction Date And Time: T
  index, transaction_date_and_time = bme_bmeequities_marketandorder_bmegate_v1_6.transaction_date_and_time.dissect(buffer, index, packet, parent)

  -- Secondary Order Id: U
  index, secondary_order_id = bme_bmeequities_marketandorder_bmegate_v1_6.secondary_order_id.dissect(buffer, index, packet, parent)

  -- Secondary Order Id 2: U
  index, secondary_order_id_2 = bme_bmeequities_marketandorder_bmegate_v1_6.secondary_order_id_2.dissect(buffer, index, packet, parent)

  -- Retail Flag: F
  index, retail_flag = bme_bmeequities_marketandorder_bmegate_v1_6.retail_flag.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Quote Cancellation Market Member Message
bme_bmeequities_marketandorder_bmegate_v1_6.quote_cancellation_market_member_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.quote_cancellation_market_member_message, buffer(offset, 0))
    local index = bme_bmeequities_marketandorder_bmegate_v1_6.quote_cancellation_market_member_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bme_bmeequities_marketandorder_bmegate_v1_6.quote_cancellation_market_member_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bme_bmeequities_marketandorder_bmegate_v1_6.quote_cancellation_market_member_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Cancellation Market Member Message: Used by the Server to communicate information order
-- cancellation. The same message is used in Full-Depth data feeds (for order cancellations of any
-- user), in the Order Entry Server (for cancellations of user orders) and in the Market & Order
-- Server (for order cancellations of any user)

bme_bmeequities_marketandorder_bmegate_v1_6.order_cancellation_market_member_message = {}

-- Size: Order Cancellation Market Member Message
bme_bmeequities_marketandorder_bmegate_v1_6.order_cancellation_market_member_message.size =
  bme_bmeequities_marketandorder_bmegate_v1_6.sequence_number.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.security_code.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.transaction_date_and_time.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.secondary_order_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.entry_date.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.retail_flag.size

-- Display: Order Cancellation Market Member Message
bme_bmeequities_marketandorder_bmegate_v1_6.order_cancellation_market_member_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Cancellation Market Member Message
bme_bmeequities_marketandorder_bmegate_v1_6.order_cancellation_market_member_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number: U
  index, sequence_number = bme_bmeequities_marketandorder_bmegate_v1_6.sequence_number.dissect(buffer, index, packet, parent)

  -- Security Code: U
  index, security_code = bme_bmeequities_marketandorder_bmegate_v1_6.security_code.dissect(buffer, index, packet, parent)

  -- Transaction Date And Time: T
  index, transaction_date_and_time = bme_bmeequities_marketandorder_bmegate_v1_6.transaction_date_and_time.dissect(buffer, index, packet, parent)

  -- Secondary Order Id: U
  index, secondary_order_id = bme_bmeequities_marketandorder_bmegate_v1_6.secondary_order_id.dissect(buffer, index, packet, parent)

  -- Entry Date: D
  index, entry_date = bme_bmeequities_marketandorder_bmegate_v1_6.entry_date.dissect(buffer, index, packet, parent)

  -- Retail Flag: F
  index, retail_flag = bme_bmeequities_marketandorder_bmegate_v1_6.retail_flag.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Cancellation Market Member Message
bme_bmeequities_marketandorder_bmegate_v1_6.order_cancellation_market_member_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.order_cancellation_market_member_message, buffer(offset, 0))
    local index = bme_bmeequities_marketandorder_bmegate_v1_6.order_cancellation_market_member_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bme_bmeequities_marketandorder_bmegate_v1_6.order_cancellation_market_member_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bme_bmeequities_marketandorder_bmegate_v1_6.order_cancellation_market_member_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Quote Market Pre Transparency Information Message: Used by the Server to communicate information
-- about active quotes. In a session, a Quote is univoquely identified by its two orders:
-- SecurityCode and SecondaryOrderID (buy order) and SecondaryOrderID2 (sell order)

bme_bmeequities_marketandorder_bmegate_v1_6.quote_market_pre_transparency_information_message = {}

-- Size: Quote Market Pre Transparency Information Message
bme_bmeequities_marketandorder_bmegate_v1_6.quote_market_pre_transparency_information_message.size =
  bme_bmeequities_marketandorder_bmegate_v1_6.sequence_number.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.security_code.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.transaction_date_and_time.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.secondary_order_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.secondary_order_id_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.retail_flag.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.priority.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.price.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.display_qty.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.priority_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.price_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.display_qty_2.size

-- Display: Quote Market Pre Transparency Information Message
bme_bmeequities_marketandorder_bmegate_v1_6.quote_market_pre_transparency_information_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Quote Market Pre Transparency Information Message
bme_bmeequities_marketandorder_bmegate_v1_6.quote_market_pre_transparency_information_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number: U
  index, sequence_number = bme_bmeequities_marketandorder_bmegate_v1_6.sequence_number.dissect(buffer, index, packet, parent)

  -- Security Code: U
  index, security_code = bme_bmeequities_marketandorder_bmegate_v1_6.security_code.dissect(buffer, index, packet, parent)

  -- Transaction Date And Time: T
  index, transaction_date_and_time = bme_bmeequities_marketandorder_bmegate_v1_6.transaction_date_and_time.dissect(buffer, index, packet, parent)

  -- Secondary Order Id: U
  index, secondary_order_id = bme_bmeequities_marketandorder_bmegate_v1_6.secondary_order_id.dissect(buffer, index, packet, parent)

  -- Secondary Order Id 2: U
  index, secondary_order_id_2 = bme_bmeequities_marketandorder_bmegate_v1_6.secondary_order_id_2.dissect(buffer, index, packet, parent)

  -- Retail Flag: F
  index, retail_flag = bme_bmeequities_marketandorder_bmegate_v1_6.retail_flag.dissect(buffer, index, packet, parent)

  -- Priority: U
  index, priority = bme_bmeequities_marketandorder_bmegate_v1_6.priority.dissect(buffer, index, packet, parent)

  -- Price: P
  index, price = bme_bmeequities_marketandorder_bmegate_v1_6.price.dissect(buffer, index, packet, parent)

  -- Display Qty: Q
  index, display_qty = bme_bmeequities_marketandorder_bmegate_v1_6.display_qty.dissect(buffer, index, packet, parent)

  -- Priority 2: U
  index, priority_2 = bme_bmeequities_marketandorder_bmegate_v1_6.priority_2.dissect(buffer, index, packet, parent)

  -- Price 2: P
  index, price_2 = bme_bmeequities_marketandorder_bmegate_v1_6.price_2.dissect(buffer, index, packet, parent)

  -- Display Qty 2: Q
  index, display_qty_2 = bme_bmeequities_marketandorder_bmegate_v1_6.display_qty_2.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Quote Market Pre Transparency Information Message
bme_bmeequities_marketandorder_bmegate_v1_6.quote_market_pre_transparency_information_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.quote_market_pre_transparency_information_message, buffer(offset, 0))
    local index = bme_bmeequities_marketandorder_bmegate_v1_6.quote_market_pre_transparency_information_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bme_bmeequities_marketandorder_bmegate_v1_6.quote_market_pre_transparency_information_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bme_bmeequities_marketandorder_bmegate_v1_6.quote_market_pre_transparency_information_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Market Pre Transparency Information Message: Used by the Server to communicate information
-- about all active visible orders. During a session, any order is uniquely identified by the
-- SecondaryOrderID

bme_bmeequities_marketandorder_bmegate_v1_6.order_market_pre_transparency_information_message = {}

-- Size: Order Market Pre Transparency Information Message
bme_bmeequities_marketandorder_bmegate_v1_6.order_market_pre_transparency_information_message.size =
  bme_bmeequities_marketandorder_bmegate_v1_6.sequence_number.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.security_code.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.transaction_date_and_time.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.secondary_order_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.entry_date.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.retail_flag.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.side.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.priority.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.price.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.display_qty.size

-- Display: Order Market Pre Transparency Information Message
bme_bmeequities_marketandorder_bmegate_v1_6.order_market_pre_transparency_information_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Market Pre Transparency Information Message
bme_bmeequities_marketandorder_bmegate_v1_6.order_market_pre_transparency_information_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number: U
  index, sequence_number = bme_bmeequities_marketandorder_bmegate_v1_6.sequence_number.dissect(buffer, index, packet, parent)

  -- Security Code: U
  index, security_code = bme_bmeequities_marketandorder_bmegate_v1_6.security_code.dissect(buffer, index, packet, parent)

  -- Transaction Date And Time: T
  index, transaction_date_and_time = bme_bmeequities_marketandorder_bmegate_v1_6.transaction_date_and_time.dissect(buffer, index, packet, parent)

  -- Secondary Order Id: U
  index, secondary_order_id = bme_bmeequities_marketandorder_bmegate_v1_6.secondary_order_id.dissect(buffer, index, packet, parent)

  -- Entry Date: D
  index, entry_date = bme_bmeequities_marketandorder_bmegate_v1_6.entry_date.dissect(buffer, index, packet, parent)

  -- Retail Flag: F
  index, retail_flag = bme_bmeequities_marketandorder_bmegate_v1_6.retail_flag.dissect(buffer, index, packet, parent)

  -- Side: C
  index, side = bme_bmeequities_marketandorder_bmegate_v1_6.side.dissect(buffer, index, packet, parent)

  -- Priority: U
  index, priority = bme_bmeequities_marketandorder_bmegate_v1_6.priority.dissect(buffer, index, packet, parent)

  -- Price: P
  index, price = bme_bmeequities_marketandorder_bmegate_v1_6.price.dissect(buffer, index, packet, parent)

  -- Display Qty: Q
  index, display_qty = bme_bmeequities_marketandorder_bmegate_v1_6.display_qty.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Market Pre Transparency Information Message
bme_bmeequities_marketandorder_bmegate_v1_6.order_market_pre_transparency_information_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.order_market_pre_transparency_information_message, buffer(offset, 0))
    local index = bme_bmeequities_marketandorder_bmegate_v1_6.order_market_pre_transparency_information_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bme_bmeequities_marketandorder_bmegate_v1_6.order_market_pre_transparency_information_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bme_bmeequities_marketandorder_bmegate_v1_6.order_market_pre_transparency_information_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Book Clear Message: Message sent by the UDP full-depth server whenever the information
-- about order prices must be reset. In particular, it is sent by the server when the trading mode
-- changes from auction to open market and vice versa

bme_bmeequities_marketandorder_bmegate_v1_6.order_book_clear_message = {}

-- Size: Order Book Clear Message
bme_bmeequities_marketandorder_bmegate_v1_6.order_book_clear_message.size =
  bme_bmeequities_marketandorder_bmegate_v1_6.sequence_number.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.security_code.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.transaction_date_and_time.size

-- Display: Order Book Clear Message
bme_bmeequities_marketandorder_bmegate_v1_6.order_book_clear_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Book Clear Message
bme_bmeequities_marketandorder_bmegate_v1_6.order_book_clear_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number: U
  index, sequence_number = bme_bmeequities_marketandorder_bmegate_v1_6.sequence_number.dissect(buffer, index, packet, parent)

  -- Security Code: U
  index, security_code = bme_bmeequities_marketandorder_bmegate_v1_6.security_code.dissect(buffer, index, packet, parent)

  -- Transaction Date And Time: T
  index, transaction_date_and_time = bme_bmeequities_marketandorder_bmegate_v1_6.transaction_date_and_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Book Clear Message
bme_bmeequities_marketandorder_bmegate_v1_6.order_book_clear_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.order_book_clear_message, buffer(offset, 0))
    local index = bme_bmeequities_marketandorder_bmegate_v1_6.order_book_clear_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bme_bmeequities_marketandorder_bmegate_v1_6.order_book_clear_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bme_bmeequities_marketandorder_bmegate_v1_6.order_book_clear_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Security Status Message: Message sent by the server to inform on the status of one security

bme_bmeequities_marketandorder_bmegate_v1_6.security_status_message = {}

-- Size: Security Status Message
bme_bmeequities_marketandorder_bmegate_v1_6.security_status_message.size =
  bme_bmeequities_marketandorder_bmegate_v1_6.sequence_number.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.security_code.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.transaction_date_and_time.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.reference_price.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.static_price.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.dynamic_price_oscilation_percentage.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.dynamic_range_multiplier.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.auction_trigger_price.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.auction_end_time.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.liquidative_value_date.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.bonus_warrants_with_active_bonus.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.security_trading_status.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.auction_origin.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.non_availability_reason.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.exemption_situation.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.block_oscilation_percentage.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.high_limit_price.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.low_limit_price.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.liquidative_value.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.static_range_type.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.order_static_range.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.block_static_range.size

-- Display: Security Status Message
bme_bmeequities_marketandorder_bmegate_v1_6.security_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Status Message
bme_bmeequities_marketandorder_bmegate_v1_6.security_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number: U
  index, sequence_number = bme_bmeequities_marketandorder_bmegate_v1_6.sequence_number.dissect(buffer, index, packet, parent)

  -- Security Code: U
  index, security_code = bme_bmeequities_marketandorder_bmegate_v1_6.security_code.dissect(buffer, index, packet, parent)

  -- Transaction Date And Time: T
  index, transaction_date_and_time = bme_bmeequities_marketandorder_bmegate_v1_6.transaction_date_and_time.dissect(buffer, index, packet, parent)

  -- Reference Price: P
  index, reference_price = bme_bmeequities_marketandorder_bmegate_v1_6.reference_price.dissect(buffer, index, packet, parent)

  -- Static Price: P
  index, static_price = bme_bmeequities_marketandorder_bmegate_v1_6.static_price.dissect(buffer, index, packet, parent)

  -- Dynamic Price Oscilation Percentage: R
  index, dynamic_price_oscilation_percentage = bme_bmeequities_marketandorder_bmegate_v1_6.dynamic_price_oscilation_percentage.dissect(buffer, index, packet, parent)

  -- Dynamic Range Multiplier: U
  index, dynamic_range_multiplier = bme_bmeequities_marketandorder_bmegate_v1_6.dynamic_range_multiplier.dissect(buffer, index, packet, parent)

  -- Auction Trigger Price: P
  index, auction_trigger_price = bme_bmeequities_marketandorder_bmegate_v1_6.auction_trigger_price.dissect(buffer, index, packet, parent)

  -- Auction End Time: T
  index, auction_end_time = bme_bmeequities_marketandorder_bmegate_v1_6.auction_end_time.dissect(buffer, index, packet, parent)

  -- Liquidative Value Date: D
  index, liquidative_value_date = bme_bmeequities_marketandorder_bmegate_v1_6.liquidative_value_date.dissect(buffer, index, packet, parent)

  -- Bonus Warrants With Active Bonus: F
  index, bonus_warrants_with_active_bonus = bme_bmeequities_marketandorder_bmegate_v1_6.bonus_warrants_with_active_bonus.dissect(buffer, index, packet, parent)

  -- Security Trading Status: U
  index, security_trading_status = bme_bmeequities_marketandorder_bmegate_v1_6.security_trading_status.dissect(buffer, index, packet, parent)

  -- Auction Origin: U
  index, auction_origin = bme_bmeequities_marketandorder_bmegate_v1_6.auction_origin.dissect(buffer, index, packet, parent)

  -- Non Availability Reason: U
  index, non_availability_reason = bme_bmeequities_marketandorder_bmegate_v1_6.non_availability_reason.dissect(buffer, index, packet, parent)

  -- Exemption Situation: C
  index, exemption_situation = bme_bmeequities_marketandorder_bmegate_v1_6.exemption_situation.dissect(buffer, index, packet, parent)

  -- Block Oscilation Percentage: R
  index, block_oscilation_percentage = bme_bmeequities_marketandorder_bmegate_v1_6.block_oscilation_percentage.dissect(buffer, index, packet, parent)

  -- High Limit Price: P
  index, high_limit_price = bme_bmeequities_marketandorder_bmegate_v1_6.high_limit_price.dissect(buffer, index, packet, parent)

  -- Low Limit Price: P
  index, low_limit_price = bme_bmeequities_marketandorder_bmegate_v1_6.low_limit_price.dissect(buffer, index, packet, parent)

  -- Liquidative Value: P
  index, liquidative_value = bme_bmeequities_marketandorder_bmegate_v1_6.liquidative_value.dissect(buffer, index, packet, parent)

  -- Static Range Type: C
  index, static_range_type = bme_bmeequities_marketandorder_bmegate_v1_6.static_range_type.dissect(buffer, index, packet, parent)

  -- Order Static Range: P
  index, order_static_range = bme_bmeequities_marketandorder_bmegate_v1_6.order_static_range.dissect(buffer, index, packet, parent)

  -- Block Static Range: P
  index, block_static_range = bme_bmeequities_marketandorder_bmegate_v1_6.block_static_range.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Security Status Message
bme_bmeequities_marketandorder_bmegate_v1_6.security_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.security_status_message, buffer(offset, 0))
    local index = bme_bmeequities_marketandorder_bmegate_v1_6.security_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bme_bmeequities_marketandorder_bmegate_v1_6.security_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bme_bmeequities_marketandorder_bmegate_v1_6.security_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Security List Update Report Message: Message sent by the server for reporting updates, during the
-- session, to the security definition

bme_bmeequities_marketandorder_bmegate_v1_6.security_list_update_report_message = {}

-- Size: Security List Update Report Message
bme_bmeequities_marketandorder_bmegate_v1_6.security_list_update_report_message.size =
  bme_bmeequities_marketandorder_bmegate_v1_6.sequence_number.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.market_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.market_segment_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.security_code.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.symbol.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.symbol_isin.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.fisn.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.issuer_lei.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.security_group.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.cfi_code.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.security_type.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.maturity_date.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.issue_date.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.contract_multiplier.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.li_spre.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.sst_ipre.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.li_spost.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.sst_ipost.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.liquid_instrument.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.admission_requested_by_issuer.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.min_trade_vol.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.round_lot.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.currency.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.modality_mask_b_4.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.security_description.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.trading_obligation.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.security_name.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.net_asset_value_identifier.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.security_sub_type.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.maturity_month_year.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.security_status.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.strike_price.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.strike_value.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.exercise_style.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.put_or_call.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.position_limit.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.nt_position_limit.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.issuer.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.cp_reg_type.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.barrier.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.last_trading_day.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.automatic_expiration.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.fee_type.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.barrier_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.trigger_barrier.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.trigger_upper_barrier.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.average_quarterly_turnover.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.trading_scope.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.sicav_counterparty_member.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.net_asset_value_indicator.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.reference_trading_venue.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.outstanding_capital.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.first_trading_date.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.settlement_system.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.number_of_decimals.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.number_of_holders.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.outstanding_shares.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.minimum_authorized_shares.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.minimum_capital.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.last_admission_date.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.barrier_return.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_manager.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.effective_amount_filters_routed_orders.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.order_number_of_decimals.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_class.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.master_fund_name.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_management_company.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_depository.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_category.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_minimum_subscription_amount.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_minimum_maintenance_amount.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_cut_off_time.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.nav_communication_term.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_number_of_decimals.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.commodity_derivative_indicator.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.double_volume_cap_reached.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.adt.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.base_product.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.sub_product.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.further_sub_product.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.adnt.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.price_tick_rule.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.underlying_symbol.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.underlying_isin.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.underlying_currency.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.minimum_display_qty.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.retail_service_flag.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.self_match_prevention.size

-- Display: Security List Update Report Message
bme_bmeequities_marketandorder_bmegate_v1_6.security_list_update_report_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security List Update Report Message
bme_bmeequities_marketandorder_bmegate_v1_6.security_list_update_report_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number: U
  index, sequence_number = bme_bmeequities_marketandorder_bmegate_v1_6.sequence_number.dissect(buffer, index, packet, parent)

  -- Market Id: C
  index, market_id = bme_bmeequities_marketandorder_bmegate_v1_6.market_id.dissect(buffer, index, packet, parent)

  -- Market Segment Id: C
  index, market_segment_id = bme_bmeequities_marketandorder_bmegate_v1_6.market_segment_id.dissect(buffer, index, packet, parent)

  -- Security Code: U
  index, security_code = bme_bmeequities_marketandorder_bmegate_v1_6.security_code.dissect(buffer, index, packet, parent)

  -- Symbol: C
  index, symbol = bme_bmeequities_marketandorder_bmegate_v1_6.symbol.dissect(buffer, index, packet, parent)

  -- Symbol Isin: C
  index, symbol_isin = bme_bmeequities_marketandorder_bmegate_v1_6.symbol_isin.dissect(buffer, index, packet, parent)

  -- Fisn: C
  index, fisn = bme_bmeequities_marketandorder_bmegate_v1_6.fisn.dissect(buffer, index, packet, parent)

  -- Issuer Lei: C
  index, issuer_lei = bme_bmeequities_marketandorder_bmegate_v1_6.issuer_lei.dissect(buffer, index, packet, parent)

  -- Security Group: C
  index, security_group = bme_bmeequities_marketandorder_bmegate_v1_6.security_group.dissect(buffer, index, packet, parent)

  -- Cfi Code: C
  index, cfi_code = bme_bmeequities_marketandorder_bmegate_v1_6.cfi_code.dissect(buffer, index, packet, parent)

  -- Security Type: C
  index, security_type = bme_bmeequities_marketandorder_bmegate_v1_6.security_type.dissect(buffer, index, packet, parent)

  -- Maturity Date: D
  index, maturity_date = bme_bmeequities_marketandorder_bmegate_v1_6.maturity_date.dissect(buffer, index, packet, parent)

  -- Issue Date: D
  index, issue_date = bme_bmeequities_marketandorder_bmegate_v1_6.issue_date.dissect(buffer, index, packet, parent)

  -- Contract Multiplier: A
  index, contract_multiplier = bme_bmeequities_marketandorder_bmegate_v1_6.contract_multiplier.dissect(buffer, index, packet, parent)

  -- Li Spre: A
  index, li_spre = bme_bmeequities_marketandorder_bmegate_v1_6.li_spre.dissect(buffer, index, packet, parent)

  -- Sst Ipre: A
  index, sst_ipre = bme_bmeequities_marketandorder_bmegate_v1_6.sst_ipre.dissect(buffer, index, packet, parent)

  -- Li Spost: A
  index, li_spost = bme_bmeequities_marketandorder_bmegate_v1_6.li_spost.dissect(buffer, index, packet, parent)

  -- Sst Ipost: A
  index, sst_ipost = bme_bmeequities_marketandorder_bmegate_v1_6.sst_ipost.dissect(buffer, index, packet, parent)

  -- Liquid Instrument: F
  index, liquid_instrument = bme_bmeequities_marketandorder_bmegate_v1_6.liquid_instrument.dissect(buffer, index, packet, parent)

  -- Admission Requested By Issuer: F
  index, admission_requested_by_issuer = bme_bmeequities_marketandorder_bmegate_v1_6.admission_requested_by_issuer.dissect(buffer, index, packet, parent)

  -- Min Trade Vol: Q
  index, min_trade_vol = bme_bmeequities_marketandorder_bmegate_v1_6.min_trade_vol.dissect(buffer, index, packet, parent)

  -- Round Lot: Q
  index, round_lot = bme_bmeequities_marketandorder_bmegate_v1_6.round_lot.dissect(buffer, index, packet, parent)

  -- Currency: C
  index, currency = bme_bmeequities_marketandorder_bmegate_v1_6.currency.dissect(buffer, index, packet, parent)

  -- Modality Mask B 4: B
  index, modality_mask_b_4 = bme_bmeequities_marketandorder_bmegate_v1_6.modality_mask_b_4.dissect(buffer, index, packet, parent)

  -- Security Description: C
  index, security_description = bme_bmeequities_marketandorder_bmegate_v1_6.security_description.dissect(buffer, index, packet, parent)

  -- Trading Obligation: F
  index, trading_obligation = bme_bmeequities_marketandorder_bmegate_v1_6.trading_obligation.dissect(buffer, index, packet, parent)

  -- Security Name: C
  index, security_name = bme_bmeequities_marketandorder_bmegate_v1_6.security_name.dissect(buffer, index, packet, parent)

  -- Net Asset Value Identifier: C
  index, net_asset_value_identifier = bme_bmeequities_marketandorder_bmegate_v1_6.net_asset_value_identifier.dissect(buffer, index, packet, parent)

  -- Security Sub Type: C
  index, security_sub_type = bme_bmeequities_marketandorder_bmegate_v1_6.security_sub_type.dissect(buffer, index, packet, parent)

  -- Maturity Month Year: C
  index, maturity_month_year = bme_bmeequities_marketandorder_bmegate_v1_6.maturity_month_year.dissect(buffer, index, packet, parent)

  -- Security Status: C
  index, security_status = bme_bmeequities_marketandorder_bmegate_v1_6.security_status.dissect(buffer, index, packet, parent)

  -- Strike Price: P
  index, strike_price = bme_bmeequities_marketandorder_bmegate_v1_6.strike_price.dissect(buffer, index, packet, parent)

  -- Strike Value: A
  index, strike_value = bme_bmeequities_marketandorder_bmegate_v1_6.strike_value.dissect(buffer, index, packet, parent)

  -- Exercise Style: C
  index, exercise_style = bme_bmeequities_marketandorder_bmegate_v1_6.exercise_style.dissect(buffer, index, packet, parent)

  -- Put Or Call: C
  index, put_or_call = bme_bmeequities_marketandorder_bmegate_v1_6.put_or_call.dissect(buffer, index, packet, parent)

  -- Position Limit: A
  index, position_limit = bme_bmeequities_marketandorder_bmegate_v1_6.position_limit.dissect(buffer, index, packet, parent)

  -- Nt Position Limit: U
  index, nt_position_limit = bme_bmeequities_marketandorder_bmegate_v1_6.nt_position_limit.dissect(buffer, index, packet, parent)

  -- Issuer: C
  index, issuer = bme_bmeequities_marketandorder_bmegate_v1_6.issuer.dissect(buffer, index, packet, parent)

  -- Cp Reg Type: F
  index, cp_reg_type = bme_bmeequities_marketandorder_bmegate_v1_6.cp_reg_type.dissect(buffer, index, packet, parent)

  -- Barrier: P
  index, barrier = bme_bmeequities_marketandorder_bmegate_v1_6.barrier.dissect(buffer, index, packet, parent)

  -- Last Trading Day: D
  index, last_trading_day = bme_bmeequities_marketandorder_bmegate_v1_6.last_trading_day.dissect(buffer, index, packet, parent)

  -- Automatic Expiration: F
  index, automatic_expiration = bme_bmeequities_marketandorder_bmegate_v1_6.automatic_expiration.dissect(buffer, index, packet, parent)

  -- Fee Type: C
  index, fee_type = bme_bmeequities_marketandorder_bmegate_v1_6.fee_type.dissect(buffer, index, packet, parent)

  -- Barrier 2: P
  index, barrier_2 = bme_bmeequities_marketandorder_bmegate_v1_6.barrier_2.dissect(buffer, index, packet, parent)

  -- Trigger Barrier: P
  index, trigger_barrier = bme_bmeequities_marketandorder_bmegate_v1_6.trigger_barrier.dissect(buffer, index, packet, parent)

  -- Trigger Upper Barrier: P
  index, trigger_upper_barrier = bme_bmeequities_marketandorder_bmegate_v1_6.trigger_upper_barrier.dissect(buffer, index, packet, parent)

  -- Average Quarterly Turnover: A
  index, average_quarterly_turnover = bme_bmeequities_marketandorder_bmegate_v1_6.average_quarterly_turnover.dissect(buffer, index, packet, parent)

  -- Trading Scope: B
  index, trading_scope = bme_bmeequities_marketandorder_bmegate_v1_6.trading_scope.dissect(buffer, index, packet, parent)

  -- Sicav Counterparty Member: C
  index, sicav_counterparty_member = bme_bmeequities_marketandorder_bmegate_v1_6.sicav_counterparty_member.dissect(buffer, index, packet, parent)

  -- Net Asset Value Indicator: F
  index, net_asset_value_indicator = bme_bmeequities_marketandorder_bmegate_v1_6.net_asset_value_indicator.dissect(buffer, index, packet, parent)

  -- Reference Trading Venue: C
  index, reference_trading_venue = bme_bmeequities_marketandorder_bmegate_v1_6.reference_trading_venue.dissect(buffer, index, packet, parent)

  -- Outstanding Capital: A
  index, outstanding_capital = bme_bmeequities_marketandorder_bmegate_v1_6.outstanding_capital.dissect(buffer, index, packet, parent)

  -- First Trading Date: D
  index, first_trading_date = bme_bmeequities_marketandorder_bmegate_v1_6.first_trading_date.dissect(buffer, index, packet, parent)

  -- Settlement System: C
  index, settlement_system = bme_bmeequities_marketandorder_bmegate_v1_6.settlement_system.dissect(buffer, index, packet, parent)

  -- Number Of Decimals: U
  index, number_of_decimals = bme_bmeequities_marketandorder_bmegate_v1_6.number_of_decimals.dissect(buffer, index, packet, parent)

  -- Number Of Holders: U
  index, number_of_holders = bme_bmeequities_marketandorder_bmegate_v1_6.number_of_holders.dissect(buffer, index, packet, parent)

  -- Outstanding Shares: Q
  index, outstanding_shares = bme_bmeequities_marketandorder_bmegate_v1_6.outstanding_shares.dissect(buffer, index, packet, parent)

  -- Minimum Authorized Shares: Q
  index, minimum_authorized_shares = bme_bmeequities_marketandorder_bmegate_v1_6.minimum_authorized_shares.dissect(buffer, index, packet, parent)

  -- Minimum Capital: A
  index, minimum_capital = bme_bmeequities_marketandorder_bmegate_v1_6.minimum_capital.dissect(buffer, index, packet, parent)

  -- Last Admission Date: D
  index, last_admission_date = bme_bmeequities_marketandorder_bmegate_v1_6.last_admission_date.dissect(buffer, index, packet, parent)

  -- Barrier Return: P
  index, barrier_return = bme_bmeequities_marketandorder_bmegate_v1_6.barrier_return.dissect(buffer, index, packet, parent)

  -- Investment Fund Manager: C
  index, investment_fund_manager = bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_manager.dissect(buffer, index, packet, parent)

  -- Effective Amount Filters Routed Orders: A
  index, effective_amount_filters_routed_orders = bme_bmeequities_marketandorder_bmegate_v1_6.effective_amount_filters_routed_orders.dissect(buffer, index, packet, parent)

  -- Order Number Of Decimals: U
  index, order_number_of_decimals = bme_bmeequities_marketandorder_bmegate_v1_6.order_number_of_decimals.dissect(buffer, index, packet, parent)

  -- Investment Fund Class: F
  index, investment_fund_class = bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_class.dissect(buffer, index, packet, parent)

  -- Master Fund Name: C
  index, master_fund_name = bme_bmeequities_marketandorder_bmegate_v1_6.master_fund_name.dissect(buffer, index, packet, parent)

  -- Investment Fund Management Company: C
  index, investment_fund_management_company = bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_management_company.dissect(buffer, index, packet, parent)

  -- Investment Fund Depository: C
  index, investment_fund_depository = bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_depository.dissect(buffer, index, packet, parent)

  -- Investment Fund Category: C
  index, investment_fund_category = bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_category.dissect(buffer, index, packet, parent)

  -- Investment Fund Minimum Subscription Amount: A
  index, investment_fund_minimum_subscription_amount = bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_minimum_subscription_amount.dissect(buffer, index, packet, parent)

  -- Investment Fund Minimum Maintenance Amount: A
  index, investment_fund_minimum_maintenance_amount = bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_minimum_maintenance_amount.dissect(buffer, index, packet, parent)

  -- Investment Fund Cut Off Time: T
  index, investment_fund_cut_off_time = bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_cut_off_time.dissect(buffer, index, packet, parent)

  -- Nav Communication Term: C
  index, nav_communication_term = bme_bmeequities_marketandorder_bmegate_v1_6.nav_communication_term.dissect(buffer, index, packet, parent)

  -- Investment Fund Number Of Decimals: U
  index, investment_fund_number_of_decimals = bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_number_of_decimals.dissect(buffer, index, packet, parent)

  -- Commodity Derivative Indicator: C
  index, commodity_derivative_indicator = bme_bmeequities_marketandorder_bmegate_v1_6.commodity_derivative_indicator.dissect(buffer, index, packet, parent)

  -- Double Volume Cap Reached: F
  index, double_volume_cap_reached = bme_bmeequities_marketandorder_bmegate_v1_6.double_volume_cap_reached.dissect(buffer, index, packet, parent)

  -- Adt: A
  index, adt = bme_bmeequities_marketandorder_bmegate_v1_6.adt.dissect(buffer, index, packet, parent)

  -- Base Product: C
  index, base_product = bme_bmeequities_marketandorder_bmegate_v1_6.base_product.dissect(buffer, index, packet, parent)

  -- Sub Product: C
  index, sub_product = bme_bmeequities_marketandorder_bmegate_v1_6.sub_product.dissect(buffer, index, packet, parent)

  -- Further Sub Product: C
  index, further_sub_product = bme_bmeequities_marketandorder_bmegate_v1_6.further_sub_product.dissect(buffer, index, packet, parent)

  -- Adnt: A
  index, adnt = bme_bmeequities_marketandorder_bmegate_v1_6.adnt.dissect(buffer, index, packet, parent)

  -- Price Tick Rule: U
  index, price_tick_rule = bme_bmeequities_marketandorder_bmegate_v1_6.price_tick_rule.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: C
  index, underlying_symbol = bme_bmeequities_marketandorder_bmegate_v1_6.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Underlying Isin: C
  index, underlying_isin = bme_bmeequities_marketandorder_bmegate_v1_6.underlying_isin.dissect(buffer, index, packet, parent)

  -- Underlying Currency: C
  index, underlying_currency = bme_bmeequities_marketandorder_bmegate_v1_6.underlying_currency.dissect(buffer, index, packet, parent)

  -- Minimum Display Qty: Q
  index, minimum_display_qty = bme_bmeequities_marketandorder_bmegate_v1_6.minimum_display_qty.dissect(buffer, index, packet, parent)

  -- Retail Service Flag: F
  index, retail_service_flag = bme_bmeequities_marketandorder_bmegate_v1_6.retail_service_flag.dissect(buffer, index, packet, parent)

  -- Self Match Prevention: F
  index, self_match_prevention = bme_bmeequities_marketandorder_bmegate_v1_6.self_match_prevention.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Security List Update Report Message
bme_bmeequities_marketandorder_bmegate_v1_6.security_list_update_report_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.security_list_update_report_message, buffer(offset, 0))
    local index = bme_bmeequities_marketandorder_bmegate_v1_6.security_list_update_report_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bme_bmeequities_marketandorder_bmegate_v1_6.security_list_update_report_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bme_bmeequities_marketandorder_bmegate_v1_6.security_list_update_report_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Security List Message: Message sent by the server to provide the definition of one security. It
-- shares the same layout as the Security List Update Report message, but with a different Message
-- Type

bme_bmeequities_marketandorder_bmegate_v1_6.security_list_message = {}

-- Size: Security List Message
bme_bmeequities_marketandorder_bmegate_v1_6.security_list_message.size =
  bme_bmeequities_marketandorder_bmegate_v1_6.sequence_number.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.market_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.market_segment_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.security_code.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.symbol.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.symbol_isin.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.fisn.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.issuer_lei.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.security_group.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.cfi_code.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.security_type.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.maturity_date.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.issue_date.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.contract_multiplier.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.li_spre.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.sst_ipre.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.li_spost.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.sst_ipost.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.liquid_instrument.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.admission_requested_by_issuer.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.min_trade_vol.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.round_lot.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.currency.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.modality_mask_b_4.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.security_description.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.trading_obligation.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.security_name.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.net_asset_value_identifier.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.security_sub_type.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.maturity_month_year.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.security_status.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.strike_price.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.strike_value.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.exercise_style.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.put_or_call.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.position_limit.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.nt_position_limit.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.issuer.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.cp_reg_type.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.barrier.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.last_trading_day.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.automatic_expiration.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.fee_type.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.barrier_2.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.trigger_barrier.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.trigger_upper_barrier.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.average_quarterly_turnover.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.trading_scope.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.sicav_counterparty_member.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.net_asset_value_indicator.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.reference_trading_venue.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.outstanding_capital.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.first_trading_date.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.settlement_system.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.number_of_decimals.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.number_of_holders.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.outstanding_shares.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.minimum_authorized_shares.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.minimum_capital.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.last_admission_date.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.barrier_return.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_manager.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.effective_amount_filters_routed_orders.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.order_number_of_decimals.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_class.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.master_fund_name.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_management_company.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_depository.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_category.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_minimum_subscription_amount.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_minimum_maintenance_amount.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_cut_off_time.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.nav_communication_term.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_number_of_decimals.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.commodity_derivative_indicator.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.double_volume_cap_reached.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.adt.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.base_product.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.sub_product.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.further_sub_product.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.adnt.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.price_tick_rule.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.underlying_symbol.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.underlying_isin.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.underlying_currency.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.minimum_display_qty.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.retail_service_flag.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.self_match_prevention.size

-- Display: Security List Message
bme_bmeequities_marketandorder_bmegate_v1_6.security_list_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security List Message
bme_bmeequities_marketandorder_bmegate_v1_6.security_list_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number: U
  index, sequence_number = bme_bmeequities_marketandorder_bmegate_v1_6.sequence_number.dissect(buffer, index, packet, parent)

  -- Market Id: C
  index, market_id = bme_bmeequities_marketandorder_bmegate_v1_6.market_id.dissect(buffer, index, packet, parent)

  -- Market Segment Id: C
  index, market_segment_id = bme_bmeequities_marketandorder_bmegate_v1_6.market_segment_id.dissect(buffer, index, packet, parent)

  -- Security Code: U
  index, security_code = bme_bmeequities_marketandorder_bmegate_v1_6.security_code.dissect(buffer, index, packet, parent)

  -- Symbol: C
  index, symbol = bme_bmeequities_marketandorder_bmegate_v1_6.symbol.dissect(buffer, index, packet, parent)

  -- Symbol Isin: C
  index, symbol_isin = bme_bmeequities_marketandorder_bmegate_v1_6.symbol_isin.dissect(buffer, index, packet, parent)

  -- Fisn: C
  index, fisn = bme_bmeequities_marketandorder_bmegate_v1_6.fisn.dissect(buffer, index, packet, parent)

  -- Issuer Lei: C
  index, issuer_lei = bme_bmeequities_marketandorder_bmegate_v1_6.issuer_lei.dissect(buffer, index, packet, parent)

  -- Security Group: C
  index, security_group = bme_bmeequities_marketandorder_bmegate_v1_6.security_group.dissect(buffer, index, packet, parent)

  -- Cfi Code: C
  index, cfi_code = bme_bmeequities_marketandorder_bmegate_v1_6.cfi_code.dissect(buffer, index, packet, parent)

  -- Security Type: C
  index, security_type = bme_bmeequities_marketandorder_bmegate_v1_6.security_type.dissect(buffer, index, packet, parent)

  -- Maturity Date: D
  index, maturity_date = bme_bmeequities_marketandorder_bmegate_v1_6.maturity_date.dissect(buffer, index, packet, parent)

  -- Issue Date: D
  index, issue_date = bme_bmeequities_marketandorder_bmegate_v1_6.issue_date.dissect(buffer, index, packet, parent)

  -- Contract Multiplier: A
  index, contract_multiplier = bme_bmeequities_marketandorder_bmegate_v1_6.contract_multiplier.dissect(buffer, index, packet, parent)

  -- Li Spre: A
  index, li_spre = bme_bmeequities_marketandorder_bmegate_v1_6.li_spre.dissect(buffer, index, packet, parent)

  -- Sst Ipre: A
  index, sst_ipre = bme_bmeequities_marketandorder_bmegate_v1_6.sst_ipre.dissect(buffer, index, packet, parent)

  -- Li Spost: A
  index, li_spost = bme_bmeequities_marketandorder_bmegate_v1_6.li_spost.dissect(buffer, index, packet, parent)

  -- Sst Ipost: A
  index, sst_ipost = bme_bmeequities_marketandorder_bmegate_v1_6.sst_ipost.dissect(buffer, index, packet, parent)

  -- Liquid Instrument: F
  index, liquid_instrument = bme_bmeequities_marketandorder_bmegate_v1_6.liquid_instrument.dissect(buffer, index, packet, parent)

  -- Admission Requested By Issuer: F
  index, admission_requested_by_issuer = bme_bmeequities_marketandorder_bmegate_v1_6.admission_requested_by_issuer.dissect(buffer, index, packet, parent)

  -- Min Trade Vol: Q
  index, min_trade_vol = bme_bmeequities_marketandorder_bmegate_v1_6.min_trade_vol.dissect(buffer, index, packet, parent)

  -- Round Lot: Q
  index, round_lot = bme_bmeequities_marketandorder_bmegate_v1_6.round_lot.dissect(buffer, index, packet, parent)

  -- Currency: C
  index, currency = bme_bmeequities_marketandorder_bmegate_v1_6.currency.dissect(buffer, index, packet, parent)

  -- Modality Mask B 4: B
  index, modality_mask_b_4 = bme_bmeequities_marketandorder_bmegate_v1_6.modality_mask_b_4.dissect(buffer, index, packet, parent)

  -- Security Description: C
  index, security_description = bme_bmeequities_marketandorder_bmegate_v1_6.security_description.dissect(buffer, index, packet, parent)

  -- Trading Obligation: F
  index, trading_obligation = bme_bmeequities_marketandorder_bmegate_v1_6.trading_obligation.dissect(buffer, index, packet, parent)

  -- Security Name: C
  index, security_name = bme_bmeequities_marketandorder_bmegate_v1_6.security_name.dissect(buffer, index, packet, parent)

  -- Net Asset Value Identifier: C
  index, net_asset_value_identifier = bme_bmeequities_marketandorder_bmegate_v1_6.net_asset_value_identifier.dissect(buffer, index, packet, parent)

  -- Security Sub Type: C
  index, security_sub_type = bme_bmeequities_marketandorder_bmegate_v1_6.security_sub_type.dissect(buffer, index, packet, parent)

  -- Maturity Month Year: C
  index, maturity_month_year = bme_bmeequities_marketandorder_bmegate_v1_6.maturity_month_year.dissect(buffer, index, packet, parent)

  -- Security Status: C
  index, security_status = bme_bmeequities_marketandorder_bmegate_v1_6.security_status.dissect(buffer, index, packet, parent)

  -- Strike Price: P
  index, strike_price = bme_bmeequities_marketandorder_bmegate_v1_6.strike_price.dissect(buffer, index, packet, parent)

  -- Strike Value: A
  index, strike_value = bme_bmeequities_marketandorder_bmegate_v1_6.strike_value.dissect(buffer, index, packet, parent)

  -- Exercise Style: C
  index, exercise_style = bme_bmeequities_marketandorder_bmegate_v1_6.exercise_style.dissect(buffer, index, packet, parent)

  -- Put Or Call: C
  index, put_or_call = bme_bmeequities_marketandorder_bmegate_v1_6.put_or_call.dissect(buffer, index, packet, parent)

  -- Position Limit: A
  index, position_limit = bme_bmeequities_marketandorder_bmegate_v1_6.position_limit.dissect(buffer, index, packet, parent)

  -- Nt Position Limit: U
  index, nt_position_limit = bme_bmeequities_marketandorder_bmegate_v1_6.nt_position_limit.dissect(buffer, index, packet, parent)

  -- Issuer: C
  index, issuer = bme_bmeequities_marketandorder_bmegate_v1_6.issuer.dissect(buffer, index, packet, parent)

  -- Cp Reg Type: F
  index, cp_reg_type = bme_bmeequities_marketandorder_bmegate_v1_6.cp_reg_type.dissect(buffer, index, packet, parent)

  -- Barrier: P
  index, barrier = bme_bmeequities_marketandorder_bmegate_v1_6.barrier.dissect(buffer, index, packet, parent)

  -- Last Trading Day: D
  index, last_trading_day = bme_bmeequities_marketandorder_bmegate_v1_6.last_trading_day.dissect(buffer, index, packet, parent)

  -- Automatic Expiration: F
  index, automatic_expiration = bme_bmeequities_marketandorder_bmegate_v1_6.automatic_expiration.dissect(buffer, index, packet, parent)

  -- Fee Type: C
  index, fee_type = bme_bmeequities_marketandorder_bmegate_v1_6.fee_type.dissect(buffer, index, packet, parent)

  -- Barrier 2: P
  index, barrier_2 = bme_bmeequities_marketandorder_bmegate_v1_6.barrier_2.dissect(buffer, index, packet, parent)

  -- Trigger Barrier: P
  index, trigger_barrier = bme_bmeequities_marketandorder_bmegate_v1_6.trigger_barrier.dissect(buffer, index, packet, parent)

  -- Trigger Upper Barrier: P
  index, trigger_upper_barrier = bme_bmeequities_marketandorder_bmegate_v1_6.trigger_upper_barrier.dissect(buffer, index, packet, parent)

  -- Average Quarterly Turnover: A
  index, average_quarterly_turnover = bme_bmeequities_marketandorder_bmegate_v1_6.average_quarterly_turnover.dissect(buffer, index, packet, parent)

  -- Trading Scope: B
  index, trading_scope = bme_bmeequities_marketandorder_bmegate_v1_6.trading_scope.dissect(buffer, index, packet, parent)

  -- Sicav Counterparty Member: C
  index, sicav_counterparty_member = bme_bmeequities_marketandorder_bmegate_v1_6.sicav_counterparty_member.dissect(buffer, index, packet, parent)

  -- Net Asset Value Indicator: F
  index, net_asset_value_indicator = bme_bmeequities_marketandorder_bmegate_v1_6.net_asset_value_indicator.dissect(buffer, index, packet, parent)

  -- Reference Trading Venue: C
  index, reference_trading_venue = bme_bmeequities_marketandorder_bmegate_v1_6.reference_trading_venue.dissect(buffer, index, packet, parent)

  -- Outstanding Capital: A
  index, outstanding_capital = bme_bmeequities_marketandorder_bmegate_v1_6.outstanding_capital.dissect(buffer, index, packet, parent)

  -- First Trading Date: D
  index, first_trading_date = bme_bmeequities_marketandorder_bmegate_v1_6.first_trading_date.dissect(buffer, index, packet, parent)

  -- Settlement System: C
  index, settlement_system = bme_bmeequities_marketandorder_bmegate_v1_6.settlement_system.dissect(buffer, index, packet, parent)

  -- Number Of Decimals: U
  index, number_of_decimals = bme_bmeequities_marketandorder_bmegate_v1_6.number_of_decimals.dissect(buffer, index, packet, parent)

  -- Number Of Holders: U
  index, number_of_holders = bme_bmeequities_marketandorder_bmegate_v1_6.number_of_holders.dissect(buffer, index, packet, parent)

  -- Outstanding Shares: Q
  index, outstanding_shares = bme_bmeequities_marketandorder_bmegate_v1_6.outstanding_shares.dissect(buffer, index, packet, parent)

  -- Minimum Authorized Shares: Q
  index, minimum_authorized_shares = bme_bmeequities_marketandorder_bmegate_v1_6.minimum_authorized_shares.dissect(buffer, index, packet, parent)

  -- Minimum Capital: A
  index, minimum_capital = bme_bmeequities_marketandorder_bmegate_v1_6.minimum_capital.dissect(buffer, index, packet, parent)

  -- Last Admission Date: D
  index, last_admission_date = bme_bmeequities_marketandorder_bmegate_v1_6.last_admission_date.dissect(buffer, index, packet, parent)

  -- Barrier Return: P
  index, barrier_return = bme_bmeequities_marketandorder_bmegate_v1_6.barrier_return.dissect(buffer, index, packet, parent)

  -- Investment Fund Manager: C
  index, investment_fund_manager = bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_manager.dissect(buffer, index, packet, parent)

  -- Effective Amount Filters Routed Orders: A
  index, effective_amount_filters_routed_orders = bme_bmeequities_marketandorder_bmegate_v1_6.effective_amount_filters_routed_orders.dissect(buffer, index, packet, parent)

  -- Order Number Of Decimals: U
  index, order_number_of_decimals = bme_bmeequities_marketandorder_bmegate_v1_6.order_number_of_decimals.dissect(buffer, index, packet, parent)

  -- Investment Fund Class: F
  index, investment_fund_class = bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_class.dissect(buffer, index, packet, parent)

  -- Master Fund Name: C
  index, master_fund_name = bme_bmeequities_marketandorder_bmegate_v1_6.master_fund_name.dissect(buffer, index, packet, parent)

  -- Investment Fund Management Company: C
  index, investment_fund_management_company = bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_management_company.dissect(buffer, index, packet, parent)

  -- Investment Fund Depository: C
  index, investment_fund_depository = bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_depository.dissect(buffer, index, packet, parent)

  -- Investment Fund Category: C
  index, investment_fund_category = bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_category.dissect(buffer, index, packet, parent)

  -- Investment Fund Minimum Subscription Amount: A
  index, investment_fund_minimum_subscription_amount = bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_minimum_subscription_amount.dissect(buffer, index, packet, parent)

  -- Investment Fund Minimum Maintenance Amount: A
  index, investment_fund_minimum_maintenance_amount = bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_minimum_maintenance_amount.dissect(buffer, index, packet, parent)

  -- Investment Fund Cut Off Time: T
  index, investment_fund_cut_off_time = bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_cut_off_time.dissect(buffer, index, packet, parent)

  -- Nav Communication Term: C
  index, nav_communication_term = bme_bmeequities_marketandorder_bmegate_v1_6.nav_communication_term.dissect(buffer, index, packet, parent)

  -- Investment Fund Number Of Decimals: U
  index, investment_fund_number_of_decimals = bme_bmeequities_marketandorder_bmegate_v1_6.investment_fund_number_of_decimals.dissect(buffer, index, packet, parent)

  -- Commodity Derivative Indicator: C
  index, commodity_derivative_indicator = bme_bmeequities_marketandorder_bmegate_v1_6.commodity_derivative_indicator.dissect(buffer, index, packet, parent)

  -- Double Volume Cap Reached: F
  index, double_volume_cap_reached = bme_bmeequities_marketandorder_bmegate_v1_6.double_volume_cap_reached.dissect(buffer, index, packet, parent)

  -- Adt: A
  index, adt = bme_bmeequities_marketandorder_bmegate_v1_6.adt.dissect(buffer, index, packet, parent)

  -- Base Product: C
  index, base_product = bme_bmeequities_marketandorder_bmegate_v1_6.base_product.dissect(buffer, index, packet, parent)

  -- Sub Product: C
  index, sub_product = bme_bmeequities_marketandorder_bmegate_v1_6.sub_product.dissect(buffer, index, packet, parent)

  -- Further Sub Product: C
  index, further_sub_product = bme_bmeequities_marketandorder_bmegate_v1_6.further_sub_product.dissect(buffer, index, packet, parent)

  -- Adnt: A
  index, adnt = bme_bmeequities_marketandorder_bmegate_v1_6.adnt.dissect(buffer, index, packet, parent)

  -- Price Tick Rule: U
  index, price_tick_rule = bme_bmeequities_marketandorder_bmegate_v1_6.price_tick_rule.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: C
  index, underlying_symbol = bme_bmeequities_marketandorder_bmegate_v1_6.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Underlying Isin: C
  index, underlying_isin = bme_bmeequities_marketandorder_bmegate_v1_6.underlying_isin.dissect(buffer, index, packet, parent)

  -- Underlying Currency: C
  index, underlying_currency = bme_bmeequities_marketandorder_bmegate_v1_6.underlying_currency.dissect(buffer, index, packet, parent)

  -- Minimum Display Qty: Q
  index, minimum_display_qty = bme_bmeequities_marketandorder_bmegate_v1_6.minimum_display_qty.dissect(buffer, index, packet, parent)

  -- Retail Service Flag: F
  index, retail_service_flag = bme_bmeequities_marketandorder_bmegate_v1_6.retail_service_flag.dissect(buffer, index, packet, parent)

  -- Self Match Prevention: F
  index, self_match_prevention = bme_bmeequities_marketandorder_bmegate_v1_6.self_match_prevention.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Security List Message
bme_bmeequities_marketandorder_bmegate_v1_6.security_list_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.security_list_message, buffer(offset, 0))
    local index = bme_bmeequities_marketandorder_bmegate_v1_6.security_list_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bme_bmeequities_marketandorder_bmegate_v1_6.security_list_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bme_bmeequities_marketandorder_bmegate_v1_6.security_list_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Statistics Repeating Group: Repeating group of the Statistics message, one entry per data value,
-- DataCount entries

bme_bmeequities_marketandorder_bmegate_v1_6.statistics_repeating_group = {}

-- Size: Statistics Repeating Group
bme_bmeequities_marketandorder_bmegate_v1_6.statistics_repeating_group.size =
  bme_bmeequities_marketandorder_bmegate_v1_6.data_code.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.data_value.size

-- Display: Statistics Repeating Group
bme_bmeequities_marketandorder_bmegate_v1_6.statistics_repeating_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Statistics Repeating Group
bme_bmeequities_marketandorder_bmegate_v1_6.statistics_repeating_group.fields = function(buffer, offset, packet, parent, statistics_repeating_group_index)
  local index = offset

  -- Implicit Statistics Repeating Group Index
  if statistics_repeating_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.statistics_repeating_group_index, statistics_repeating_group_index)
    tree.set_generated(iteration)
  end

  -- Data Code: C
  index, data_code = bme_bmeequities_marketandorder_bmegate_v1_6.data_code.dissect(buffer, index, packet, parent)

  -- Data Value: 8 Byte Signed Fixed Width Integer
  index, data_value = bme_bmeequities_marketandorder_bmegate_v1_6.data_value.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Statistics Repeating Group
bme_bmeequities_marketandorder_bmegate_v1_6.statistics_repeating_group.dissect = function(buffer, offset, packet, parent, statistics_repeating_group_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.statistics_repeating_group, buffer(offset, 0))
    local index = bme_bmeequities_marketandorder_bmegate_v1_6.statistics_repeating_group.fields(buffer, offset, packet, parent, statistics_repeating_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bme_bmeequities_marketandorder_bmegate_v1_6.statistics_repeating_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bme_bmeequities_marketandorder_bmegate_v1_6.statistics_repeating_group.fields(buffer, offset, packet, parent, statistics_repeating_group_index)
  end
end

-- ***********************************************************************
-- Statistics Message: Message sent by the server to inform about closing prices and other
-- statistics

bme_bmeequities_marketandorder_bmegate_v1_6.statistics_message = {}

-- Calculate size of: Statistics Message
bme_bmeequities_marketandorder_bmegate_v1_6.statistics_message.size = function(buffer, offset)
  local index = 0

  index = index + bme_bmeequities_marketandorder_bmegate_v1_6.sequence_number.size

  index = index + bme_bmeequities_marketandorder_bmegate_v1_6.security_code.size

  index = index + bme_bmeequities_marketandorder_bmegate_v1_6.transaction_date_and_time.size

  index = index + bme_bmeequities_marketandorder_bmegate_v1_6.data_count.size

  -- Calculate field size from count
  local statistics_repeating_group_count = buffer(offset + index - 1, 1):uint()
  index = index + statistics_repeating_group_count * 9

  return index
end

-- Display: Statistics Message
bme_bmeequities_marketandorder_bmegate_v1_6.statistics_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Statistics Message
bme_bmeequities_marketandorder_bmegate_v1_6.statistics_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number: U
  index, sequence_number = bme_bmeequities_marketandorder_bmegate_v1_6.sequence_number.dissect(buffer, index, packet, parent)

  -- Security Code: U
  index, security_code = bme_bmeequities_marketandorder_bmegate_v1_6.security_code.dissect(buffer, index, packet, parent)

  -- Transaction Date And Time: T
  index, transaction_date_and_time = bme_bmeequities_marketandorder_bmegate_v1_6.transaction_date_and_time.dissect(buffer, index, packet, parent)

  -- Data Count: U
  index, data_count = bme_bmeequities_marketandorder_bmegate_v1_6.data_count.dissect(buffer, index, packet, parent)

  -- Repeating: Statistics Repeating Group
  for statistics_repeating_group_index = 1, data_count do
    index, statistics_repeating_group = bme_bmeequities_marketandorder_bmegate_v1_6.statistics_repeating_group.dissect(buffer, index, packet, parent, statistics_repeating_group_index)
  end

  return index
end

-- Dissect: Statistics Message
bme_bmeequities_marketandorder_bmegate_v1_6.statistics_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.statistics_message, buffer(offset, 0))
    local index = bme_bmeequities_marketandorder_bmegate_v1_6.statistics_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bme_bmeequities_marketandorder_bmegate_v1_6.statistics_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bme_bmeequities_marketandorder_bmegate_v1_6.statistics_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Security List Cancellation Report Message: Message sent by the server for cancelling previously
-- defined securities

bme_bmeequities_marketandorder_bmegate_v1_6.security_list_cancellation_report_message = {}

-- Size: Security List Cancellation Report Message
bme_bmeequities_marketandorder_bmegate_v1_6.security_list_cancellation_report_message.size =
  bme_bmeequities_marketandorder_bmegate_v1_6.sequence_number.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.market_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.market_segment_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.security_code.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.symbol.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.symbol_isin.size

-- Display: Security List Cancellation Report Message
bme_bmeequities_marketandorder_bmegate_v1_6.security_list_cancellation_report_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security List Cancellation Report Message
bme_bmeequities_marketandorder_bmegate_v1_6.security_list_cancellation_report_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number: U
  index, sequence_number = bme_bmeequities_marketandorder_bmegate_v1_6.sequence_number.dissect(buffer, index, packet, parent)

  -- Market Id: C
  index, market_id = bme_bmeequities_marketandorder_bmegate_v1_6.market_id.dissect(buffer, index, packet, parent)

  -- Market Segment Id: C
  index, market_segment_id = bme_bmeequities_marketandorder_bmegate_v1_6.market_segment_id.dissect(buffer, index, packet, parent)

  -- Security Code: U
  index, security_code = bme_bmeequities_marketandorder_bmegate_v1_6.security_code.dissect(buffer, index, packet, parent)

  -- Symbol: C
  index, symbol = bme_bmeequities_marketandorder_bmegate_v1_6.symbol.dissect(buffer, index, packet, parent)

  -- Symbol Isin: C
  index, symbol_isin = bme_bmeequities_marketandorder_bmegate_v1_6.symbol_isin.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Security List Cancellation Report Message
bme_bmeequities_marketandorder_bmegate_v1_6.security_list_cancellation_report_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.security_list_cancellation_report_message, buffer(offset, 0))
    local index = bme_bmeequities_marketandorder_bmegate_v1_6.security_list_cancellation_report_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bme_bmeequities_marketandorder_bmegate_v1_6.security_list_cancellation_report_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bme_bmeequities_marketandorder_bmegate_v1_6.security_list_cancellation_report_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- News Message: Used by the Server to communicate a Market Surveillance or system-wide text message

bme_bmeequities_marketandorder_bmegate_v1_6.news_message = {}

-- Size: News Message
bme_bmeequities_marketandorder_bmegate_v1_6.news_message.size =
  bme_bmeequities_marketandorder_bmegate_v1_6.sequence_number.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.news_text.size

-- Display: News Message
bme_bmeequities_marketandorder_bmegate_v1_6.news_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: News Message
bme_bmeequities_marketandorder_bmegate_v1_6.news_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number: U
  index, sequence_number = bme_bmeequities_marketandorder_bmegate_v1_6.sequence_number.dissect(buffer, index, packet, parent)

  -- News Text: C
  index, news_text = bme_bmeequities_marketandorder_bmegate_v1_6.news_text.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: News Message
bme_bmeequities_marketandorder_bmegate_v1_6.news_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.news_message, buffer(offset, 0))
    local index = bme_bmeequities_marketandorder_bmegate_v1_6.news_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bme_bmeequities_marketandorder_bmegate_v1_6.news_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bme_bmeequities_marketandorder_bmegate_v1_6.news_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trading Session Status Message: Sent by the server to inform about the session status in each
-- Trading Mode

bme_bmeequities_marketandorder_bmegate_v1_6.trading_session_status_message = {}

-- Size: Trading Session Status Message
bme_bmeequities_marketandorder_bmegate_v1_6.trading_session_status_message.size =
  bme_bmeequities_marketandorder_bmegate_v1_6.sequence_number.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.trading_session_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.trading_session_sub_id.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.trad_ses_status.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.transaction_date_and_time.size

-- Display: Trading Session Status Message
bme_bmeequities_marketandorder_bmegate_v1_6.trading_session_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trading Session Status Message
bme_bmeequities_marketandorder_bmegate_v1_6.trading_session_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number: U
  index, sequence_number = bme_bmeequities_marketandorder_bmegate_v1_6.sequence_number.dissect(buffer, index, packet, parent)

  -- Trading Session Id: U
  index, trading_session_id = bme_bmeequities_marketandorder_bmegate_v1_6.trading_session_id.dissect(buffer, index, packet, parent)

  -- Trading Session Sub Id: U
  index, trading_session_sub_id = bme_bmeequities_marketandorder_bmegate_v1_6.trading_session_sub_id.dissect(buffer, index, packet, parent)

  -- Trad Ses Status: U
  index, trad_ses_status = bme_bmeequities_marketandorder_bmegate_v1_6.trad_ses_status.dissect(buffer, index, packet, parent)

  -- Transaction Date And Time: T
  index, transaction_date_and_time = bme_bmeequities_marketandorder_bmegate_v1_6.transaction_date_and_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trading Session Status Message
bme_bmeequities_marketandorder_bmegate_v1_6.trading_session_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.trading_session_status_message, buffer(offset, 0))
    local index = bme_bmeequities_marketandorder_bmegate_v1_6.trading_session_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bme_bmeequities_marketandorder_bmegate_v1_6.trading_session_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bme_bmeequities_marketandorder_bmegate_v1_6.trading_session_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Reject Message: It may be sent by the server to inform about the rejection of an unsupported or
-- syntactically incorrect message. In the Reject message, the SequenceNumber of the previously
-- received message will be repeated

bme_bmeequities_marketandorder_bmegate_v1_6.reject_message = {}

-- Size: Reject Message
bme_bmeequities_marketandorder_bmegate_v1_6.reject_message.size =
  bme_bmeequities_marketandorder_bmegate_v1_6.sequence_number.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.session_reject_reason.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.text_c_58.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.msg_rejected_reference.size

-- Display: Reject Message
bme_bmeequities_marketandorder_bmegate_v1_6.reject_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Reject Message
bme_bmeequities_marketandorder_bmegate_v1_6.reject_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number: U
  index, sequence_number = bme_bmeequities_marketandorder_bmegate_v1_6.sequence_number.dissect(buffer, index, packet, parent)

  -- Session Reject Reason: U
  index, session_reject_reason = bme_bmeequities_marketandorder_bmegate_v1_6.session_reject_reason.dissect(buffer, index, packet, parent)

  -- Text C 58: C
  index, text_c_58 = bme_bmeequities_marketandorder_bmegate_v1_6.text_c_58.dissect(buffer, index, packet, parent)

  -- Msg Rejected Reference: (raw data)
  index, msg_rejected_reference = bme_bmeequities_marketandorder_bmegate_v1_6.msg_rejected_reference.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Reject Message
bme_bmeequities_marketandorder_bmegate_v1_6.reject_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.reject_message, buffer(offset, 0))
    local index = bme_bmeequities_marketandorder_bmegate_v1_6.reject_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bme_bmeequities_marketandorder_bmegate_v1_6.reject_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bme_bmeequities_marketandorder_bmegate_v1_6.reject_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Logout Message: The Logout message is used by the client application to request the end of a
-- session

bme_bmeequities_marketandorder_bmegate_v1_6.logout_message = {}

-- Display: Logout Message
bme_bmeequities_marketandorder_bmegate_v1_6.logout_message.display = function(packet, parent, length)
  return "Logout Message"
end


-- Dissect: Logout Message
bme_bmeequities_marketandorder_bmegate_v1_6.logout_message.dissect = function(buffer, offset, packet, parent)
  local display = bme_bmeequities_marketandorder_bmegate_v1_6.logout_message.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Logon Message: The Logon message is used to start a session by the client application

bme_bmeequities_marketandorder_bmegate_v1_6.logon_message = {}

-- Size: Logon Message
bme_bmeequities_marketandorder_bmegate_v1_6.logon_message.size =
  bme_bmeequities_marketandorder_bmegate_v1_6.username.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.password.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.software_name.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.expected_sequence_number.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.subscriptions.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.protocol_version.size

-- Display: Logon Message
bme_bmeequities_marketandorder_bmegate_v1_6.logon_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Logon Message
bme_bmeequities_marketandorder_bmegate_v1_6.logon_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Username: C
  index, username = bme_bmeequities_marketandorder_bmegate_v1_6.username.dissect(buffer, index, packet, parent)

  -- Password: C
  index, password = bme_bmeequities_marketandorder_bmegate_v1_6.password.dissect(buffer, index, packet, parent)

  -- Software Name: C
  index, software_name = bme_bmeequities_marketandorder_bmegate_v1_6.software_name.dissect(buffer, index, packet, parent)

  -- Expected Sequence Number: U
  index, expected_sequence_number = bme_bmeequities_marketandorder_bmegate_v1_6.expected_sequence_number.dissect(buffer, index, packet, parent)

  -- Subscriptions: B
  index, subscriptions = bme_bmeequities_marketandorder_bmegate_v1_6.subscriptions.dissect(buffer, index, packet, parent)

  -- Protocol Version: C
  index, protocol_version = bme_bmeequities_marketandorder_bmegate_v1_6.protocol_version.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Logon Message
bme_bmeequities_marketandorder_bmegate_v1_6.logon_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.logon_message, buffer(offset, 0))
    local index = bme_bmeequities_marketandorder_bmegate_v1_6.logon_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bme_bmeequities_marketandorder_bmegate_v1_6.logon_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bme_bmeequities_marketandorder_bmegate_v1_6.logon_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Network Status Message: Message sent by the server with information about the connectivity
-- between the Server and the central systems. In the Network Status message, the SequenceNumber of
-- the previously received message will be repeated

bme_bmeequities_marketandorder_bmegate_v1_6.network_status_message = {}

-- Size: Network Status Message
bme_bmeequities_marketandorder_bmegate_v1_6.network_status_message.size =
  bme_bmeequities_marketandorder_bmegate_v1_6.sequence_number.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.network_status_value.size

-- Display: Network Status Message
bme_bmeequities_marketandorder_bmegate_v1_6.network_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Network Status Message
bme_bmeequities_marketandorder_bmegate_v1_6.network_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number: U
  index, sequence_number = bme_bmeequities_marketandorder_bmegate_v1_6.sequence_number.dissect(buffer, index, packet, parent)

  -- Network Status Value: U
  index, network_status_value = bme_bmeequities_marketandorder_bmegate_v1_6.network_status_value.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Network Status Message
bme_bmeequities_marketandorder_bmegate_v1_6.network_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.network_status_message, buffer(offset, 0))
    local index = bme_bmeequities_marketandorder_bmegate_v1_6.network_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bme_bmeequities_marketandorder_bmegate_v1_6.network_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bme_bmeequities_marketandorder_bmegate_v1_6.network_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Heartbeat Message: The Heartbeat message is used by the Server to indicate that the communication
-- is active. In the Heartbeat message, the SequenceNumber of the previously received message will
-- be repeated

bme_bmeequities_marketandorder_bmegate_v1_6.heartbeat_message = {}

-- Size: Heartbeat Message
bme_bmeequities_marketandorder_bmegate_v1_6.heartbeat_message.size =
  bme_bmeequities_marketandorder_bmegate_v1_6.sequence_number.size

-- Display: Heartbeat Message
bme_bmeequities_marketandorder_bmegate_v1_6.heartbeat_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Heartbeat Message
bme_bmeequities_marketandorder_bmegate_v1_6.heartbeat_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number: U
  index, sequence_number = bme_bmeequities_marketandorder_bmegate_v1_6.sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Heartbeat Message
bme_bmeequities_marketandorder_bmegate_v1_6.heartbeat_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.heartbeat_message, buffer(offset, 0))
    local index = bme_bmeequities_marketandorder_bmegate_v1_6.heartbeat_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bme_bmeequities_marketandorder_bmegate_v1_6.heartbeat_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bme_bmeequities_marketandorder_bmegate_v1_6.heartbeat_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Logout Response Message: The Logout message is used by the Server to notify the end of a session,
-- whether it is solicited or unsolicited. It may also be the answer to a failed logon attempt (see
-- Logon message)

bme_bmeequities_marketandorder_bmegate_v1_6.logout_response_message = {}

-- Size: Logout Response Message
bme_bmeequities_marketandorder_bmegate_v1_6.logout_response_message.size =
  bme_bmeequities_marketandorder_bmegate_v1_6.sequence_number.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.logout_reason.size

-- Display: Logout Response Message
bme_bmeequities_marketandorder_bmegate_v1_6.logout_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Logout Response Message
bme_bmeequities_marketandorder_bmegate_v1_6.logout_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number: U
  index, sequence_number = bme_bmeequities_marketandorder_bmegate_v1_6.sequence_number.dissect(buffer, index, packet, parent)

  -- Logout Reason: U
  index, logout_reason = bme_bmeequities_marketandorder_bmegate_v1_6.logout_reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Logout Response Message
bme_bmeequities_marketandorder_bmegate_v1_6.logout_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.logout_response_message, buffer(offset, 0))
    local index = bme_bmeequities_marketandorder_bmegate_v1_6.logout_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bme_bmeequities_marketandorder_bmegate_v1_6.logout_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bme_bmeequities_marketandorder_bmegate_v1_6.logout_response_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Logon Response Message: The Logon Response message is used by the Server to accept a new session.
-- In this message the sequence number will always be 0

bme_bmeequities_marketandorder_bmegate_v1_6.logon_response_message = {}

-- Size: Logon Response Message
bme_bmeequities_marketandorder_bmegate_v1_6.logon_response_message.size =
  bme_bmeequities_marketandorder_bmegate_v1_6.sequence_number.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.heart_bt_int.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.protocol_version.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.test_production_ind.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.environment_code.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.session_date.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.expected_sequence_number.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.sequence_number_to.size

-- Display: Logon Response Message
bme_bmeequities_marketandorder_bmegate_v1_6.logon_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Logon Response Message
bme_bmeequities_marketandorder_bmegate_v1_6.logon_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number: U
  index, sequence_number = bme_bmeequities_marketandorder_bmegate_v1_6.sequence_number.dissect(buffer, index, packet, parent)

  -- Heart Bt Int: U
  index, heart_bt_int = bme_bmeequities_marketandorder_bmegate_v1_6.heart_bt_int.dissect(buffer, index, packet, parent)

  -- Protocol Version: C
  index, protocol_version = bme_bmeequities_marketandorder_bmegate_v1_6.protocol_version.dissect(buffer, index, packet, parent)

  -- Test Production Ind: C
  index, test_production_ind = bme_bmeequities_marketandorder_bmegate_v1_6.test_production_ind.dissect(buffer, index, packet, parent)

  -- Environment Code: C
  index, environment_code = bme_bmeequities_marketandorder_bmegate_v1_6.environment_code.dissect(buffer, index, packet, parent)

  -- Session Date: D
  index, session_date = bme_bmeequities_marketandorder_bmegate_v1_6.session_date.dissect(buffer, index, packet, parent)

  -- Expected Sequence Number: U
  index, expected_sequence_number = bme_bmeequities_marketandorder_bmegate_v1_6.expected_sequence_number.dissect(buffer, index, packet, parent)

  -- Sequence Number To: U
  index, sequence_number_to = bme_bmeequities_marketandorder_bmegate_v1_6.sequence_number_to.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Logon Response Message
bme_bmeequities_marketandorder_bmegate_v1_6.logon_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.logon_response_message, buffer(offset, 0))
    local index = bme_bmeequities_marketandorder_bmegate_v1_6.logon_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bme_bmeequities_marketandorder_bmegate_v1_6.logon_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bme_bmeequities_marketandorder_bmegate_v1_6.logon_response_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

bme_bmeequities_marketandorder_bmegate_v1_6.payload = {}

-- Dissect: Payload
bme_bmeequities_marketandorder_bmegate_v1_6.payload.dissect = function(buffer, offset, packet, parent, message_type)
  -- Dissect Logon Response Message
  if message_type == 0x08 then
    return bme_bmeequities_marketandorder_bmegate_v1_6.logon_response_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Logout Response Message
  if message_type == 0x0B then
    return bme_bmeequities_marketandorder_bmegate_v1_6.logout_response_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Heartbeat Message
  if message_type == 0x30 then
    return bme_bmeequities_marketandorder_bmegate_v1_6.heartbeat_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Network Status Message
  if message_type == 0x0A then
    return bme_bmeequities_marketandorder_bmegate_v1_6.network_status_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Logon Message
  if message_type == 0x41 then
    return bme_bmeequities_marketandorder_bmegate_v1_6.logon_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Logout Message
  if message_type == 0x35 then
    return bme_bmeequities_marketandorder_bmegate_v1_6.logout_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Reject Message
  if message_type == 0x0D then
    return bme_bmeequities_marketandorder_bmegate_v1_6.reject_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Trading Session Status Message
  if message_type == 0x68 then
    return bme_bmeequities_marketandorder_bmegate_v1_6.trading_session_status_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect News Message
  if message_type == 0x42 then
    return bme_bmeequities_marketandorder_bmegate_v1_6.news_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Security List Cancellation Report Message
  if message_type == 0x78 then
    return bme_bmeequities_marketandorder_bmegate_v1_6.security_list_cancellation_report_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Statistics Message
  if message_type == 0x84 then
    return bme_bmeequities_marketandorder_bmegate_v1_6.statistics_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Security List Message
  if message_type == 0x79 then
    return bme_bmeequities_marketandorder_bmegate_v1_6.security_list_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Security List Update Report Message
  if message_type == 0x80 then
    return bme_bmeequities_marketandorder_bmegate_v1_6.security_list_update_report_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Security Status Message
  if message_type == 0x66 then
    return bme_bmeequities_marketandorder_bmegate_v1_6.security_status_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Order Book Clear Message
  if message_type == 0x81 then
    return bme_bmeequities_marketandorder_bmegate_v1_6.order_book_clear_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Order Market Pre Transparency Information Message
  if message_type == 0x03 then
    return bme_bmeequities_marketandorder_bmegate_v1_6.order_market_pre_transparency_information_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Quote Market Pre Transparency Information Message
  if message_type == 0x07 then
    return bme_bmeequities_marketandorder_bmegate_v1_6.quote_market_pre_transparency_information_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Order Cancellation Market Member Message
  if message_type == 0x01 then
    return bme_bmeequities_marketandorder_bmegate_v1_6.order_cancellation_market_member_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Quote Cancellation Market Member Message
  if message_type == 0x05 then
    return bme_bmeequities_marketandorder_bmegate_v1_6.quote_cancellation_market_member_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Trade Market Post Transparency Information Top Of Book Message
  if message_type == 0x10 then
    return bme_bmeequities_marketandorder_bmegate_v1_6.trade_market_post_transparency_information_top_of_book_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Trade Trade Amendment Or Cancellation Message
  if message_type == 0x18 then
    return bme_bmeequities_marketandorder_bmegate_v1_6.trade_trade_amendment_or_cancellation_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Trade Market Post Transparency Information Full Depth Message
  if message_type == 0x11 then
    return bme_bmeequities_marketandorder_bmegate_v1_6.trade_market_post_transparency_information_full_depth_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Top Of Book Message
  if message_type == 0x82 then
    return bme_bmeequities_marketandorder_bmegate_v1_6.top_of_book_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Order And Quote Client Data Message
  if message_type == 0x6F then
    return bme_bmeequities_marketandorder_bmegate_v1_6.order_and_quote_client_data_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Simple New Order Message
  if message_type == 0x44 then
    return bme_bmeequities_marketandorder_bmegate_v1_6.simple_new_order_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Simple New Order With Client Data Message
  if message_type == 0x45 then
    return bme_bmeequities_marketandorder_bmegate_v1_6.simple_new_order_with_client_data_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Simple Order Modification Message
  if message_type == 0x47 then
    return bme_bmeequities_marketandorder_bmegate_v1_6.simple_order_modification_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Simple Order Modification With Client Data Message
  if message_type == 0x48 then
    return bme_bmeequities_marketandorder_bmegate_v1_6.simple_order_modification_with_client_data_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Order Cancellation Request Message
  if message_type == 0x46 then
    return bme_bmeequities_marketandorder_bmegate_v1_6.order_cancellation_request_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect New Quote Message
  if message_type == 0x53 then
    return bme_bmeequities_marketandorder_bmegate_v1_6.new_quote_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Quote Modification Request Message
  if message_type == 0x61 then
    return bme_bmeequities_marketandorder_bmegate_v1_6.quote_modification_request_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Quote Cancellation Request Message
  if message_type == 0x5A then
    return bme_bmeequities_marketandorder_bmegate_v1_6.quote_cancellation_request_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Mass Orderquote Cancellation Message
  if message_type == 0x71 then
    return bme_bmeequities_marketandorder_bmegate_v1_6.mass_orderquote_cancellation_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Order And Quote Client Data Parameters Ack Nack Message
  if message_type == 0x87 then
    return bme_bmeequities_marketandorder_bmegate_v1_6.order_and_quote_client_data_parameters_ack_nack_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Simple Order Status Message
  if message_type == 0x02 then
    return bme_bmeequities_marketandorder_bmegate_v1_6.simple_order_status_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Quote Status Message
  if message_type == 0x06 then
    return bme_bmeequities_marketandorder_bmegate_v1_6.quote_status_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Order Cancel Reject Message
  if message_type == 0x39 then
    return bme_bmeequities_marketandorder_bmegate_v1_6.order_cancel_reject_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Mass Orderquote Cancellation Completion Message
  if message_type == 0x72 then
    return bme_bmeequities_marketandorder_bmegate_v1_6.mass_orderquote_cancellation_completion_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Mass Orderquote Cancellation Reject Message
  if message_type == 0x73 then
    return bme_bmeequities_marketandorder_bmegate_v1_6.mass_orderquote_cancellation_reject_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Business Message Reject Message
  if message_type == 0x6A then
    return bme_bmeequities_marketandorder_bmegate_v1_6.business_message_reject_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Execution Private Information 2 Legs Message
  if message_type == 0x17 then
    return bme_bmeequities_marketandorder_bmegate_v1_6.execution_private_information_2_legs_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Trade Trade Amendment Or Cancellation 1 Leg Buy Private Information Message
  if message_type == 0x1A then
    return bme_bmeequities_marketandorder_bmegate_v1_6.trade_trade_amendment_or_cancellation_1_leg_buy_private_information_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Trade Trade Amendment Or Cancellation 1 Leg Sell Private Information Message
  if message_type == 0x1C then
    return bme_bmeequities_marketandorder_bmegate_v1_6.trade_trade_amendment_or_cancellation_1_leg_sell_private_information_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Trade Trade Amendment Or Cancellation 2 Legs Private Information Message
  if message_type == 0x1E then
    return bme_bmeequities_marketandorder_bmegate_v1_6.trade_trade_amendment_or_cancellation_2_legs_private_information_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Execution Private Information 1 Leg Buy Market Order Message
  if message_type == 0x13 then
    return bme_bmeequities_marketandorder_bmegate_v1_6.execution_private_information_1_leg_buy_market_order_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Execution Private Information 1 Leg Sell Market Order Message
  if message_type == 0x15 then
    return bme_bmeequities_marketandorder_bmegate_v1_6.execution_private_information_1_leg_sell_market_order_message.dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header: What every message carries, in either direction: its length and its type. Section
-- 2.1 gives a published message a third field, the sequence number that lets a listener continue an
-- interrupted session without gaps and without repeated messages, and the message tables state it
-- as the message's own first field - which is where it is declared, since a client's Logon, Replay
-- Request and Logout do not carry one

bme_bmeequities_marketandorder_bmegate_v1_6.message_header = {}

-- Size: Message Header
bme_bmeequities_marketandorder_bmegate_v1_6.message_header.size =
  bme_bmeequities_marketandorder_bmegate_v1_6.message_size.size + 
  bme_bmeequities_marketandorder_bmegate_v1_6.message_type.size

-- Display: Message Header
bme_bmeequities_marketandorder_bmegate_v1_6.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
bme_bmeequities_marketandorder_bmegate_v1_6.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Size: U
  index, message_size = bme_bmeequities_marketandorder_bmegate_v1_6.message_size.dissect(buffer, index, packet, parent)

  -- Message Type: U
  index, message_type = bme_bmeequities_marketandorder_bmegate_v1_6.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
bme_bmeequities_marketandorder_bmegate_v1_6.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.message_header, buffer(offset, 0))
    local index = bme_bmeequities_marketandorder_bmegate_v1_6.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bme_bmeequities_marketandorder_bmegate_v1_6.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bme_bmeequities_marketandorder_bmegate_v1_6.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message: Bme BmeGate Message

bme_bmeequities_marketandorder_bmegate_v1_6.message = {}

-- Display: Message
bme_bmeequities_marketandorder_bmegate_v1_6.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
bme_bmeequities_marketandorder_bmegate_v1_6.message.fields = function(buffer, offset, packet, parent, size_of_message)
  local index = offset

  -- Message Header: Struct of 2 fields
  index, message_header = bme_bmeequities_marketandorder_bmegate_v1_6.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 1, 1):uint()

  -- Payload: Runtime Type with 46 branches
  index = bme_bmeequities_marketandorder_bmegate_v1_6.payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message
bme_bmeequities_marketandorder_bmegate_v1_6.message.dissect = function(buffer, offset, packet, parent, size_of_message)
  local index = offset + size_of_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.fields.message, buffer(offset, 0))
    local decoded, failure = pcall(bme_bmeequities_marketandorder_bmegate_v1_6.message.fields, bounded, offset, packet, parent, size_of_message)
    if not decoded then
      undecoded(failure, parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_bme_bmeequities_marketandorder_bmegate_v1_6.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end
    tree.set_len(parent, size_of_message)
    local display = bme_bmeequities_marketandorder_bmegate_v1_6.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(bme_bmeequities_marketandorder_bmegate_v1_6.message.fields, bounded, offset, packet, parent, size_of_message)
    if not decoded then
      undecoded(failure, parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_bme_bmeequities_marketandorder_bmegate_v1_6.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end

    return index
  end
end

-- ***********************************************************************
-- Packet: A Bme binary feed carries no packet header of its own: section 2.1 states that every feed
-- is a series of sequenced messages, each stating its own length, so a segment holds whole messages
-- to its end

bme_bmeequities_marketandorder_bmegate_v1_6.packet = {}

-- Verify required size of Tcp packet
bme_bmeequities_marketandorder_bmegate_v1_6.packet.requiredsize = function(buffer)
  return buffer:len() >= bme_bmeequities_marketandorder_bmegate_v1_6.message_header.size
end

-- Dissect Packet
bme_bmeequities_marketandorder_bmegate_v1_6.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Message
  local end_of_payload = buffer:len()

  -- Message: Struct of 2 fields
  local message_index = 0
  while index < end_of_payload do
    message_index = message_index + 1
    local start_of_entry = index

    -- Stop where the payload ends inside the next size
    if index + 2 > end_of_payload then
      parent:add_proto_expert_info(omi_bme_bmeequities_marketandorder_bmegate_v1_6.experts.undecoded, "Message Size runs past the end of the payload")
      break
    end

    -- Dependency element: Message Size
    local message_size = buffer(index, 2):le_uint()

    -- Stop where the size cannot hold what it is read from
    if message_size < 3 then
      parent:add_proto_expert_info(omi_bme_bmeequities_marketandorder_bmegate_v1_6.experts.message_size_too_small, "Message of "..message_size.." bytes ends inside its Message Header")
      break
    end

    -- Runtime Size Of: Message
    index, message = bme_bmeequities_marketandorder_bmegate_v1_6.message.dissect(buffer, index, packet, parent, message_size)

    -- Stop where the entry read nothing, which would never reach the end
    if index <= start_of_entry then
      break
    end
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_bme_bmeequities_marketandorder_bmegate_v1_6.init()
end

-- Dissector for Bme BmeEquities MarketAndOrder BmeGate 1.6
function omi_bme_bmeequities_marketandorder_bmegate_v1_6.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_bme_bmeequities_marketandorder_bmegate_v1_6.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_bme_bmeequities_marketandorder_bmegate_v1_6, buffer(), omi_bme_bmeequities_marketandorder_bmegate_v1_6.description, "("..buffer:len().." Bytes)")
  return bme_bmeequities_marketandorder_bmegate_v1_6.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Packet: would its message dispatch accept this frame?
bme_bmeequities_marketandorder_bmegate_v1_6.packet.fingerprint = function(buffer)
  if buffer:len() < 3 then
    return false
  end

  local message_type = buffer(2, 1):uint()

  -- Logon Response Message
  if message_type == 0x08 then
    return true
  end

  -- Logout Response Message
  if message_type == 0x0B then
    return true
  end

  -- Heartbeat Message
  if message_type == 0x30 then
    return true
  end

  -- Network Status Message
  if message_type == 0x0A then
    return true
  end

  -- Logon Message
  if message_type == 0x41 then
    return true
  end

  -- Logout Message
  if message_type == 0x35 then
    return true
  end

  -- Reject Message
  if message_type == 0x0D then
    return true
  end

  -- Trading Session Status Message
  if message_type == 0x68 then
    return true
  end

  -- News Message
  if message_type == 0x42 then
    return true
  end

  -- Security List Cancellation Report Message
  if message_type == 0x78 then
    return true
  end

  -- Statistics Message
  if message_type == 0x84 then
    return true
  end

  -- Security List Message
  if message_type == 0x79 then
    return true
  end

  -- Security List Update Report Message
  if message_type == 0x80 then
    return true
  end

  -- Security Status Message
  if message_type == 0x66 then
    return true
  end

  -- Order Book Clear Message
  if message_type == 0x81 then
    return true
  end

  -- Order Market Pre Transparency Information Message
  if message_type == 0x03 then
    return true
  end

  -- Quote Market Pre Transparency Information Message
  if message_type == 0x07 then
    return true
  end

  -- Order Cancellation Market Member Message
  if message_type == 0x01 then
    return true
  end

  -- Quote Cancellation Market Member Message
  if message_type == 0x05 then
    return true
  end

  -- Trade Market Post Transparency Information Top Of Book Message
  if message_type == 0x10 then
    return true
  end

  -- Trade Trade Amendment Or Cancellation Message
  if message_type == 0x18 then
    return true
  end

  -- Trade Market Post Transparency Information Full Depth Message
  if message_type == 0x11 then
    return true
  end

  -- Top Of Book Message
  if message_type == 0x82 then
    return true
  end

  -- Order And Quote Client Data Message
  if message_type == 0x6F then
    return true
  end

  -- Simple New Order Message
  if message_type == 0x44 then
    return true
  end

  -- Simple New Order With Client Data Message
  if message_type == 0x45 then
    return true
  end

  -- Simple Order Modification Message
  if message_type == 0x47 then
    return true
  end

  -- Simple Order Modification With Client Data Message
  if message_type == 0x48 then
    return true
  end

  -- Order Cancellation Request Message
  if message_type == 0x46 then
    return true
  end

  -- New Quote Message
  if message_type == 0x53 then
    return true
  end

  -- Quote Modification Request Message
  if message_type == 0x61 then
    return true
  end

  -- Quote Cancellation Request Message
  if message_type == 0x5A then
    return true
  end

  -- Mass Orderquote Cancellation Message
  if message_type == 0x71 then
    return true
  end

  -- Order And Quote Client Data Parameters Ack Nack Message
  if message_type == 0x87 then
    return true
  end

  -- Simple Order Status Message
  if message_type == 0x02 then
    return true
  end

  -- Quote Status Message
  if message_type == 0x06 then
    return true
  end

  -- Order Cancel Reject Message
  if message_type == 0x39 then
    return true
  end

  -- Mass Orderquote Cancellation Completion Message
  if message_type == 0x72 then
    return true
  end

  -- Mass Orderquote Cancellation Reject Message
  if message_type == 0x73 then
    return true
  end

  -- Business Message Reject Message
  if message_type == 0x6A then
    return true
  end

  -- Execution Private Information 2 Legs Message
  if message_type == 0x17 then
    return true
  end

  -- Trade Trade Amendment Or Cancellation 1 Leg Buy Private Information Message
  if message_type == 0x1A then
    return true
  end

  -- Trade Trade Amendment Or Cancellation 1 Leg Sell Private Information Message
  if message_type == 0x1C then
    return true
  end

  -- Trade Trade Amendment Or Cancellation 2 Legs Private Information Message
  if message_type == 0x1E then
    return true
  end

  -- Execution Private Information 1 Leg Buy Market Order Message
  if message_type == 0x13 then
    return true
  end

  -- Execution Private Information 1 Leg Sell Market Order Message
  if message_type == 0x15 then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Bme BmeEquities MarketAndOrder BmeGate 1.6 (Tcp)
local function omi_bme_bmeequities_marketandorder_bmegate_v1_6_tcp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not bme_bmeequities_marketandorder_bmegate_v1_6.packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp packet message dispatch
  if not bme_bmeequities_marketandorder_bmegate_v1_6.packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_bme_bmeequities_marketandorder_bmegate_v1_6
  omi_bme_bmeequities_marketandorder_bmegate_v1_6.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Bme BmeEquities MarketAndOrder BmeGate 1.6
omi_bme_bmeequities_marketandorder_bmegate_v1_6:register_heuristic("tcp", omi_bme_bmeequities_marketandorder_bmegate_v1_6_tcp_heuristic)

-- Register Bme BmeEquities MarketAndOrder BmeGate 1.6 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_bme_bmeequities_marketandorder_bmegate_v1_6)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Bolsas y Mercados Españoles
--   Version: 1.6
--   Date: Friday, June 13, 2025
--   Specification: BMEGate binary protocol B1.6.pdf
--   Specification: BMEGate Codification Tables.pdf
--
-- Script:
--   Compiler: 2.0
--   License: GPL-2.0-or-later
--   Authors: Omi Developers
--
-- Copyright (c) 2026 Scaled Sources LLC.
--   https://www.scaledsources.com
--
-- This dissector code is contributed to The Open Markets Initiative under
-- the license noted above.
--   https://openmarketsinitiative.com
--
-- Protocol Compiler technologies used to produce this file are
-- the subject of patents owned by Scaled Sources LLC.  Those patent
-- rights are retained and are not transferred by this contribution:
--   https://patents.google.com/patent/US12101388B2/en
--   https://patents.google.com/patent/US20240419416A1/en
--   https://patents.google.com/patent/US20260368281A1/en
--
-----------------------------------------------------------------------
