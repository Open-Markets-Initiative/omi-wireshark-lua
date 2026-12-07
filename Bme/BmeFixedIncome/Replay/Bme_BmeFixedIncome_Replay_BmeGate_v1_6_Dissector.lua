-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Bme BmeFixedIncome Replay BmeGate 1.6 Protocol
local omi_bme_bmefixedincome_replay_bmegate_v1_6 = Proto("Omi.Bme.BmeFixedIncome.Replay.BmeGate.v1.6", "Bme BmeFixedIncome Replay BmeGate 1.6")

-- Protocol table
local bme_bmefixedincome_replay_bmegate_v1_6 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Bme BmeFixedIncome Replay BmeGate 1.6 Fields
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.accrued_interest_amt = ProtoField.new("Accrued Interest Amt", "bme.bmefixedincome.replay.bmegate.v1.6.accruedinterestamt", ftypes.DOUBLE, nil, nil, nil, "Accrued Interest amount")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.accrued_interest_calculation_procedure = ProtoField.new("Accrued Interest Calculation Procedure", "bme.bmefixedincome.replay.bmegate.v1.6.accruedinterestcalculationprocedure", ftypes.STRING)
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.accrued_interest_rate_p_8 = ProtoField.new("Accrued Interest Rate P 8", "bme.bmefixedincome.replay.bmegate.v1.6.accruedinterestratep8", ftypes.DOUBLE, nil, nil, nil, "Interest rate of coupon")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.accrued_interest_rate_r_8 = ProtoField.new("Accrued Interest Rate R 8", "bme.bmefixedincome.replay.bmegate.v1.6.accruedinterestrater8", ftypes.DOUBLE, nil, nil, nil, "Accrued Interest Rate")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.admission_requested_by_issuer = ProtoField.new("Admission Requested By Issuer", "bme.bmefixedincome.replay.bmegate.v1.6.admissionrequestedbyissuer", ftypes.UINT8, nil, nil, nil, "Security request for admission to trading by the issuer")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.algo_flag = ProtoField.new("Algo Flag", "bme.bmefixedincome.replay.bmegate.v1.6.algoflag", ftypes.UINT8, nil, nil, nil, "Algorithmic flag indicator")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.alive_volume = ProtoField.new("Alive Volume", "bme.bmefixedincome.replay.bmegate.v1.6.alivevolume", ftypes.DOUBLE)
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.alt_bid_px_1 = ProtoField.new("Alt Bid Px 1", "bme.bmefixedincome.replay.bmegate.v1.6.altbidpx1", ftypes.DOUBLE, nil, nil, nil, "Alternate buy price 1")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.alt_last_px = ProtoField.new("Alt Last Px", "bme.bmefixedincome.replay.bmegate.v1.6.altlastpx", ftypes.DOUBLE, nil, nil, nil, "Trade yield or percent of par")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.alt_price = ProtoField.new("Alt Price", "bme.bmefixedincome.replay.bmegate.v1.6.altprice", ftypes.DOUBLE, nil, nil, nil, "Yield or percent of par")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.alt_price_2 = ProtoField.new("Alt Price 2", "bme.bmefixedincome.replay.bmegate.v1.6.altprice2", ftypes.DOUBLE, nil, nil, nil, "Yield or percent of par")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.alt_sell_px_1 = ProtoField.new("Alt Sell Px 1", "bme.bmefixedincome.replay.bmegate.v1.6.altsellpx1", ftypes.DOUBLE, nil, nil, nil, "Alternate sell price 1")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.amended_trade_date = ProtoField.new("Amended Trade Date", "bme.bmefixedincome.replay.bmegate.v1.6.amendedtradedate", ftypes.INT32, nil, nil, nil, "Date of the amended/cancelled trade")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.amended_trade_type = ProtoField.new("Amended Trade Type", "bme.bmefixedincome.replay.bmegate.v1.6.amendedtradetype", ftypes.STRING, nil, nil, nil, "Trade type of the amended/cancelled trade")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.ask_orders_1 = ProtoField.new("Ask Orders 1", "bme.bmefixedincome.replay.bmegate.v1.6.askorders1", ftypes.UINT16, nil, nil, nil, "Sell number of orders")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.ask_orders_2 = ProtoField.new("Ask Orders 2", "bme.bmefixedincome.replay.bmegate.v1.6.askorders2", ftypes.UINT16, nil, nil, nil, "Sell number of orders level 2")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.ask_orders_3 = ProtoField.new("Ask Orders 3", "bme.bmefixedincome.replay.bmegate.v1.6.askorders3", ftypes.UINT16, nil, nil, nil, "Sell number of orders level 3")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.ask_orders_4 = ProtoField.new("Ask Orders 4", "bme.bmefixedincome.replay.bmegate.v1.6.askorders4", ftypes.UINT16, nil, nil, nil, "Sell number of orders level 4")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.ask_orders_5 = ProtoField.new("Ask Orders 5", "bme.bmefixedincome.replay.bmegate.v1.6.askorders5", ftypes.UINT16, nil, nil, nil, "Sell number of orders level 5")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.ask_px_1 = ProtoField.new("Ask Px 1", "bme.bmefixedincome.replay.bmegate.v1.6.askpx1", ftypes.DOUBLE, nil, nil, nil, "Sell price")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.ask_px_2 = ProtoField.new("Ask Px 2", "bme.bmefixedincome.replay.bmegate.v1.6.askpx2", ftypes.DOUBLE, nil, nil, nil, "Sell price level 2")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.ask_px_3 = ProtoField.new("Ask Px 3", "bme.bmefixedincome.replay.bmegate.v1.6.askpx3", ftypes.DOUBLE, nil, nil, nil, "Sell price level 3")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.ask_px_4 = ProtoField.new("Ask Px 4", "bme.bmefixedincome.replay.bmegate.v1.6.askpx4", ftypes.DOUBLE, nil, nil, nil, "Sell price level 4")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.ask_px_5 = ProtoField.new("Ask Px 5", "bme.bmefixedincome.replay.bmegate.v1.6.askpx5", ftypes.DOUBLE, nil, nil, nil, "Sell price level 5")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.ask_size_1 = ProtoField.new("Ask Size 1", "bme.bmefixedincome.replay.bmegate.v1.6.asksize1", ftypes.UINT32, nil, nil, nil, "Sell volume")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.ask_size_2 = ProtoField.new("Ask Size 2", "bme.bmefixedincome.replay.bmegate.v1.6.asksize2", ftypes.UINT32, nil, nil, nil, "Sell volume level 2")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.ask_size_3 = ProtoField.new("Ask Size 3", "bme.bmefixedincome.replay.bmegate.v1.6.asksize3", ftypes.UINT32, nil, nil, nil, "Sell volume level 3")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.ask_size_4 = ProtoField.new("Ask Size 4", "bme.bmefixedincome.replay.bmegate.v1.6.asksize4", ftypes.UINT32, nil, nil, nil, "Sell volume level 4")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.ask_size_5 = ProtoField.new("Ask Size 5", "bme.bmefixedincome.replay.bmegate.v1.6.asksize5", ftypes.UINT32, nil, nil, nil, "Sell volume level 5")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.benc_rfpt_flag = ProtoField.new("Benc Rfpt Flag", "bme.bmefixedincome.replay.bmegate.v1.6.bencrfptflag", ftypes.STRING, nil, nil, nil, "Benchmark or Reference Price Indicator MMT")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.benchmark = ProtoField.new("Benchmark", "bme.bmefixedincome.replay.bmegate.v1.6.benchmark", ftypes.UINT8)
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.benchmark_curve_points_units = ProtoField.new("Benchmark Curve Points Units", "bme.bmefixedincome.replay.bmegate.v1.6.benchmarkcurvepointsunits", ftypes.STRING, nil, nil, nil, "Benchmark Curve Point for Index term")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.benchmark_curve_points_value = ProtoField.new("Benchmark Curve Points Value", "bme.bmefixedincome.replay.bmegate.v1.6.benchmarkcurvepointsvalue", ftypes.UINT8, nil, nil, nil, "Benchmark Curve Point for Index term")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.benchmark_security_id = ProtoField.new("Benchmark Security Id", "bme.bmefixedincome.replay.bmegate.v1.6.benchmarksecurityid", ftypes.STRING)
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.bid_orders_1 = ProtoField.new("Bid Orders 1", "bme.bmefixedincome.replay.bmegate.v1.6.bidorders1", ftypes.UINT16, nil, nil, nil, "Buy number of orders")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.bid_orders_2 = ProtoField.new("Bid Orders 2", "bme.bmefixedincome.replay.bmegate.v1.6.bidorders2", ftypes.UINT16, nil, nil, nil, "Buy number of orders level 2")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.bid_orders_3 = ProtoField.new("Bid Orders 3", "bme.bmefixedincome.replay.bmegate.v1.6.bidorders3", ftypes.UINT16, nil, nil, nil, "Buy number of orders level 3")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.bid_orders_4 = ProtoField.new("Bid Orders 4", "bme.bmefixedincome.replay.bmegate.v1.6.bidorders4", ftypes.UINT16, nil, nil, nil, "Buy number of orders level 4")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.bid_orders_5 = ProtoField.new("Bid Orders 5", "bme.bmefixedincome.replay.bmegate.v1.6.bidorders5", ftypes.UINT16, nil, nil, nil, "Buy number of orders level 5")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.bid_px_1 = ProtoField.new("Bid Px 1", "bme.bmefixedincome.replay.bmegate.v1.6.bidpx1", ftypes.DOUBLE, nil, nil, nil, "Buy price")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.bid_px_2 = ProtoField.new("Bid Px 2", "bme.bmefixedincome.replay.bmegate.v1.6.bidpx2", ftypes.DOUBLE, nil, nil, nil, "Buy price level 2")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.bid_px_3 = ProtoField.new("Bid Px 3", "bme.bmefixedincome.replay.bmegate.v1.6.bidpx3", ftypes.DOUBLE, nil, nil, nil, "Buy price level 3")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.bid_px_4 = ProtoField.new("Bid Px 4", "bme.bmefixedincome.replay.bmegate.v1.6.bidpx4", ftypes.DOUBLE, nil, nil, nil, "Buy price level 4")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.bid_px_5 = ProtoField.new("Bid Px 5", "bme.bmefixedincome.replay.bmegate.v1.6.bidpx5", ftypes.DOUBLE, nil, nil, nil, "Buy price level 5")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.bid_size_1 = ProtoField.new("Bid Size 1", "bme.bmefixedincome.replay.bmegate.v1.6.bidsize1", ftypes.UINT32, nil, nil, nil, "Buy volume")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.bid_size_2 = ProtoField.new("Bid Size 2", "bme.bmefixedincome.replay.bmegate.v1.6.bidsize2", ftypes.UINT32, nil, nil, nil, "Buy volume level 2")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.bid_size_3 = ProtoField.new("Bid Size 3", "bme.bmefixedincome.replay.bmegate.v1.6.bidsize3", ftypes.UINT32, nil, nil, nil, "Buy volume level 3")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.bid_size_4 = ProtoField.new("Bid Size 4", "bme.bmefixedincome.replay.bmegate.v1.6.bidsize4", ftypes.UINT32, nil, nil, nil, "Buy volume level 4")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.bid_size_5 = ProtoField.new("Bid Size 5", "bme.bmefixedincome.replay.bmegate.v1.6.bidsize5", ftypes.UINT32, nil, nil, nil, "Buy volume level 5")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.block_static_range = ProtoField.new("Block Static Range", "bme.bmefixedincome.replay.bmegate.v1.6.blockstaticrange", ftypes.DOUBLE, nil, nil, nil, "Static range for parametrised blocks")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.bond_seniority = ProtoField.new("Bond Seniority", "bme.bmefixedincome.replay.bmegate.v1.6.bondseniority", ftypes.STRING)
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.buy_rf_qs_number = ProtoField.new("Buy Rf Qs Number", "bme.bmefixedincome.replay.bmegate.v1.6.buyrfqsnumber", ftypes.UINT16, nil, nil, nil, "Number of buying RFQs")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.calculation_method = ProtoField.new("Calculation Method", "bme.bmefixedincome.replay.bmegate.v1.6.calculationmethod", ftypes.STRING)
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.cfi_code = ProtoField.new("Cfi Code", "bme.bmefixedincome.replay.bmegate.v1.6.cficode", ftypes.STRING, nil, nil, nil, "CFICode")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.contract_multiplier = ProtoField.new("Contract Multiplier", "bme.bmefixedincome.replay.bmegate.v1.6.contractmultiplier", ftypes.DOUBLE, nil, nil, nil, "Conversion factor between price units and monetary units")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.coupon_payment_date = ProtoField.new("Coupon Payment Date", "bme.bmefixedincome.replay.bmegate.v1.6.couponpaymentdate", ftypes.INT32)
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.coupon_periodicity = ProtoField.new("Coupon Periodicity", "bme.bmefixedincome.replay.bmegate.v1.6.couponperiodicity", ftypes.UINT8, nil, nil, nil, "Coupon Periodicity in Number of Months")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.coupon_quotation = ProtoField.new("Coupon Quotation", "bme.bmefixedincome.replay.bmegate.v1.6.couponquotation", ftypes.UINT8)
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.coupon_rate = ProtoField.new("Coupon Rate", "bme.bmefixedincome.replay.bmegate.v1.6.couponrate", ftypes.DOUBLE)
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.coupon_type = ProtoField.new("Coupon Type", "bme.bmefixedincome.replay.bmegate.v1.6.coupontype", ftypes.STRING)
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.currency = ProtoField.new("Currency", "bme.bmefixedincome.replay.bmegate.v1.6.currency", ftypes.STRING, nil, nil, nil, "Currency code")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.data_code = ProtoField.new("Data Code", "bme.bmefixedincome.replay.bmegate.v1.6.datacode", ftypes.STRING, nil, nil, nil, "Data field code")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.data_count = ProtoField.new("Data Count", "bme.bmefixedincome.replay.bmegate.v1.6.datacount", ftypes.UINT8, nil, nil, nil, "Number of data values")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.data_value = ProtoField.new("Data Value", "bme.bmefixedincome.replay.bmegate.v1.6.datavalue", ftypes.INT64, nil, nil, nil, "Data field value. Its type follows DataCode: P (price, 6 implicit decimals) for D, d, G, H, h, M, Q, Z, z, j, k and n; V (volume, 6 implicit decimals) for J, V, v and W; A (amount, 4 implicit decimals) for E and e; R (rate, 4 implicit decimals) for l, m and R; U (unsigned integer) for f (0 if not end of session) and N")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.date_last_coupon_was_paid = ProtoField.new("Date Last Coupon Was Paid", "bme.bmefixedincome.replay.bmegate.v1.6.datelastcouponwaspaid", ftypes.INT32)
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.deferral_waiver = ProtoField.new("Deferral Waiver", "bme.bmefixedincome.replay.bmegate.v1.6.deferralwaiver", ftypes.STRING)
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.designation = ProtoField.new("Designation", "bme.bmefixedincome.replay.bmegate.v1.6.designation", ftypes.STRING, nil, nil, nil, "Trade situation")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.display_qty = ProtoField.new("Display Qty", "bme.bmefixedincome.replay.bmegate.v1.6.displayqty", ftypes.UINT32, nil, nil, nil, "Visible pending volume")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.display_qty_2 = ProtoField.new("Display Qty 2", "bme.bmefixedincome.replay.bmegate.v1.6.displayqty2", ftypes.UINT32, nil, nil, nil, "Visible pending volume")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.end_cash = ProtoField.new("End Cash", "bme.bmefixedincome.replay.bmegate.v1.6.endcash", ftypes.DOUBLE, nil, nil, nil, "Amount to be settled at the end of the Repo Trade")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.entry_date = ProtoField.new("Entry Date", "bme.bmefixedincome.replay.bmegate.v1.6.entrydate", ftypes.INT32, nil, nil, nil, "System order entry date (when System Order Number was assigned)")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.entry_date_2 = ProtoField.new("Entry Date 2", "bme.bmefixedincome.replay.bmegate.v1.6.entrydate2", ftypes.INT32, nil, nil, nil, "System order entry date (when System Order Number was assigned)")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.environment_code = ProtoField.new("Environment Code", "bme.bmefixedincome.replay.bmegate.v1.6.environmentcode", ftypes.STRING)
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.exec_ref_id = ProtoField.new("Exec Ref Id", "bme.bmefixedincome.replay.bmegate.v1.6.execrefid", ftypes.UINT32, nil, nil, nil, "System Trade Number of the amended/cancelled trade")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.expected_sequence_number = ProtoField.new("Expected Sequence Number", "bme.bmefixedincome.replay.bmegate.v1.6.expectedsequencenumber", ftypes.UINT32, nil, nil, nil, "Requested sequence number")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.facial = ProtoField.new("Facial", "bme.bmefixedincome.replay.bmegate.v1.6.facial", ftypes.DOUBLE)
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.first_trading_date = ProtoField.new("First Trading Date", "bme.bmefixedincome.replay.bmegate.v1.6.firsttradingdate", ftypes.INT32)
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.fisn = ProtoField.new("Fisn", "bme.bmefixedincome.replay.bmegate.v1.6.fisn", ftypes.STRING)
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.gross_trade_amt = ProtoField.new("Gross Trade Amt", "bme.bmefixedincome.replay.bmegate.v1.6.grosstradeamt", ftypes.DOUBLE, nil, nil, nil, "Premium / Trade amount")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.heart_bt_int = ProtoField.new("Heart Bt Int", "bme.bmefixedincome.replay.bmegate.v1.6.heartbtint", ftypes.UINT8, nil, nil, nil, "Interval at which messages are sent to verify the connection (Heartbeat message) expressed in seconds")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.high_limit_price = ProtoField.new("High Limit Price", "bme.bmefixedincome.replay.bmegate.v1.6.highlimitprice", ftypes.DOUBLE)
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.interest_accrual_date = ProtoField.new("Interest Accrual Date", "bme.bmefixedincome.replay.bmegate.v1.6.interestaccrualdate", ftypes.INT32, nil, nil, nil, "Start date for the coupon yield")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.ioi_price = ProtoField.new("Ioi Price", "bme.bmefixedincome.replay.bmegate.v1.6.ioiprice", ftypes.DOUBLE, nil, nil, nil, "Requested indicative price")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.ioi_qty = ProtoField.new("Ioi Qty", "bme.bmefixedincome.replay.bmegate.v1.6.ioiqty", ftypes.UINT32, nil, nil, nil, "Requested indicative volume")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.ioi_trans_type = ProtoField.new("Ioi Trans Type", "bme.bmefixedincome.replay.bmegate.v1.6.ioitranstype", ftypes.STRING, nil, nil, nil, "Message type")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.ioiid = ProtoField.new("Ioiid", "bme.bmefixedincome.replay.bmegate.v1.6.ioiid", ftypes.UINT32, nil, nil, nil, "RFQ identifier")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.issue_date = ProtoField.new("Issue Date", "bme.bmefixedincome.replay.bmegate.v1.6.issuedate", ftypes.INT32, nil, nil, nil, "Date security issued")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.issuer = ProtoField.new("Issuer", "bme.bmefixedincome.replay.bmegate.v1.6.issuer", ftypes.STRING)
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.issuer_lei = ProtoField.new("Issuer Lei", "bme.bmefixedincome.replay.bmegate.v1.6.issuerlei", ftypes.STRING)
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.last_change_flag = ProtoField.new("Last Change Flag", "bme.bmefixedincome.replay.bmegate.v1.6.lastchangeflag", ftypes.UINT8, nil, nil, nil, "Indicates if this trade changes the instrument Last price")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.last_px = ProtoField.new("Last Px", "bme.bmefixedincome.replay.bmegate.v1.6.lastpx", ftypes.DOUBLE, nil, nil, nil, "Trade price")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.last_qty = ProtoField.new("Last Qty", "bme.bmefixedincome.replay.bmegate.v1.6.lastqty", ftypes.UINT32, nil, nil, nil, "Current trade volume")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.li_spost = ProtoField.new("Li Spost", "bme.bmefixedincome.replay.bmegate.v1.6.lispost", ftypes.DOUBLE, nil, nil, nil, "LIS posttransparency threshold")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.li_spre = ProtoField.new("Li Spre", "bme.bmefixedincome.replay.bmegate.v1.6.lispre", ftypes.DOUBLE, nil, nil, nil, "LIS pretransparency threshold")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.liquid_instrument = ProtoField.new("Liquid Instrument", "bme.bmefixedincome.replay.bmegate.v1.6.liquidinstrument", ftypes.UINT8)
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.logout_reason = ProtoField.new("Logout Reason", "bme.bmefixedincome.replay.bmegate.v1.6.logoutreason", ftypes.UINT8)
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.low_limit_price = ProtoField.new("Low Limit Price", "bme.bmefixedincome.replay.bmegate.v1.6.lowlimitprice", ftypes.DOUBLE)
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.market_id = ProtoField.new("Market Id", "bme.bmefixedincome.replay.bmegate.v1.6.marketid", ftypes.STRING, nil, nil, nil, "Operating MIC Code")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.market_mechanism = ProtoField.new("Market Mechanism", "bme.bmefixedincome.replay.bmegate.v1.6.marketmechanism", ftypes.STRING)
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.market_segment_id = ProtoField.new("Market Segment Id", "bme.bmefixedincome.replay.bmegate.v1.6.marketsegmentid", ftypes.STRING, nil, nil, nil, "Segment MIC Code")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.maturity = ProtoField.new("Maturity", "bme.bmefixedincome.replay.bmegate.v1.6.maturity", ftypes.DOUBLE, nil, nil, nil, "Maturity Price")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.maturity_date = ProtoField.new("Maturity Date", "bme.bmefixedincome.replay.bmegate.v1.6.maturitydate", ftypes.INT32, nil, nil, nil, "Expiration date")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.message_size = ProtoField.new("Message Size", "bme.bmefixedincome.replay.bmegate.v1.6.messagesize", ftypes.UINT16, nil, nil, nil, "Length of message, including this field")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.message_type = ProtoField.new("Message Type", "bme.bmefixedincome.replay.bmegate.v1.6.messagetype", ftypes.UINT8, nil, nil, nil, "Message type. Section 3.3 assigns the message code of the equivalent Fix protocol message where there is one, so Logon is 0x41, and gives the rest a hexadecimal value below 0x20 or at or above 0x80")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.mid_buy_price = ProtoField.new("Mid Buy Price", "bme.bmefixedincome.replay.bmegate.v1.6.midbuyprice", ftypes.DOUBLE, nil, nil, nil, "Mid price of buying RFQs")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.mid_buy_volume = ProtoField.new("Mid Buy Volume", "bme.bmefixedincome.replay.bmegate.v1.6.midbuyvolume", ftypes.UINT32, nil, nil, nil, "Mid volume of buying RFQs")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.mid_sell_price = ProtoField.new("Mid Sell Price", "bme.bmefixedincome.replay.bmegate.v1.6.midsellprice", ftypes.DOUBLE, nil, nil, nil, "Mid price of selling RFQs")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.mid_sell_volume = ProtoField.new("Mid Sell Volume", "bme.bmefixedincome.replay.bmegate.v1.6.midsellvolume", ftypes.UINT32, nil, nil, nil, "Mid volume of selling RFQs")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.min_price_increment = ProtoField.new("Min Price Increment", "bme.bmefixedincome.replay.bmegate.v1.6.minpriceincrement", ftypes.DOUBLE, nil, nil, nil, "Minimum Price Increment")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.min_trade_vol = ProtoField.new("Min Trade Vol", "bme.bmefixedincome.replay.bmegate.v1.6.mintradevol", ftypes.UINT32, nil, nil, nil, "Minimum Tradeable Volume")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.modality_mask_b_4 = ProtoField.new("Modality Mask B 4", "bme.bmefixedincome.replay.bmegate.v1.6.modalitymaskb4", ftypes.UINT32, nil, nil, nil, "Modality mask ∑ 2^(ModalityCode - 100) ModalityCode valid values are the TradingSessionID values listed in Table 25 - TradingSessionID in “BMEGate Codification Tables”")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.msg_rejected_reference = ProtoField.new("Msg Rejected Reference", "bme.bmefixedincome.replay.bmegate.v1.6.msgrejectedreference", ftypes.BYTES, nil, nil, nil, "Provides the seven first bytes of the message being rejected")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.network_status_value = ProtoField.new("Network Status Value", "bme.bmefixedincome.replay.bmegate.v1.6.networkstatusvalue", ftypes.UINT8, nil, nil, nil, "Connection status")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.news_text = ProtoField.new("News Text", "bme.bmefixedincome.replay.bmegate.v1.6.newstext", ftypes.STRING)
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.next_redemption_date = ProtoField.new("Next Redemption Date", "bme.bmefixedincome.replay.bmegate.v1.6.nextredemptiondate", ftypes.INT32)
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.non_availability_reason = ProtoField.new("Non Availability Reason", "bme.bmefixedincome.replay.bmegate.v1.6.nonavailabilityreason", ftypes.UINT8, nil, nil, nil, "Reason security halted")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.number_of_decimals = ProtoField.new("Number Of Decimals", "bme.bmefixedincome.replay.bmegate.v1.6.numberofdecimals", ftypes.UINT8)
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.order_number_of_decimals = ProtoField.new("Order Number Of Decimals", "bme.bmefixedincome.replay.bmegate.v1.6.ordernumberofdecimals", ftypes.UINT8, nil, nil, nil, "Number of Decimals in Order Entry")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.order_static_range = ProtoField.new("Order Static Range", "bme.bmefixedincome.replay.bmegate.v1.6.orderstaticrange", ftypes.DOUBLE, nil, nil, nil, "Percentage of static range")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.password = ProtoField.new("Password", "bme.bmefixedincome.replay.bmegate.v1.6.password", ftypes.STRING, nil, nil, nil, "User password")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.post_deferral_publication_type = ProtoField.new("Post Deferral Publication Type", "bme.bmefixedincome.replay.bmegate.v1.6.postdeferralpublicationtype", ftypes.STRING, nil, nil, nil, "Post-deferral publication type")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.pre_trade_transparency_waiver = ProtoField.new("Pre Trade Transparency Waiver", "bme.bmefixedincome.replay.bmegate.v1.6.pretradetransparencywaiver", ftypes.STRING, nil, nil, nil, "Pre-trade transparency waiver")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.price = ProtoField.new("Price", "bme.bmefixedincome.replay.bmegate.v1.6.price", ftypes.DOUBLE, nil, nil, nil, "Limit price")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.price_2 = ProtoField.new("Price 2", "bme.bmefixedincome.replay.bmegate.v1.6.price2", ftypes.DOUBLE, nil, nil, nil, "Limit price")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.price_type = ProtoField.new("Price Type", "bme.bmefixedincome.replay.bmegate.v1.6.pricetype", ftypes.STRING)
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.priority = ProtoField.new("Priority", "bme.bmefixedincome.replay.bmegate.v1.6.priority", ftypes.UINT32)
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.priority_2 = ProtoField.new("Priority 2", "bme.bmefixedincome.replay.bmegate.v1.6.priority2", ftypes.UINT32, nil, nil, nil, "Priority")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.protocol_version = ProtoField.new("Protocol Version", "bme.bmefixedincome.replay.bmegate.v1.6.protocolversion", ftypes.STRING, nil, nil, nil, "Identification of the binary protocol version")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.publish_date_and_time_utc = ProtoField.new("Publish Date And Time", "bme.bmefixedincome.replay.bmegate.v1.6.publishdateandtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Publication Date and Time in nanoseconds since 1-jan-1970 UTC")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.publish_date_and_time = ProtoField.new("Publish Date And Time", "bme.bmefixedincome.replay.bmegate.v1.6.publishdateandtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Publication Date and Time in nanoseconds since 1-jan-1970 UTC")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.reference_price = ProtoField.new("Reference Price", "bme.bmefixedincome.replay.bmegate.v1.6.referenceprice", ftypes.DOUBLE)
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.request_id = ProtoField.new("Request Id", "bme.bmefixedincome.replay.bmegate.v1.6.requestid", ftypes.UINT32, nil, nil, nil, "Request ID (for application feedback)")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.rfqid = ProtoField.new("Rfqid", "bme.bmefixedincome.replay.bmegate.v1.6.rfqid", ftypes.UINT32, nil, nil, nil, "RFQ identifier")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.round_lot = ProtoField.new("Round Lot", "bme.bmefixedincome.replay.bmegate.v1.6.roundlot", ftypes.UINT32, nil, nil, nil, "Lot Size")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.secondary_order_id = ProtoField.new("Secondary Order Id", "bme.bmefixedincome.replay.bmegate.v1.6.secondaryorderid", ftypes.UINT32, nil, nil, nil, "System Order Number")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.secondary_order_id_2 = ProtoField.new("Secondary Order Id 2", "bme.bmefixedincome.replay.bmegate.v1.6.secondaryorderid2", ftypes.UINT32, nil, nil, nil, "System Order Number")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.security_code = ProtoField.new("Security Code", "bme.bmefixedincome.replay.bmegate.v1.6.securitycode", ftypes.UINT32, nil, nil, nil, "Instrument (or Book) code")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.security_description = ProtoField.new("Security Description", "bme.bmefixedincome.replay.bmegate.v1.6.securitydescription", ftypes.STRING)
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.security_group = ProtoField.new("Security Group", "bme.bmefixedincome.replay.bmegate.v1.6.securitygroup", ftypes.STRING)
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.security_name = ProtoField.new("Security Name", "bme.bmefixedincome.replay.bmegate.v1.6.securityname", ftypes.STRING)
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.security_status = ProtoField.new("Security Status", "bme.bmefixedincome.replay.bmegate.v1.6.securitystatus", ftypes.STRING)
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.security_trading_status = ProtoField.new("Security Trading Status", "bme.bmefixedincome.replay.bmegate.v1.6.securitytradingstatus", ftypes.UINT8)
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.security_type = ProtoField.new("Security Type", "bme.bmefixedincome.replay.bmegate.v1.6.securitytype", ftypes.STRING)
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.sell_rf_qs_number = ProtoField.new("Sell Rf Qs Number", "bme.bmefixedincome.replay.bmegate.v1.6.sellrfqsnumber", ftypes.UINT16, nil, nil, nil, "Number of selling RFQs")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.sequence_number = ProtoField.new("Sequence Number", "bme.bmefixedincome.replay.bmegate.v1.6.sequencenumber", ftypes.UINT32, nil, nil, nil, "Message sequence number")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.sequence_number_from = ProtoField.new("Sequence Number From", "bme.bmefixedincome.replay.bmegate.v1.6.sequencenumberfrom", ftypes.UINT32, nil, nil, nil, "Sequence number of first message to be replayed")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.sequence_number_to = ProtoField.new("Sequence Number To", "bme.bmefixedincome.replay.bmegate.v1.6.sequencenumberto", ftypes.UINT32, nil, nil, nil, "Actual sequence number corresponding to the Snapshot")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.session_date = ProtoField.new("Session Date", "bme.bmefixedincome.replay.bmegate.v1.6.sessiondate", ftypes.INT32)
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.session_reject_reason = ProtoField.new("Session Reject Reason", "bme.bmefixedincome.replay.bmegate.v1.6.sessionrejectreason", ftypes.UINT8, nil, nil, nil, "Code indicating the rejection motive")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.settl_date = ProtoField.new("Settl Date", "bme.bmefixedincome.replay.bmegate.v1.6.settldate", ftypes.INT32, nil, nil, nil, "Settlement date")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.settl_date_2 = ProtoField.new("Settl Date 2", "bme.bmefixedincome.replay.bmegate.v1.6.settldate2", ftypes.INT32, nil, nil, nil, "Settlement date of the second leg")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.settlement_system = ProtoField.new("Settlement System", "bme.bmefixedincome.replay.bmegate.v1.6.settlementsystem", ftypes.STRING)
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.side = ProtoField.new("Side", "bme.bmefixedincome.replay.bmegate.v1.6.side", ftypes.STRING)
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.software_name = ProtoField.new("Software Name", "bme.bmefixedincome.replay.bmegate.v1.6.softwarename", ftypes.STRING, nil, nil, nil, "Descriptive string of the software name used")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.spread_to_index = ProtoField.new("Spread To Index", "bme.bmefixedincome.replay.bmegate.v1.6.spreadtoindex", ftypes.DOUBLE)
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.sst_ipost = ProtoField.new("Sst Ipost", "bme.bmefixedincome.replay.bmegate.v1.6.sstipost", ftypes.DOUBLE, nil, nil, nil, "SSTI posttransparency threshold")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.sst_ipre = ProtoField.new("Sst Ipre", "bme.bmefixedincome.replay.bmegate.v1.6.sstipre", ftypes.DOUBLE, nil, nil, nil, "SSTI pretransparency threshold")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.start_date = ProtoField.new("Start Date", "bme.bmefixedincome.replay.bmegate.v1.6.startdate", ftypes.INT32, nil, nil, nil, "Value date")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.static_range_type = ProtoField.new("Static Range Type", "bme.bmefixedincome.replay.bmegate.v1.6.staticrangetype", ftypes.STRING)
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.statistics_repeating_group = ProtoField.new("Statistics Repeating Group", "bme.bmefixedincome.replay.bmegate.v1.6.statisticsrepeatinggroup", ftypes.STRING, nil, nil, nil, "Repeating group of the Statistics message, one entry per data value, DataCount entries")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.status = ProtoField.new("Status", "bme.bmefixedincome.replay.bmegate.v1.6.status", ftypes.UINT8, nil, nil, nil, "0x00 = Rejected/NAck")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.strippable = ProtoField.new("Strippable", "bme.bmefixedincome.replay.bmegate.v1.6.strippable", ftypes.UINT8)
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.subscriptions = ProtoField.new("Subscriptions", "bme.bmefixedincome.replay.bmegate.v1.6.subscriptions", ftypes.UINT8, nil, nil, nil, "Bit mask: 0: Snapshot mode (only relevant in the Market and Order channel) 1: Public orders (only relevant in the Market & Order channel) 2: Public trades (only relevant in the Market & Order channel) 3: RFQ information (only relevant in the Market & Order channel) and Indications of Interest (relevant in the Market & Order channel and in the Order channel) 4: Security List (only relevant in the Order channel) 5: Trading Session Status and News (only relevant in the Order channel) 6: Security Status / Family Status (only relevant in the Order channel) 7: Statistics (only relevant in the Order channel)")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.symbol = ProtoField.new("Symbol", "bme.bmefixedincome.replay.bmegate.v1.6.symbol", ftypes.STRING)
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.symbol_isin = ProtoField.new("Symbol Isin", "bme.bmefixedincome.replay.bmegate.v1.6.symbolisin", ftypes.STRING, nil, nil, nil, "Instrument ISIN")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.test_production_ind = ProtoField.new("Test Production Ind", "bme.bmefixedincome.replay.bmegate.v1.6.testproductionind", ftypes.STRING, nil, nil, nil, "T: Test P: Production")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.text = ProtoField.new("Text", "bme.bmefixedincome.replay.bmegate.v1.6.text", ftypes.STRING, nil, nil, nil, "Explanation of rejection")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.trad_ses_status = ProtoField.new("Trad Ses Status", "bme.bmefixedincome.replay.bmegate.v1.6.tradsesstatus", ftypes.UINT8, nil, nil, nil, "Trading session status")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.trade_date_utc = ProtoField.new("Trade Date", "bme.bmefixedincome.replay.bmegate.v1.6.tradedate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Trade date and time")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.trade_date = ProtoField.new("Trade Date", "bme.bmefixedincome.replay.bmegate.v1.6.tradedate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Trade date and time")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.trade_price_condition = ProtoField.new("Trade Price Condition", "bme.bmefixedincome.replay.bmegate.v1.6.tradepricecondition", ftypes.STRING, nil, nil, nil, "MMT 3.8")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.trade_session_date = ProtoField.new("Trade Session Date", "bme.bmefixedincome.replay.bmegate.v1.6.tradesessiondate", ftypes.INT32)
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.trade_type = ProtoField.new("Trade Type", "bme.bmefixedincome.replay.bmegate.v1.6.tradetype", ftypes.STRING)
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.trading_obligation = ProtoField.new("Trading Obligation", "bme.bmefixedincome.replay.bmegate.v1.6.tradingobligation", ftypes.UINT8, nil, nil, nil, "Trading obligation. Indicates whether the security has to be traded in a regulated exchange")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.trading_scope_b_1 = ProtoField.new("Trading Scope B 1", "bme.bmefixedincome.replay.bmegate.v1.6.tradingscopeb1", ftypes.UINT8, nil, nil, nil, "Trading Scope")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.trading_session_id = ProtoField.new("Trading Session Id", "bme.bmefixedincome.replay.bmegate.v1.6.tradingsessionid", ftypes.UINT8, nil, nil, nil, "Trading mode")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.trading_session_sub_id = ProtoField.new("Trading Session Sub Id", "bme.bmefixedincome.replay.bmegate.v1.6.tradingsessionsubid", ftypes.UINT8, nil, nil, nil, "Session phase")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.transaction_category = ProtoField.new("Transaction Category", "bme.bmefixedincome.replay.bmegate.v1.6.transactioncategory", ftypes.STRING)
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.transaction_date_and_time_utc = ProtoField.new("Transaction Date And Time", "bme.bmefixedincome.replay.bmegate.v1.6.transactiondateandtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Transaction Date and Time in nanoseconds since 1-jan-1970 UTC")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.transaction_date_and_time = ProtoField.new("Transaction Date And Time", "bme.bmefixedincome.replay.bmegate.v1.6.transactiondateandtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Transaction Date and Time in nanoseconds since 1-jan-1970 UTC")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.trd_match_id = ProtoField.new("Trd Match Id", "bme.bmefixedincome.replay.bmegate.v1.6.trdmatchid", ftypes.UINT32, nil, nil, nil, "System Trade Number")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.type_of_redemption = ProtoField.new("Type Of Redemption", "bme.bmefixedincome.replay.bmegate.v1.6.typeofredemption", ftypes.STRING)
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.username = ProtoField.new("Username", "bme.bmefixedincome.replay.bmegate.v1.6.username", ftypes.STRING, nil, nil, nil, "Identifier of the user as assigned by BME")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.volume_issued = ProtoField.new("Volume Issued", "bme.bmefixedincome.replay.bmegate.v1.6.volumeissued", ftypes.DOUBLE)

-- Bme BmeFixedIncome Replay BmeGate 1.6 Framing
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.message = ProtoField.new("Message", "bme.bmefixedincome.replay.bmegate.v1.6.message", ftypes.STRING, nil, nil, nil, "Bme BmeGate Message")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.message_header = ProtoField.new("Message Header", "bme.bmefixedincome.replay.bmegate.v1.6.messageheader", ftypes.STRING, nil, nil, nil, "What every message carries, in either direction: its length and its type. Section 2.1 gives a published message a third field, the sequence number that lets a listener continue an interrupted session without gaps and without repeated messages, and the message tables state it as the message's own first field - which is where it is declared, since a client's Logon, Replay Request and Logout do not carry one")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.packet = ProtoField.new("Packet", "bme.bmefixedincome.replay.bmegate.v1.6.packet", ftypes.STRING, nil, nil, nil, "A Bme binary feed carries no packet header of its own: section 2.1 states that every feed is a series of sequenced messages, each stating its own length, so a segment holds whole messages to its end")

-- Bme BmeFixedIncome Replay 1.6 Application Messages
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.heartbeat_message = ProtoField.new("Heartbeat Message", "bme.bmefixedincome.replay.bmegate.v1.6.heartbeatmessage", ftypes.STRING, nil, nil, nil, "The Heartbeat message is used by the Server to indicate that the communication is active. In the Heartbeat message, the SequenceNumber of the previously received message will be repeated")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.indication_of_interest_message = ProtoField.new("Indication Of Interest Message", "bme.bmefixedincome.replay.bmegate.v1.6.indicationofinterestmessage", ftypes.STRING, nil, nil, nil, "Used by the Server to notify an indication of interest on a specific instrument. This functionality is available in Fixed Income and Derivatives")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.logon_message = ProtoField.new("Logon Message", "bme.bmefixedincome.replay.bmegate.v1.6.logonmessage", ftypes.STRING, nil, nil, nil, "The Logon message is used to start a session by the client application")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.logon_response_message = ProtoField.new("Logon Response Message", "bme.bmefixedincome.replay.bmegate.v1.6.logonresponsemessage", ftypes.STRING, nil, nil, nil, "The Logon Response message is used by the Server to accept a new session. In this message the sequence number will always be 0")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.logout_message = ProtoField.new("Logout Message", "bme.bmefixedincome.replay.bmegate.v1.6.logoutmessage", ftypes.BYTES, nil, nil, nil, "The Logout message is used by the client application to request the end of a session")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.logout_response_message = ProtoField.new("Logout Response Message", "bme.bmefixedincome.replay.bmegate.v1.6.logoutresponsemessage", ftypes.STRING, nil, nil, nil, "The Logout message is used by the Server to notify the end of a session, whether it is solicited or unsolicited. It may also be the answer to a failed logon attempt (see Logon message)")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.network_status_message = ProtoField.new("Network Status Message", "bme.bmefixedincome.replay.bmegate.v1.6.networkstatusmessage", ftypes.STRING, nil, nil, nil, "Message sent by the server with information about the connectivity between the Server and the central systems. In the Network Status message, the SequenceNumber of the previously received message will be repeated")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.news_message = ProtoField.new("News Message", "bme.bmefixedincome.replay.bmegate.v1.6.newsmessage", ftypes.STRING, nil, nil, nil, "Used by the Server to communicate a Market Surveillance or system-wide text message")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.order_book_clear_message = ProtoField.new("Order Book Clear Message", "bme.bmefixedincome.replay.bmegate.v1.6.orderbookclearmessage", ftypes.STRING, nil, nil, nil, "Message sent by the UDP full-depth server whenever the information about order prices must be reset. In particular, it is sent by the server when the trading mode changes from auction to open market and vice versa")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.order_cancellation_market_member_message = ProtoField.new("Order Cancellation Market Member Message", "bme.bmefixedincome.replay.bmegate.v1.6.ordercancellationmarketmembermessage", ftypes.STRING, nil, nil, nil, "Used by the Server to communicate information order cancellation. The same message is used in Full-Depth data feeds (for order cancellations of any user), in the Order Entry Server (for cancellations of user orders) and in the Market & Order Server (for order cancellations of any user)")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.order_market_pre_transparency_information_message = ProtoField.new("Order Market Pre Transparency Information Message", "bme.bmefixedincome.replay.bmegate.v1.6.ordermarketpretransparencyinformationmessage", ftypes.STRING, nil, nil, nil, "Used by the Server to communicate information about all active visible orders. During a session, any order is uniquely identified by the SecondaryOrderID")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.quote_cancellation_market_member_message = ProtoField.new("Quote Cancellation Market Member Message", "bme.bmefixedincome.replay.bmegate.v1.6.quotecancellationmarketmembermessage", ftypes.STRING, nil, nil, nil, "Used by the Server to communicate information about quote cancellation. The same message is used in Full-Depth data feeds (for quote cancellations of any user), in the Order Entry Server (for cancellations of user quotes) and in the Market & Order Server (for quote cancellations of any user)")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.quote_market_pre_transparency_information_message = ProtoField.new("Quote Market Pre Transparency Information Message", "bme.bmefixedincome.replay.bmegate.v1.6.quotemarketpretransparencyinformationmessage", ftypes.STRING, nil, nil, nil, "Used by the Server to communicate information about active quotes. In a session, a Quote is univoquely identified by its two orders: SecurityCode and SecondaryOrderID (buy order) and SecondaryOrderID2 (sell order)")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.reject_message = ProtoField.new("Reject Message", "bme.bmefixedincome.replay.bmegate.v1.6.rejectmessage", ftypes.STRING, nil, nil, nil, "It may be sent by the server to inform about the rejection of an unsupported or syntactically incorrect message. In the Reject message, the SequenceNumber of the previously received message will be repeated")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.replay_request_ack_nack_message = ProtoField.new("Replay Request Ack Nack Message", "bme.bmefixedincome.replay.bmegate.v1.6.replayrequestacknackmessage", ftypes.STRING, nil, nil, nil, "Message sent by the Replay Server as an inmediate answer to a Replay Request (Msg Type = 0x09). In this message the sequence number will always be 0")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.replay_request_message = ProtoField.new("Replay Request Message", "bme.bmefixedincome.replay.bmegate.v1.6.replayrequestmessage", ftypes.STRING, nil, nil, nil, "Message sent by the client application to request the replay of some specific UDP messages through the TCP Replay channel")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.rfq_market_pre_transparency_information_message = ProtoField.new("Rfq Market Pre Transparency Information Message", "bme.bmefixedincome.replay.bmegate.v1.6.rfqmarketpretransparencyinformationmessage", ftypes.STRING, nil, nil, nil, "Used by the server to communicate price information about RFQs. The contents of the RFQID field match those of the field IOIID in the corresponding Indication of Interest message")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.security_list_cancellation_report_message = ProtoField.new("Security List Cancellation Report Message", "bme.bmefixedincome.replay.bmegate.v1.6.securitylistcancellationreportmessage", ftypes.STRING, nil, nil, nil, "Message sent by the server for cancelling previously defined securities")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.security_list_message = ProtoField.new("Security List Message", "bme.bmefixedincome.replay.bmegate.v1.6.securitylistmessage", ftypes.STRING, nil, nil, nil, "Message sent by the server to provide the definition of one security. It shares the same layout as the Security List Update Report message, but with a different Message Type")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.security_list_update_report_message = ProtoField.new("Security List Update Report Message", "bme.bmefixedincome.replay.bmegate.v1.6.securitylistupdatereportmessage", ftypes.STRING, nil, nil, nil, "Message sent by the server for reporting updates, during the session, to the security definition")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.security_status_message = ProtoField.new("Security Status Message", "bme.bmefixedincome.replay.bmegate.v1.6.securitystatusmessage", ftypes.STRING, nil, nil, nil, "Message sent by the server to inform on the status of one security")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.statistics_message = ProtoField.new("Statistics Message", "bme.bmefixedincome.replay.bmegate.v1.6.statisticsmessage", ftypes.STRING, nil, nil, nil, "Message sent by the server to inform about closing prices and other statistics")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.top_of_book_message = ProtoField.new("Top Of Book Message", "bme.bmefixedincome.replay.bmegate.v1.6.topofbookmessage", ftypes.STRING, nil, nil, nil, "Used by the UDP Servers to communicate Top-of-book price information during auctions. When there is an indicative match price, the fields BidPx1 and AskPx1 will have the same value")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.trade_market_post_transparency_information_full_depth_message = ProtoField.new("Trade Market Post Transparency Information Full Depth Message", "bme.bmefixedincome.replay.bmegate.v1.6.trademarketposttransparencyinformationfulldepthmessage", ftypes.STRING, nil, nil, nil, "Used by the server to communicate trade information related to trades resulting from order matching. The message also contains the situation in which the relevant orders will remain in the books")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.trade_market_post_transparency_information_top_of_book_message = ProtoField.new("Trade Market Post Transparency Information Top Of Book Message", "bme.bmefixedincome.replay.bmegate.v1.6.trademarketposttransparencyinformationtopofbookmessage", ftypes.STRING, nil, nil, nil, "Used by the server to communicate trade information related to trades resulting from order matching in channels C/D and E/F. It is also used in channels A/B when the trade is the result of order matching at the end of an auction period (where only top-of-book information is shown)")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.trade_trade_amendment_or_cancellation_message = ProtoField.new("Trade Trade Amendment Or Cancellation Message", "bme.bmefixedincome.replay.bmegate.v1.6.tradetradeamendmentorcancellationmessage", ftypes.STRING, nil, nil, nil, "Sent by the server to inform about a trade produced due to any reason other than order matching, also to inform about trades produced due to order matching in a Dark pool. In this message, all fields with the suffix 2 refer to the sell order, and the ones without the suffix refer either to both legs or the buy order")
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.trading_session_status_message = ProtoField.new("Trading Session Status Message", "bme.bmefixedincome.replay.bmegate.v1.6.tradingsessionstatusmessage", ftypes.STRING, nil, nil, nil, "Sent by the server to inform about the session status in each Trading Mode")

-- Bme BmeFixedIncome Replay BmeGate 1.6 Generated Fields
omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.statistics_repeating_group_index = ProtoField.new("Statistics Repeating Group Index", "bme.bmefixedincome.replay.bmegate.v1.6.statisticsrepeatinggroupindex", ftypes.UINT16)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_bme_bmefixedincome_replay_bmegate_v1_6.experts.undecoded = ProtoExpert.new("bme.bmefixedincome.replay.bmegate.v1.6.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_bme_bmefixedincome_replay_bmegate_v1_6.experts.trailing_bytes = ProtoExpert.new("bme.bmefixedincome.replay.bmegate.v1.6.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_bme_bmefixedincome_replay_bmegate_v1_6.experts.message_size_too_small = ProtoExpert.new("bme.bmefixedincome.replay.bmegate.v1.6.messagesizetoosmall", "Message Size too small to reach the end of its Message Header", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Bme BmeFixedIncome Replay BmeGate 1.6 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
bme_bmefixedincome_replay_bmegate_v1_6.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Bme BmeFixedIncome Replay BmeGate 1.6 Element Dissection Options
show.application_messages = true
show.structs = true
show.headers = true
show.indexes = true

-- Register Bme BmeFixedIncome Replay BmeGate 1.6 Show Options
omi_bme_bmefixedincome_replay_bmegate_v1_6.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_bme_bmefixedincome_replay_bmegate_v1_6.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_bme_bmefixedincome_replay_bmegate_v1_6.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_bme_bmefixedincome_replay_bmegate_v1_6.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

omi_bme_bmefixedincome_replay_bmegate_v1_6.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_bme_bmefixedincome_replay_bmegate_v1_6.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_bme_bmefixedincome_replay_bmegate_v1_6.prefs.show_application_messages then
    show.application_messages = omi_bme_bmefixedincome_replay_bmegate_v1_6.prefs.show_application_messages
  end
  if show.headers ~= omi_bme_bmefixedincome_replay_bmegate_v1_6.prefs.show_headers then
    show.headers = omi_bme_bmefixedincome_replay_bmegate_v1_6.prefs.show_headers
  end
  if show.structs ~= omi_bme_bmefixedincome_replay_bmegate_v1_6.prefs.show_structs then
    show.structs = omi_bme_bmefixedincome_replay_bmegate_v1_6.prefs.show_structs
  end
  if show.indexes ~= omi_bme_bmefixedincome_replay_bmegate_v1_6.prefs.show_indexes then
    show.indexes = omi_bme_bmefixedincome_replay_bmegate_v1_6.prefs.show_indexes
  end
  if bme_bmefixedincome_replay_bmegate_v1_6.timestamp_format ~= omi_bme_bmefixedincome_replay_bmegate_v1_6.prefs.timestamp_format then
    bme_bmefixedincome_replay_bmegate_v1_6.timestamp_format = omi_bme_bmefixedincome_replay_bmegate_v1_6.prefs.timestamp_format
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
-- Bme BmeFixedIncome Replay BmeGate 1.6 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Accrued Interest Amt: Accrued Interest amount

bme_bmefixedincome_replay_bmegate_v1_6.accrued_interest_amt = {}

-- Size: Accrued Interest Amt
bme_bmefixedincome_replay_bmegate_v1_6.accrued_interest_amt.size = 8

-- Parse: Accrued Interest Amt
bme_bmefixedincome_replay_bmegate_v1_6.accrued_interest_amt.parse = TvbRange.le_int64

-- Display: Accrued Interest Amt
bme_bmefixedincome_replay_bmegate_v1_6.accrued_interest_amt.display = function(value)
  return "Accrued Interest Amt: "..value
end

-- Translate: Accrued Interest Amt
bme_bmefixedincome_replay_bmegate_v1_6.accrued_interest_amt.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Accrued Interest Amt
bme_bmefixedincome_replay_bmegate_v1_6.accrued_interest_amt.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.accrued_interest_amt.size
  local range = buffer(offset, length)
  local raw = bme_bmefixedincome_replay_bmegate_v1_6.accrued_interest_amt.parse(range)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.accrued_interest_amt.translate(raw)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.accrued_interest_amt.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.accrued_interest_amt, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Accrued Interest Calculation Procedure

bme_bmefixedincome_replay_bmegate_v1_6.accrued_interest_calculation_procedure = {}

-- Size: Accrued Interest Calculation Procedure
bme_bmefixedincome_replay_bmegate_v1_6.accrued_interest_calculation_procedure.size = 1

-- Parse: Accrued Interest Calculation Procedure
bme_bmefixedincome_replay_bmegate_v1_6.accrued_interest_calculation_procedure.parse = TvbRange.string

-- Display: Accrued Interest Calculation Procedure
bme_bmefixedincome_replay_bmegate_v1_6.accrued_interest_calculation_procedure.labels = {
  ["1"] = "Accrued Interest Calculation Procedure: Real Base (1)",
}

bme_bmefixedincome_replay_bmegate_v1_6.accrued_interest_calculation_procedure.display = function(value)
  return bme_bmefixedincome_replay_bmegate_v1_6.accrued_interest_calculation_procedure.labels[value] or "Accrued Interest Calculation Procedure: Unknown("..value..")"
end

-- Dissect: Accrued Interest Calculation Procedure
bme_bmefixedincome_replay_bmegate_v1_6.accrued_interest_calculation_procedure.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.accrued_interest_calculation_procedure.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.accrued_interest_calculation_procedure.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.accrued_interest_calculation_procedure.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.accrued_interest_calculation_procedure, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Accrued Interest Rate P 8: Interest rate of coupon

bme_bmefixedincome_replay_bmegate_v1_6.accrued_interest_rate_p_8 = {}

-- Size: Accrued Interest Rate P 8
bme_bmefixedincome_replay_bmegate_v1_6.accrued_interest_rate_p_8.size = 8

-- Parse: Accrued Interest Rate P 8
bme_bmefixedincome_replay_bmegate_v1_6.accrued_interest_rate_p_8.parse = TvbRange.le_int64

-- Display: Accrued Interest Rate P 8
bme_bmefixedincome_replay_bmegate_v1_6.accrued_interest_rate_p_8.display = function(value)
  return "Accrued Interest Rate P 8: "..value
end

-- Translate: Accrued Interest Rate P 8
bme_bmefixedincome_replay_bmegate_v1_6.accrued_interest_rate_p_8.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Accrued Interest Rate P 8
bme_bmefixedincome_replay_bmegate_v1_6.accrued_interest_rate_p_8.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.accrued_interest_rate_p_8.size
  local range = buffer(offset, length)
  local raw = bme_bmefixedincome_replay_bmegate_v1_6.accrued_interest_rate_p_8.parse(range)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.accrued_interest_rate_p_8.translate(raw)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.accrued_interest_rate_p_8.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.accrued_interest_rate_p_8, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Accrued Interest Rate R 8: Accrued Interest Rate

bme_bmefixedincome_replay_bmegate_v1_6.accrued_interest_rate_r_8 = {}

-- Size: Accrued Interest Rate R 8
bme_bmefixedincome_replay_bmegate_v1_6.accrued_interest_rate_r_8.size = 8

-- Parse: Accrued Interest Rate R 8
bme_bmefixedincome_replay_bmegate_v1_6.accrued_interest_rate_r_8.parse = TvbRange.le_int64

-- Display: Accrued Interest Rate R 8
bme_bmefixedincome_replay_bmegate_v1_6.accrued_interest_rate_r_8.display = function(value)
  return "Accrued Interest Rate R 8: "..value
end

-- Translate: Accrued Interest Rate R 8
bme_bmefixedincome_replay_bmegate_v1_6.accrued_interest_rate_r_8.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Accrued Interest Rate R 8
bme_bmefixedincome_replay_bmegate_v1_6.accrued_interest_rate_r_8.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.accrued_interest_rate_r_8.size
  local range = buffer(offset, length)
  local raw = bme_bmefixedincome_replay_bmegate_v1_6.accrued_interest_rate_r_8.parse(range)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.accrued_interest_rate_r_8.translate(raw)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.accrued_interest_rate_r_8.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.accrued_interest_rate_r_8, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Admission Requested By Issuer: Security request for admission to trading by the issuer

bme_bmefixedincome_replay_bmegate_v1_6.admission_requested_by_issuer = {}

-- Size: Admission Requested By Issuer
bme_bmefixedincome_replay_bmegate_v1_6.admission_requested_by_issuer.size = 1

-- Parse: Admission Requested By Issuer
bme_bmefixedincome_replay_bmegate_v1_6.admission_requested_by_issuer.parse = TvbRange.uint

-- Display: Admission Requested By Issuer
bme_bmefixedincome_replay_bmegate_v1_6.admission_requested_by_issuer.display = function(value)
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
bme_bmefixedincome_replay_bmegate_v1_6.admission_requested_by_issuer.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.admission_requested_by_issuer.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.admission_requested_by_issuer.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.admission_requested_by_issuer.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.admission_requested_by_issuer, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Algo Flag: Algorithmic flag indicator

bme_bmefixedincome_replay_bmegate_v1_6.algo_flag = {}

-- Size: Algo Flag
bme_bmefixedincome_replay_bmegate_v1_6.algo_flag.size = 1

-- Parse: Algo Flag
bme_bmefixedincome_replay_bmegate_v1_6.algo_flag.parse = TvbRange.uint

-- Display: Algo Flag
bme_bmefixedincome_replay_bmegate_v1_6.algo_flag.display = function(value)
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
bme_bmefixedincome_replay_bmegate_v1_6.algo_flag.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.algo_flag.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.algo_flag.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.algo_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.algo_flag, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Alive Volume

bme_bmefixedincome_replay_bmegate_v1_6.alive_volume = {}

-- Size: Alive Volume
bme_bmefixedincome_replay_bmegate_v1_6.alive_volume.size = 8

-- Parse: Alive Volume
bme_bmefixedincome_replay_bmegate_v1_6.alive_volume.parse = TvbRange.le_int64

-- Display: Alive Volume
bme_bmefixedincome_replay_bmegate_v1_6.alive_volume.display = function(value)
  return "Alive Volume: "..value
end

-- Translate: Alive Volume
bme_bmefixedincome_replay_bmegate_v1_6.alive_volume.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Alive Volume
bme_bmefixedincome_replay_bmegate_v1_6.alive_volume.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.alive_volume.size
  local range = buffer(offset, length)
  local raw = bme_bmefixedincome_replay_bmegate_v1_6.alive_volume.parse(range)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.alive_volume.translate(raw)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.alive_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.alive_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Alt Bid Px 1: Alternate buy price 1

bme_bmefixedincome_replay_bmegate_v1_6.alt_bid_px_1 = {}

-- Size: Alt Bid Px 1
bme_bmefixedincome_replay_bmegate_v1_6.alt_bid_px_1.size = 8

-- Parse: Alt Bid Px 1
bme_bmefixedincome_replay_bmegate_v1_6.alt_bid_px_1.parse = TvbRange.le_int64

-- Display: Alt Bid Px 1
bme_bmefixedincome_replay_bmegate_v1_6.alt_bid_px_1.display = function(value)
  return "Alt Bid Px 1: "..value
end

-- Translate: Alt Bid Px 1
bme_bmefixedincome_replay_bmegate_v1_6.alt_bid_px_1.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Alt Bid Px 1
bme_bmefixedincome_replay_bmegate_v1_6.alt_bid_px_1.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.alt_bid_px_1.size
  local range = buffer(offset, length)
  local raw = bme_bmefixedincome_replay_bmegate_v1_6.alt_bid_px_1.parse(range)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.alt_bid_px_1.translate(raw)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.alt_bid_px_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.alt_bid_px_1, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Alt Last Px: Trade yield or percent of par

bme_bmefixedincome_replay_bmegate_v1_6.alt_last_px = {}

-- Size: Alt Last Px
bme_bmefixedincome_replay_bmegate_v1_6.alt_last_px.size = 8

-- Parse: Alt Last Px
bme_bmefixedincome_replay_bmegate_v1_6.alt_last_px.parse = TvbRange.le_int64

-- Display: Alt Last Px
bme_bmefixedincome_replay_bmegate_v1_6.alt_last_px.display = function(value)
  return "Alt Last Px: "..value
end

-- Translate: Alt Last Px
bme_bmefixedincome_replay_bmegate_v1_6.alt_last_px.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Alt Last Px
bme_bmefixedincome_replay_bmegate_v1_6.alt_last_px.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.alt_last_px.size
  local range = buffer(offset, length)
  local raw = bme_bmefixedincome_replay_bmegate_v1_6.alt_last_px.parse(range)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.alt_last_px.translate(raw)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.alt_last_px.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.alt_last_px, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Alt Price: Yield or percent of par

bme_bmefixedincome_replay_bmegate_v1_6.alt_price = {}

-- Size: Alt Price
bme_bmefixedincome_replay_bmegate_v1_6.alt_price.size = 8

-- Parse: Alt Price
bme_bmefixedincome_replay_bmegate_v1_6.alt_price.parse = TvbRange.le_int64

-- Display: Alt Price
bme_bmefixedincome_replay_bmegate_v1_6.alt_price.display = function(value)
  return "Alt Price: "..value
end

-- Translate: Alt Price
bme_bmefixedincome_replay_bmegate_v1_6.alt_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Alt Price
bme_bmefixedincome_replay_bmegate_v1_6.alt_price.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.alt_price.size
  local range = buffer(offset, length)
  local raw = bme_bmefixedincome_replay_bmegate_v1_6.alt_price.parse(range)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.alt_price.translate(raw)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.alt_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.alt_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Alt Price 2: Yield or percent of par

bme_bmefixedincome_replay_bmegate_v1_6.alt_price_2 = {}

-- Size: Alt Price 2
bme_bmefixedincome_replay_bmegate_v1_6.alt_price_2.size = 8

-- Parse: Alt Price 2
bme_bmefixedincome_replay_bmegate_v1_6.alt_price_2.parse = TvbRange.le_int64

-- Display: Alt Price 2
bme_bmefixedincome_replay_bmegate_v1_6.alt_price_2.display = function(value)
  return "Alt Price 2: "..value
end

-- Translate: Alt Price 2
bme_bmefixedincome_replay_bmegate_v1_6.alt_price_2.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Alt Price 2
bme_bmefixedincome_replay_bmegate_v1_6.alt_price_2.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.alt_price_2.size
  local range = buffer(offset, length)
  local raw = bme_bmefixedincome_replay_bmegate_v1_6.alt_price_2.parse(range)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.alt_price_2.translate(raw)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.alt_price_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.alt_price_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Alt Sell Px 1: Alternate sell price 1

bme_bmefixedincome_replay_bmegate_v1_6.alt_sell_px_1 = {}

-- Size: Alt Sell Px 1
bme_bmefixedincome_replay_bmegate_v1_6.alt_sell_px_1.size = 8

-- Parse: Alt Sell Px 1
bme_bmefixedincome_replay_bmegate_v1_6.alt_sell_px_1.parse = TvbRange.le_int64

-- Display: Alt Sell Px 1
bme_bmefixedincome_replay_bmegate_v1_6.alt_sell_px_1.display = function(value)
  return "Alt Sell Px 1: "..value
end

-- Translate: Alt Sell Px 1
bme_bmefixedincome_replay_bmegate_v1_6.alt_sell_px_1.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Alt Sell Px 1
bme_bmefixedincome_replay_bmegate_v1_6.alt_sell_px_1.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.alt_sell_px_1.size
  local range = buffer(offset, length)
  local raw = bme_bmefixedincome_replay_bmegate_v1_6.alt_sell_px_1.parse(range)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.alt_sell_px_1.translate(raw)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.alt_sell_px_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.alt_sell_px_1, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Amended Trade Date: Date of the amended/cancelled trade

bme_bmefixedincome_replay_bmegate_v1_6.amended_trade_date = {}

-- Size: Amended Trade Date
bme_bmefixedincome_replay_bmegate_v1_6.amended_trade_date.size = 4

-- Parse: Amended Trade Date
bme_bmefixedincome_replay_bmegate_v1_6.amended_trade_date.parse = TvbRange.le_int

-- Display: Amended Trade Date
bme_bmefixedincome_replay_bmegate_v1_6.amended_trade_date.display = function(value)
  return string.format("Amended Trade Date: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: Amended Trade Date
bme_bmefixedincome_replay_bmegate_v1_6.amended_trade_date.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.amended_trade_date.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.amended_trade_date.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.amended_trade_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.amended_trade_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Amended Trade Type: Trade type of the amended/cancelled trade

bme_bmefixedincome_replay_bmegate_v1_6.amended_trade_type = {}

-- Size: Amended Trade Type
bme_bmefixedincome_replay_bmegate_v1_6.amended_trade_type.size = 1

-- Parse: Amended Trade Type
bme_bmefixedincome_replay_bmegate_v1_6.amended_trade_type.parse = TvbRange.string

-- Display: Amended Trade Type
bme_bmefixedincome_replay_bmegate_v1_6.amended_trade_type.labels = {
  ["M"] = "Amended Trade Type: Market (M)",
  ["K"] = "Amended Trade Type: Block Trade (K)",
  ["X"] = "Amended Trade Type: Cancellation (X)",
  ["T"] = "Amended Trade Type: Trade Amendment (T)",
  ["Q"] = "Amended Trade Type: Application (Q)",
  ["A"] = "Amended Trade Type: Block Trade With Settlement Date Equal To Session Date (A)",
  ["B"] = "Amended Trade Type: Application With Settlement Date Equal To Session Date (B)",
  ["C"] = "Amended Trade Type: Repo Block Trade (C)",
  ["D"] = "Amended Trade Type: Repo Application (D)",
  ["E"] = "Amended Trade Type: Repo Block Trade With Start Date Equal To Session Date (E)",
  ["F"] = "Amended Trade Type: Repo Application With Start Date Equal To Session Date (F)",
  ["3"] = "Amended Trade Type: Rfq (3)",
}

bme_bmefixedincome_replay_bmegate_v1_6.amended_trade_type.display = function(value)
  return bme_bmefixedincome_replay_bmegate_v1_6.amended_trade_type.labels[value] or "Amended Trade Type: Unknown("..value..")"
end

-- Dissect: Amended Trade Type
bme_bmefixedincome_replay_bmegate_v1_6.amended_trade_type.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.amended_trade_type.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.amended_trade_type.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.amended_trade_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.amended_trade_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ask Orders 1: Sell number of orders

bme_bmefixedincome_replay_bmegate_v1_6.ask_orders_1 = {}

-- Size: Ask Orders 1
bme_bmefixedincome_replay_bmegate_v1_6.ask_orders_1.size = 2

-- Parse: Ask Orders 1
bme_bmefixedincome_replay_bmegate_v1_6.ask_orders_1.parse = TvbRange.le_uint

-- Display: Ask Orders 1
bme_bmefixedincome_replay_bmegate_v1_6.ask_orders_1.display = function(value)
  return "Ask Orders 1: "..value
end

-- Dissect: Ask Orders 1
bme_bmefixedincome_replay_bmegate_v1_6.ask_orders_1.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.ask_orders_1.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.ask_orders_1.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.ask_orders_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.ask_orders_1, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ask Orders 2: Sell number of orders level 2

bme_bmefixedincome_replay_bmegate_v1_6.ask_orders_2 = {}

-- Size: Ask Orders 2
bme_bmefixedincome_replay_bmegate_v1_6.ask_orders_2.size = 2

-- Parse: Ask Orders 2
bme_bmefixedincome_replay_bmegate_v1_6.ask_orders_2.parse = TvbRange.le_uint

-- Display: Ask Orders 2
bme_bmefixedincome_replay_bmegate_v1_6.ask_orders_2.display = function(value)
  return "Ask Orders 2: "..value
end

-- Dissect: Ask Orders 2
bme_bmefixedincome_replay_bmegate_v1_6.ask_orders_2.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.ask_orders_2.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.ask_orders_2.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.ask_orders_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.ask_orders_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ask Orders 3: Sell number of orders level 3

bme_bmefixedincome_replay_bmegate_v1_6.ask_orders_3 = {}

-- Size: Ask Orders 3
bme_bmefixedincome_replay_bmegate_v1_6.ask_orders_3.size = 2

-- Parse: Ask Orders 3
bme_bmefixedincome_replay_bmegate_v1_6.ask_orders_3.parse = TvbRange.le_uint

-- Display: Ask Orders 3
bme_bmefixedincome_replay_bmegate_v1_6.ask_orders_3.display = function(value)
  return "Ask Orders 3: "..value
end

-- Dissect: Ask Orders 3
bme_bmefixedincome_replay_bmegate_v1_6.ask_orders_3.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.ask_orders_3.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.ask_orders_3.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.ask_orders_3.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.ask_orders_3, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ask Orders 4: Sell number of orders level 4

bme_bmefixedincome_replay_bmegate_v1_6.ask_orders_4 = {}

-- Size: Ask Orders 4
bme_bmefixedincome_replay_bmegate_v1_6.ask_orders_4.size = 2

-- Parse: Ask Orders 4
bme_bmefixedincome_replay_bmegate_v1_6.ask_orders_4.parse = TvbRange.le_uint

-- Display: Ask Orders 4
bme_bmefixedincome_replay_bmegate_v1_6.ask_orders_4.display = function(value)
  return "Ask Orders 4: "..value
end

-- Dissect: Ask Orders 4
bme_bmefixedincome_replay_bmegate_v1_6.ask_orders_4.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.ask_orders_4.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.ask_orders_4.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.ask_orders_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.ask_orders_4, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ask Orders 5: Sell number of orders level 5

bme_bmefixedincome_replay_bmegate_v1_6.ask_orders_5 = {}

-- Size: Ask Orders 5
bme_bmefixedincome_replay_bmegate_v1_6.ask_orders_5.size = 2

-- Parse: Ask Orders 5
bme_bmefixedincome_replay_bmegate_v1_6.ask_orders_5.parse = TvbRange.le_uint

-- Display: Ask Orders 5
bme_bmefixedincome_replay_bmegate_v1_6.ask_orders_5.display = function(value)
  return "Ask Orders 5: "..value
end

-- Dissect: Ask Orders 5
bme_bmefixedincome_replay_bmegate_v1_6.ask_orders_5.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.ask_orders_5.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.ask_orders_5.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.ask_orders_5.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.ask_orders_5, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ask Px 1: Sell price

bme_bmefixedincome_replay_bmegate_v1_6.ask_px_1 = {}

-- Size: Ask Px 1
bme_bmefixedincome_replay_bmegate_v1_6.ask_px_1.size = 8

-- Parse: Ask Px 1
bme_bmefixedincome_replay_bmegate_v1_6.ask_px_1.parse = TvbRange.le_int64

-- Display: Ask Px 1
bme_bmefixedincome_replay_bmegate_v1_6.ask_px_1.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Ask Px 1: Market Orders"
  end

  return "Ask Px 1: "..value
end

-- Translate: Ask Px 1
bme_bmefixedincome_replay_bmegate_v1_6.ask_px_1.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/1000000
end

-- Dissect: Ask Px 1
bme_bmefixedincome_replay_bmegate_v1_6.ask_px_1.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.ask_px_1.size
  local range = buffer(offset, length)
  local raw = bme_bmefixedincome_replay_bmegate_v1_6.ask_px_1.parse(range)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.ask_px_1.translate(raw)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.ask_px_1.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.ask_px_1, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ask Px 2: Sell price level 2

bme_bmefixedincome_replay_bmegate_v1_6.ask_px_2 = {}

-- Size: Ask Px 2
bme_bmefixedincome_replay_bmegate_v1_6.ask_px_2.size = 8

-- Parse: Ask Px 2
bme_bmefixedincome_replay_bmegate_v1_6.ask_px_2.parse = TvbRange.le_int64

-- Display: Ask Px 2
bme_bmefixedincome_replay_bmegate_v1_6.ask_px_2.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Ask Px 2: Market Orders"
  end

  return "Ask Px 2: "..value
end

-- Translate: Ask Px 2
bme_bmefixedincome_replay_bmegate_v1_6.ask_px_2.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/1000000
end

-- Dissect: Ask Px 2
bme_bmefixedincome_replay_bmegate_v1_6.ask_px_2.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.ask_px_2.size
  local range = buffer(offset, length)
  local raw = bme_bmefixedincome_replay_bmegate_v1_6.ask_px_2.parse(range)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.ask_px_2.translate(raw)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.ask_px_2.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.ask_px_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ask Px 3: Sell price level 3

bme_bmefixedincome_replay_bmegate_v1_6.ask_px_3 = {}

-- Size: Ask Px 3
bme_bmefixedincome_replay_bmegate_v1_6.ask_px_3.size = 8

-- Parse: Ask Px 3
bme_bmefixedincome_replay_bmegate_v1_6.ask_px_3.parse = TvbRange.le_int64

-- Display: Ask Px 3
bme_bmefixedincome_replay_bmegate_v1_6.ask_px_3.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Ask Px 3: Market Orders"
  end

  return "Ask Px 3: "..value
end

-- Translate: Ask Px 3
bme_bmefixedincome_replay_bmegate_v1_6.ask_px_3.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/1000000
end

-- Dissect: Ask Px 3
bme_bmefixedincome_replay_bmegate_v1_6.ask_px_3.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.ask_px_3.size
  local range = buffer(offset, length)
  local raw = bme_bmefixedincome_replay_bmegate_v1_6.ask_px_3.parse(range)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.ask_px_3.translate(raw)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.ask_px_3.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.ask_px_3, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ask Px 4: Sell price level 4

bme_bmefixedincome_replay_bmegate_v1_6.ask_px_4 = {}

-- Size: Ask Px 4
bme_bmefixedincome_replay_bmegate_v1_6.ask_px_4.size = 8

-- Parse: Ask Px 4
bme_bmefixedincome_replay_bmegate_v1_6.ask_px_4.parse = TvbRange.le_int64

-- Display: Ask Px 4
bme_bmefixedincome_replay_bmegate_v1_6.ask_px_4.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Ask Px 4: Market Orders"
  end

  return "Ask Px 4: "..value
end

-- Translate: Ask Px 4
bme_bmefixedincome_replay_bmegate_v1_6.ask_px_4.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/1000000
end

-- Dissect: Ask Px 4
bme_bmefixedincome_replay_bmegate_v1_6.ask_px_4.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.ask_px_4.size
  local range = buffer(offset, length)
  local raw = bme_bmefixedincome_replay_bmegate_v1_6.ask_px_4.parse(range)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.ask_px_4.translate(raw)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.ask_px_4.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.ask_px_4, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ask Px 5: Sell price level 5

bme_bmefixedincome_replay_bmegate_v1_6.ask_px_5 = {}

-- Size: Ask Px 5
bme_bmefixedincome_replay_bmegate_v1_6.ask_px_5.size = 8

-- Parse: Ask Px 5
bme_bmefixedincome_replay_bmegate_v1_6.ask_px_5.parse = TvbRange.le_int64

-- Display: Ask Px 5
bme_bmefixedincome_replay_bmegate_v1_6.ask_px_5.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Ask Px 5: Market Orders"
  end

  return "Ask Px 5: "..value
end

-- Translate: Ask Px 5
bme_bmefixedincome_replay_bmegate_v1_6.ask_px_5.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/1000000
end

-- Dissect: Ask Px 5
bme_bmefixedincome_replay_bmegate_v1_6.ask_px_5.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.ask_px_5.size
  local range = buffer(offset, length)
  local raw = bme_bmefixedincome_replay_bmegate_v1_6.ask_px_5.parse(range)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.ask_px_5.translate(raw)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.ask_px_5.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.ask_px_5, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ask Size 1: Sell volume

bme_bmefixedincome_replay_bmegate_v1_6.ask_size_1 = {}

-- Size: Ask Size 1
bme_bmefixedincome_replay_bmegate_v1_6.ask_size_1.size = 4

-- Parse: Ask Size 1
bme_bmefixedincome_replay_bmegate_v1_6.ask_size_1.parse = TvbRange.le_uint

-- Display: Ask Size 1
bme_bmefixedincome_replay_bmegate_v1_6.ask_size_1.display = function(value)
  return "Ask Size 1: "..value
end

-- Dissect: Ask Size 1
bme_bmefixedincome_replay_bmegate_v1_6.ask_size_1.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.ask_size_1.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.ask_size_1.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.ask_size_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.ask_size_1, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ask Size 2: Sell volume level 2

bme_bmefixedincome_replay_bmegate_v1_6.ask_size_2 = {}

-- Size: Ask Size 2
bme_bmefixedincome_replay_bmegate_v1_6.ask_size_2.size = 4

-- Parse: Ask Size 2
bme_bmefixedincome_replay_bmegate_v1_6.ask_size_2.parse = TvbRange.le_uint

-- Display: Ask Size 2
bme_bmefixedincome_replay_bmegate_v1_6.ask_size_2.display = function(value)
  return "Ask Size 2: "..value
end

-- Dissect: Ask Size 2
bme_bmefixedincome_replay_bmegate_v1_6.ask_size_2.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.ask_size_2.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.ask_size_2.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.ask_size_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.ask_size_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ask Size 3: Sell volume level 3

bme_bmefixedincome_replay_bmegate_v1_6.ask_size_3 = {}

-- Size: Ask Size 3
bme_bmefixedincome_replay_bmegate_v1_6.ask_size_3.size = 4

-- Parse: Ask Size 3
bme_bmefixedincome_replay_bmegate_v1_6.ask_size_3.parse = TvbRange.le_uint

-- Display: Ask Size 3
bme_bmefixedincome_replay_bmegate_v1_6.ask_size_3.display = function(value)
  return "Ask Size 3: "..value
end

-- Dissect: Ask Size 3
bme_bmefixedincome_replay_bmegate_v1_6.ask_size_3.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.ask_size_3.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.ask_size_3.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.ask_size_3.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.ask_size_3, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ask Size 4: Sell volume level 4

bme_bmefixedincome_replay_bmegate_v1_6.ask_size_4 = {}

-- Size: Ask Size 4
bme_bmefixedincome_replay_bmegate_v1_6.ask_size_4.size = 4

-- Parse: Ask Size 4
bme_bmefixedincome_replay_bmegate_v1_6.ask_size_4.parse = TvbRange.le_uint

-- Display: Ask Size 4
bme_bmefixedincome_replay_bmegate_v1_6.ask_size_4.display = function(value)
  return "Ask Size 4: "..value
end

-- Dissect: Ask Size 4
bme_bmefixedincome_replay_bmegate_v1_6.ask_size_4.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.ask_size_4.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.ask_size_4.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.ask_size_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.ask_size_4, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ask Size 5: Sell volume level 5

bme_bmefixedincome_replay_bmegate_v1_6.ask_size_5 = {}

-- Size: Ask Size 5
bme_bmefixedincome_replay_bmegate_v1_6.ask_size_5.size = 4

-- Parse: Ask Size 5
bme_bmefixedincome_replay_bmegate_v1_6.ask_size_5.parse = TvbRange.le_uint

-- Display: Ask Size 5
bme_bmefixedincome_replay_bmegate_v1_6.ask_size_5.display = function(value)
  return "Ask Size 5: "..value
end

-- Dissect: Ask Size 5
bme_bmefixedincome_replay_bmegate_v1_6.ask_size_5.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.ask_size_5.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.ask_size_5.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.ask_size_5.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.ask_size_5, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Benc Rfpt Flag: Benchmark or Reference Price Indicator MMT

bme_bmefixedincome_replay_bmegate_v1_6.benc_rfpt_flag = {}

-- Size: Benc Rfpt Flag
bme_bmefixedincome_replay_bmegate_v1_6.benc_rfpt_flag.size = 1

-- Parse: Benc Rfpt Flag
bme_bmefixedincome_replay_bmegate_v1_6.benc_rfpt_flag.parse = TvbRange.string

-- Display: Benc Rfpt Flag
bme_bmefixedincome_replay_bmegate_v1_6.benc_rfpt_flag.display = function(value)
  if value == " " then
    return "Benc Rfpt Flag: Normal Trade (<whitespace>)"
  end
  if value == "6" then
    return "Benc Rfpt Flag: Benchmark Trade Benc (6)"
  end

  return "Benc Rfpt Flag: Unknown("..value..")"
end

-- Dissect: Benc Rfpt Flag
bme_bmefixedincome_replay_bmegate_v1_6.benc_rfpt_flag.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.benc_rfpt_flag.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.benc_rfpt_flag.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.benc_rfpt_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.benc_rfpt_flag, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Benchmark

bme_bmefixedincome_replay_bmegate_v1_6.benchmark = {}

-- Size: Benchmark
bme_bmefixedincome_replay_bmegate_v1_6.benchmark.size = 1

-- Parse: Benchmark
bme_bmefixedincome_replay_bmegate_v1_6.benchmark.parse = TvbRange.uint

-- Display: Benchmark
bme_bmefixedincome_replay_bmegate_v1_6.benchmark.display = function(value)
  if value == 0 then
    return "Benchmark: False (0)"
  end
  if value == 1 then
    return "Benchmark: True (1)"
  end
  if value == 255 then
    return "Benchmark: No Value"
  end

  return "Benchmark: Unknown("..value..")"
end

-- Dissect: Benchmark
bme_bmefixedincome_replay_bmegate_v1_6.benchmark.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.benchmark.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.benchmark.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.benchmark.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.benchmark, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Benchmark Curve Points Units: Benchmark Curve Point for Index term

bme_bmefixedincome_replay_bmegate_v1_6.benchmark_curve_points_units = {}

-- Size: Benchmark Curve Points Units
bme_bmefixedincome_replay_bmegate_v1_6.benchmark_curve_points_units.size = 4

-- Display: Benchmark Curve Points Units
bme_bmefixedincome_replay_bmegate_v1_6.benchmark_curve_points_units.labels = {
  ["DAYS"] = "Benchmark Curve Points Units: Days (DAYS)",
  ["WEEK"] = "Benchmark Curve Points Units: Week (WEEK)",
  ["MNTH"] = "Benchmark Curve Points Units: Month (MNTH)",
  ["YEAR"] = "Benchmark Curve Points Units: Year (YEAR)",
}

bme_bmefixedincome_replay_bmegate_v1_6.benchmark_curve_points_units.display = function(value)
  return bme_bmefixedincome_replay_bmegate_v1_6.benchmark_curve_points_units.labels[value] or "Benchmark Curve Points Units: Unknown("..value..")"
end

-- Dissect: Benchmark Curve Points Units
bme_bmefixedincome_replay_bmegate_v1_6.benchmark_curve_points_units.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.benchmark_curve_points_units.size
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

  local display = bme_bmefixedincome_replay_bmegate_v1_6.benchmark_curve_points_units.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.benchmark_curve_points_units, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Benchmark Curve Points Value: Benchmark Curve Point for Index term

bme_bmefixedincome_replay_bmegate_v1_6.benchmark_curve_points_value = {}

-- Size: Benchmark Curve Points Value
bme_bmefixedincome_replay_bmegate_v1_6.benchmark_curve_points_value.size = 1

-- Parse: Benchmark Curve Points Value
bme_bmefixedincome_replay_bmegate_v1_6.benchmark_curve_points_value.parse = TvbRange.uint

-- Display: Benchmark Curve Points Value
bme_bmefixedincome_replay_bmegate_v1_6.benchmark_curve_points_value.display = function(value)
  return "Benchmark Curve Points Value: "..value
end

-- Dissect: Benchmark Curve Points Value
bme_bmefixedincome_replay_bmegate_v1_6.benchmark_curve_points_value.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.benchmark_curve_points_value.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.benchmark_curve_points_value.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.benchmark_curve_points_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.benchmark_curve_points_value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Benchmark Security Id

bme_bmefixedincome_replay_bmegate_v1_6.benchmark_security_id = {}

-- Size: Benchmark Security Id
bme_bmefixedincome_replay_bmegate_v1_6.benchmark_security_id.size = 25

-- Display: Benchmark Security Id
bme_bmefixedincome_replay_bmegate_v1_6.benchmark_security_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Benchmark Security Id: No Value"
  end

  return "Benchmark Security Id: "..value
end

-- Dissect: Benchmark Security Id
bme_bmefixedincome_replay_bmegate_v1_6.benchmark_security_id.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.benchmark_security_id.size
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

  local display = bme_bmefixedincome_replay_bmegate_v1_6.benchmark_security_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.benchmark_security_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Orders 1: Buy number of orders

bme_bmefixedincome_replay_bmegate_v1_6.bid_orders_1 = {}

-- Size: Bid Orders 1
bme_bmefixedincome_replay_bmegate_v1_6.bid_orders_1.size = 2

-- Parse: Bid Orders 1
bme_bmefixedincome_replay_bmegate_v1_6.bid_orders_1.parse = TvbRange.le_uint

-- Display: Bid Orders 1
bme_bmefixedincome_replay_bmegate_v1_6.bid_orders_1.display = function(value)
  return "Bid Orders 1: "..value
end

-- Dissect: Bid Orders 1
bme_bmefixedincome_replay_bmegate_v1_6.bid_orders_1.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.bid_orders_1.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.bid_orders_1.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.bid_orders_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.bid_orders_1, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Orders 2: Buy number of orders level 2

bme_bmefixedincome_replay_bmegate_v1_6.bid_orders_2 = {}

-- Size: Bid Orders 2
bme_bmefixedincome_replay_bmegate_v1_6.bid_orders_2.size = 2

-- Parse: Bid Orders 2
bme_bmefixedincome_replay_bmegate_v1_6.bid_orders_2.parse = TvbRange.le_uint

-- Display: Bid Orders 2
bme_bmefixedincome_replay_bmegate_v1_6.bid_orders_2.display = function(value)
  return "Bid Orders 2: "..value
end

-- Dissect: Bid Orders 2
bme_bmefixedincome_replay_bmegate_v1_6.bid_orders_2.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.bid_orders_2.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.bid_orders_2.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.bid_orders_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.bid_orders_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Orders 3: Buy number of orders level 3

bme_bmefixedincome_replay_bmegate_v1_6.bid_orders_3 = {}

-- Size: Bid Orders 3
bme_bmefixedincome_replay_bmegate_v1_6.bid_orders_3.size = 2

-- Parse: Bid Orders 3
bme_bmefixedincome_replay_bmegate_v1_6.bid_orders_3.parse = TvbRange.le_uint

-- Display: Bid Orders 3
bme_bmefixedincome_replay_bmegate_v1_6.bid_orders_3.display = function(value)
  return "Bid Orders 3: "..value
end

-- Dissect: Bid Orders 3
bme_bmefixedincome_replay_bmegate_v1_6.bid_orders_3.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.bid_orders_3.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.bid_orders_3.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.bid_orders_3.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.bid_orders_3, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Orders 4: Buy number of orders level 4

bme_bmefixedincome_replay_bmegate_v1_6.bid_orders_4 = {}

-- Size: Bid Orders 4
bme_bmefixedincome_replay_bmegate_v1_6.bid_orders_4.size = 2

-- Parse: Bid Orders 4
bme_bmefixedincome_replay_bmegate_v1_6.bid_orders_4.parse = TvbRange.le_uint

-- Display: Bid Orders 4
bme_bmefixedincome_replay_bmegate_v1_6.bid_orders_4.display = function(value)
  return "Bid Orders 4: "..value
end

-- Dissect: Bid Orders 4
bme_bmefixedincome_replay_bmegate_v1_6.bid_orders_4.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.bid_orders_4.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.bid_orders_4.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.bid_orders_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.bid_orders_4, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Orders 5: Buy number of orders level 5

bme_bmefixedincome_replay_bmegate_v1_6.bid_orders_5 = {}

-- Size: Bid Orders 5
bme_bmefixedincome_replay_bmegate_v1_6.bid_orders_5.size = 2

-- Parse: Bid Orders 5
bme_bmefixedincome_replay_bmegate_v1_6.bid_orders_5.parse = TvbRange.le_uint

-- Display: Bid Orders 5
bme_bmefixedincome_replay_bmegate_v1_6.bid_orders_5.display = function(value)
  return "Bid Orders 5: "..value
end

-- Dissect: Bid Orders 5
bme_bmefixedincome_replay_bmegate_v1_6.bid_orders_5.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.bid_orders_5.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.bid_orders_5.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.bid_orders_5.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.bid_orders_5, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Px 1: Buy price

bme_bmefixedincome_replay_bmegate_v1_6.bid_px_1 = {}

-- Size: Bid Px 1
bme_bmefixedincome_replay_bmegate_v1_6.bid_px_1.size = 8

-- Parse: Bid Px 1
bme_bmefixedincome_replay_bmegate_v1_6.bid_px_1.parse = TvbRange.le_int64

-- Display: Bid Px 1
bme_bmefixedincome_replay_bmegate_v1_6.bid_px_1.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Bid Px 1: Market Orders"
  end

  return "Bid Px 1: "..value
end

-- Translate: Bid Px 1
bme_bmefixedincome_replay_bmegate_v1_6.bid_px_1.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/1000000
end

-- Dissect: Bid Px 1
bme_bmefixedincome_replay_bmegate_v1_6.bid_px_1.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.bid_px_1.size
  local range = buffer(offset, length)
  local raw = bme_bmefixedincome_replay_bmegate_v1_6.bid_px_1.parse(range)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.bid_px_1.translate(raw)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.bid_px_1.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.bid_px_1, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Px 2: Buy price level 2

bme_bmefixedincome_replay_bmegate_v1_6.bid_px_2 = {}

-- Size: Bid Px 2
bme_bmefixedincome_replay_bmegate_v1_6.bid_px_2.size = 8

-- Parse: Bid Px 2
bme_bmefixedincome_replay_bmegate_v1_6.bid_px_2.parse = TvbRange.le_int64

-- Display: Bid Px 2
bme_bmefixedincome_replay_bmegate_v1_6.bid_px_2.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Bid Px 2: Market Orders"
  end

  return "Bid Px 2: "..value
end

-- Translate: Bid Px 2
bme_bmefixedincome_replay_bmegate_v1_6.bid_px_2.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/1000000
end

-- Dissect: Bid Px 2
bme_bmefixedincome_replay_bmegate_v1_6.bid_px_2.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.bid_px_2.size
  local range = buffer(offset, length)
  local raw = bme_bmefixedincome_replay_bmegate_v1_6.bid_px_2.parse(range)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.bid_px_2.translate(raw)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.bid_px_2.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.bid_px_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Px 3: Buy price level 3

bme_bmefixedincome_replay_bmegate_v1_6.bid_px_3 = {}

-- Size: Bid Px 3
bme_bmefixedincome_replay_bmegate_v1_6.bid_px_3.size = 8

-- Parse: Bid Px 3
bme_bmefixedincome_replay_bmegate_v1_6.bid_px_3.parse = TvbRange.le_int64

-- Display: Bid Px 3
bme_bmefixedincome_replay_bmegate_v1_6.bid_px_3.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Bid Px 3: Market Orders"
  end

  return "Bid Px 3: "..value
end

-- Translate: Bid Px 3
bme_bmefixedincome_replay_bmegate_v1_6.bid_px_3.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/1000000
end

-- Dissect: Bid Px 3
bme_bmefixedincome_replay_bmegate_v1_6.bid_px_3.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.bid_px_3.size
  local range = buffer(offset, length)
  local raw = bme_bmefixedincome_replay_bmegate_v1_6.bid_px_3.parse(range)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.bid_px_3.translate(raw)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.bid_px_3.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.bid_px_3, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Px 4: Buy price level 4

bme_bmefixedincome_replay_bmegate_v1_6.bid_px_4 = {}

-- Size: Bid Px 4
bme_bmefixedincome_replay_bmegate_v1_6.bid_px_4.size = 8

-- Parse: Bid Px 4
bme_bmefixedincome_replay_bmegate_v1_6.bid_px_4.parse = TvbRange.le_int64

-- Display: Bid Px 4
bme_bmefixedincome_replay_bmegate_v1_6.bid_px_4.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Bid Px 4: Market Orders"
  end

  return "Bid Px 4: "..value
end

-- Translate: Bid Px 4
bme_bmefixedincome_replay_bmegate_v1_6.bid_px_4.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/1000000
end

-- Dissect: Bid Px 4
bme_bmefixedincome_replay_bmegate_v1_6.bid_px_4.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.bid_px_4.size
  local range = buffer(offset, length)
  local raw = bme_bmefixedincome_replay_bmegate_v1_6.bid_px_4.parse(range)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.bid_px_4.translate(raw)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.bid_px_4.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.bid_px_4, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Px 5: Buy price level 5

bme_bmefixedincome_replay_bmegate_v1_6.bid_px_5 = {}

-- Size: Bid Px 5
bme_bmefixedincome_replay_bmegate_v1_6.bid_px_5.size = 8

-- Parse: Bid Px 5
bme_bmefixedincome_replay_bmegate_v1_6.bid_px_5.parse = TvbRange.le_int64

-- Display: Bid Px 5
bme_bmefixedincome_replay_bmegate_v1_6.bid_px_5.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Bid Px 5: Market Orders"
  end

  return "Bid Px 5: "..value
end

-- Translate: Bid Px 5
bme_bmefixedincome_replay_bmegate_v1_6.bid_px_5.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/1000000
end

-- Dissect: Bid Px 5
bme_bmefixedincome_replay_bmegate_v1_6.bid_px_5.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.bid_px_5.size
  local range = buffer(offset, length)
  local raw = bme_bmefixedincome_replay_bmegate_v1_6.bid_px_5.parse(range)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.bid_px_5.translate(raw)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.bid_px_5.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.bid_px_5, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Size 1: Buy volume

bme_bmefixedincome_replay_bmegate_v1_6.bid_size_1 = {}

-- Size: Bid Size 1
bme_bmefixedincome_replay_bmegate_v1_6.bid_size_1.size = 4

-- Parse: Bid Size 1
bme_bmefixedincome_replay_bmegate_v1_6.bid_size_1.parse = TvbRange.le_uint

-- Display: Bid Size 1
bme_bmefixedincome_replay_bmegate_v1_6.bid_size_1.display = function(value)
  return "Bid Size 1: "..value
end

-- Dissect: Bid Size 1
bme_bmefixedincome_replay_bmegate_v1_6.bid_size_1.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.bid_size_1.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.bid_size_1.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.bid_size_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.bid_size_1, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Size 2: Buy volume level 2

bme_bmefixedincome_replay_bmegate_v1_6.bid_size_2 = {}

-- Size: Bid Size 2
bme_bmefixedincome_replay_bmegate_v1_6.bid_size_2.size = 4

-- Parse: Bid Size 2
bme_bmefixedincome_replay_bmegate_v1_6.bid_size_2.parse = TvbRange.le_uint

-- Display: Bid Size 2
bme_bmefixedincome_replay_bmegate_v1_6.bid_size_2.display = function(value)
  return "Bid Size 2: "..value
end

-- Dissect: Bid Size 2
bme_bmefixedincome_replay_bmegate_v1_6.bid_size_2.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.bid_size_2.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.bid_size_2.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.bid_size_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.bid_size_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Size 3: Buy volume level 3

bme_bmefixedincome_replay_bmegate_v1_6.bid_size_3 = {}

-- Size: Bid Size 3
bme_bmefixedincome_replay_bmegate_v1_6.bid_size_3.size = 4

-- Parse: Bid Size 3
bme_bmefixedincome_replay_bmegate_v1_6.bid_size_3.parse = TvbRange.le_uint

-- Display: Bid Size 3
bme_bmefixedincome_replay_bmegate_v1_6.bid_size_3.display = function(value)
  return "Bid Size 3: "..value
end

-- Dissect: Bid Size 3
bme_bmefixedincome_replay_bmegate_v1_6.bid_size_3.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.bid_size_3.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.bid_size_3.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.bid_size_3.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.bid_size_3, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Size 4: Buy volume level 4

bme_bmefixedincome_replay_bmegate_v1_6.bid_size_4 = {}

-- Size: Bid Size 4
bme_bmefixedincome_replay_bmegate_v1_6.bid_size_4.size = 4

-- Parse: Bid Size 4
bme_bmefixedincome_replay_bmegate_v1_6.bid_size_4.parse = TvbRange.le_uint

-- Display: Bid Size 4
bme_bmefixedincome_replay_bmegate_v1_6.bid_size_4.display = function(value)
  return "Bid Size 4: "..value
end

-- Dissect: Bid Size 4
bme_bmefixedincome_replay_bmegate_v1_6.bid_size_4.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.bid_size_4.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.bid_size_4.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.bid_size_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.bid_size_4, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Size 5: Buy volume level 5

bme_bmefixedincome_replay_bmegate_v1_6.bid_size_5 = {}

-- Size: Bid Size 5
bme_bmefixedincome_replay_bmegate_v1_6.bid_size_5.size = 4

-- Parse: Bid Size 5
bme_bmefixedincome_replay_bmegate_v1_6.bid_size_5.parse = TvbRange.le_uint

-- Display: Bid Size 5
bme_bmefixedincome_replay_bmegate_v1_6.bid_size_5.display = function(value)
  return "Bid Size 5: "..value
end

-- Dissect: Bid Size 5
bme_bmefixedincome_replay_bmegate_v1_6.bid_size_5.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.bid_size_5.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.bid_size_5.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.bid_size_5.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.bid_size_5, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Block Static Range: Static range for parametrised blocks

bme_bmefixedincome_replay_bmegate_v1_6.block_static_range = {}

-- Size: Block Static Range
bme_bmefixedincome_replay_bmegate_v1_6.block_static_range.size = 8

-- Parse: Block Static Range
bme_bmefixedincome_replay_bmegate_v1_6.block_static_range.parse = TvbRange.le_int64

-- Display: Block Static Range
bme_bmefixedincome_replay_bmegate_v1_6.block_static_range.display = function(value)
  return "Block Static Range: "..value
end

-- Translate: Block Static Range
bme_bmefixedincome_replay_bmegate_v1_6.block_static_range.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Block Static Range
bme_bmefixedincome_replay_bmegate_v1_6.block_static_range.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.block_static_range.size
  local range = buffer(offset, length)
  local raw = bme_bmefixedincome_replay_bmegate_v1_6.block_static_range.parse(range)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.block_static_range.translate(raw)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.block_static_range.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.block_static_range, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bond Seniority

bme_bmefixedincome_replay_bmegate_v1_6.bond_seniority = {}

-- Size: Bond Seniority
bme_bmefixedincome_replay_bmegate_v1_6.bond_seniority.size = 4

-- Display: Bond Seniority
bme_bmefixedincome_replay_bmegate_v1_6.bond_seniority.labels = {
  ["SNDB"] = "Bond Seniority: Senior (SNDB)",
  ["MZZD"] = "Bond Seniority: Mezzanine (MZZD)",
  ["SBOD"] = "Bond Seniority: Subordinated (SBOD)",
  ["JUND"] = "Bond Seniority: Junior (JUND)",
}

bme_bmefixedincome_replay_bmegate_v1_6.bond_seniority.display = function(value)
  return bme_bmefixedincome_replay_bmegate_v1_6.bond_seniority.labels[value] or "Bond Seniority: Unknown("..value..")"
end

-- Dissect: Bond Seniority
bme_bmefixedincome_replay_bmegate_v1_6.bond_seniority.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.bond_seniority.size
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

  local display = bme_bmefixedincome_replay_bmegate_v1_6.bond_seniority.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.bond_seniority, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Buy Rf Qs Number: Number of buying RFQs

bme_bmefixedincome_replay_bmegate_v1_6.buy_rf_qs_number = {}

-- Size: Buy Rf Qs Number
bme_bmefixedincome_replay_bmegate_v1_6.buy_rf_qs_number.size = 2

-- Parse: Buy Rf Qs Number
bme_bmefixedincome_replay_bmegate_v1_6.buy_rf_qs_number.parse = TvbRange.le_uint

-- Display: Buy Rf Qs Number
bme_bmefixedincome_replay_bmegate_v1_6.buy_rf_qs_number.display = function(value)
  return "Buy Rf Qs Number: "..value
end

-- Dissect: Buy Rf Qs Number
bme_bmefixedincome_replay_bmegate_v1_6.buy_rf_qs_number.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.buy_rf_qs_number.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.buy_rf_qs_number.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.buy_rf_qs_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.buy_rf_qs_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Calculation Method

bme_bmefixedincome_replay_bmegate_v1_6.calculation_method = {}

-- Size: Calculation Method
bme_bmefixedincome_replay_bmegate_v1_6.calculation_method.size = 1

-- Parse: Calculation Method
bme_bmefixedincome_replay_bmegate_v1_6.calculation_method.parse = TvbRange.string

-- Display: Calculation Method
bme_bmefixedincome_replay_bmegate_v1_6.calculation_method.labels = {
  ["0"] = "Calculation Method: Thirty 360 US NASD (0)",
  ["1"] = "Calculation Method: Actual Actual (1)",
  ["2"] = "Calculation Method: Actual 360 (2)",
  ["3"] = "Calculation Method: Actual 365 (3)",
  ["4"] = "Calculation Method: Thirty 360 European (4)",
  ["5"] = "Calculation Method: If Days To Maturity 365 Actual 360 Else Actual 365 (5)",
}

bme_bmefixedincome_replay_bmegate_v1_6.calculation_method.display = function(value)
  return bme_bmefixedincome_replay_bmegate_v1_6.calculation_method.labels[value] or "Calculation Method: Unknown("..value..")"
end

-- Dissect: Calculation Method
bme_bmefixedincome_replay_bmegate_v1_6.calculation_method.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.calculation_method.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.calculation_method.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.calculation_method.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.calculation_method, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cfi Code

bme_bmefixedincome_replay_bmegate_v1_6.cfi_code = {}

-- Size: Cfi Code
bme_bmefixedincome_replay_bmegate_v1_6.cfi_code.size = 6

-- Display: Cfi Code
bme_bmefixedincome_replay_bmegate_v1_6.cfi_code.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Cfi Code: No Value"
  end

  return "Cfi Code: "..value
end

-- Dissect: Cfi Code
bme_bmefixedincome_replay_bmegate_v1_6.cfi_code.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.cfi_code.size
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

  local display = bme_bmefixedincome_replay_bmegate_v1_6.cfi_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.cfi_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Contract Multiplier: Conversion factor between price units and monetary units

bme_bmefixedincome_replay_bmegate_v1_6.contract_multiplier = {}

-- Size: Contract Multiplier
bme_bmefixedincome_replay_bmegate_v1_6.contract_multiplier.size = 8

-- Parse: Contract Multiplier
bme_bmefixedincome_replay_bmegate_v1_6.contract_multiplier.parse = TvbRange.le_int64

-- Display: Contract Multiplier
bme_bmefixedincome_replay_bmegate_v1_6.contract_multiplier.display = function(value)
  return "Contract Multiplier: "..value
end

-- Translate: Contract Multiplier
bme_bmefixedincome_replay_bmegate_v1_6.contract_multiplier.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Contract Multiplier
bme_bmefixedincome_replay_bmegate_v1_6.contract_multiplier.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.contract_multiplier.size
  local range = buffer(offset, length)
  local raw = bme_bmefixedincome_replay_bmegate_v1_6.contract_multiplier.parse(range)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.contract_multiplier.translate(raw)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.contract_multiplier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.contract_multiplier, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Coupon Payment Date

bme_bmefixedincome_replay_bmegate_v1_6.coupon_payment_date = {}

-- Size: Coupon Payment Date
bme_bmefixedincome_replay_bmegate_v1_6.coupon_payment_date.size = 4

-- Parse: Coupon Payment Date
bme_bmefixedincome_replay_bmegate_v1_6.coupon_payment_date.parse = TvbRange.le_int

-- Display: Coupon Payment Date
bme_bmefixedincome_replay_bmegate_v1_6.coupon_payment_date.display = function(value)
  return string.format("Coupon Payment Date: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: Coupon Payment Date
bme_bmefixedincome_replay_bmegate_v1_6.coupon_payment_date.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.coupon_payment_date.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.coupon_payment_date.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.coupon_payment_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.coupon_payment_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Coupon Periodicity: Coupon Periodicity in Number of Months

bme_bmefixedincome_replay_bmegate_v1_6.coupon_periodicity = {}

-- Size: Coupon Periodicity
bme_bmefixedincome_replay_bmegate_v1_6.coupon_periodicity.size = 1

-- Parse: Coupon Periodicity
bme_bmefixedincome_replay_bmegate_v1_6.coupon_periodicity.parse = TvbRange.uint

-- Display: Coupon Periodicity
bme_bmefixedincome_replay_bmegate_v1_6.coupon_periodicity.display = function(value)
  return "Coupon Periodicity: "..value
end

-- Dissect: Coupon Periodicity
bme_bmefixedincome_replay_bmegate_v1_6.coupon_periodicity.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.coupon_periodicity.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.coupon_periodicity.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.coupon_periodicity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.coupon_periodicity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Coupon Quotation

bme_bmefixedincome_replay_bmegate_v1_6.coupon_quotation = {}

-- Size: Coupon Quotation
bme_bmefixedincome_replay_bmegate_v1_6.coupon_quotation.size = 1

-- Parse: Coupon Quotation
bme_bmefixedincome_replay_bmegate_v1_6.coupon_quotation.parse = TvbRange.uint

-- Display: Coupon Quotation
bme_bmefixedincome_replay_bmegate_v1_6.coupon_quotation.display = function(value)
  if value == 0 then
    return "Coupon Quotation: False (0)"
  end
  if value == 1 then
    return "Coupon Quotation: True (1)"
  end
  if value == 255 then
    return "Coupon Quotation: No Value"
  end

  return "Coupon Quotation: Unknown("..value..")"
end

-- Dissect: Coupon Quotation
bme_bmefixedincome_replay_bmegate_v1_6.coupon_quotation.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.coupon_quotation.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.coupon_quotation.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.coupon_quotation.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.coupon_quotation, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Coupon Rate

bme_bmefixedincome_replay_bmegate_v1_6.coupon_rate = {}

-- Size: Coupon Rate
bme_bmefixedincome_replay_bmegate_v1_6.coupon_rate.size = 8

-- Parse: Coupon Rate
bme_bmefixedincome_replay_bmegate_v1_6.coupon_rate.parse = TvbRange.le_int64

-- Display: Coupon Rate
bme_bmefixedincome_replay_bmegate_v1_6.coupon_rate.display = function(value)
  return "Coupon Rate: "..value
end

-- Translate: Coupon Rate
bme_bmefixedincome_replay_bmegate_v1_6.coupon_rate.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Coupon Rate
bme_bmefixedincome_replay_bmegate_v1_6.coupon_rate.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.coupon_rate.size
  local range = buffer(offset, length)
  local raw = bme_bmefixedincome_replay_bmegate_v1_6.coupon_rate.parse(range)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.coupon_rate.translate(raw)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.coupon_rate.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.coupon_rate, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Coupon Type

bme_bmefixedincome_replay_bmegate_v1_6.coupon_type = {}

-- Size: Coupon Type
bme_bmefixedincome_replay_bmegate_v1_6.coupon_type.size = 1

-- Display: Coupon Type
bme_bmefixedincome_replay_bmegate_v1_6.coupon_type.display = function(value)
  if value == "F" then
    return "Coupon Type: Fixed (F)"
  end
  if value == "V" then
    return "Coupon Type: Variable (V)"
  end
  if value == " " then
    return "Coupon Type: Not Applicable (<whitespace>)"
  end

  return "Coupon Type: Unknown("..value..")"
end

-- Dissect: Coupon Type
bme_bmefixedincome_replay_bmegate_v1_6.coupon_type.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.coupon_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = bme_bmefixedincome_replay_bmegate_v1_6.coupon_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.coupon_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Currency: Currency code

bme_bmefixedincome_replay_bmegate_v1_6.currency = {}

-- Size: Currency
bme_bmefixedincome_replay_bmegate_v1_6.currency.size = 3

-- Display: Currency
bme_bmefixedincome_replay_bmegate_v1_6.currency.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Currency: No Value"
  end

  return "Currency: "..value
end

-- Dissect: Currency
bme_bmefixedincome_replay_bmegate_v1_6.currency.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.currency.size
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

  local display = bme_bmefixedincome_replay_bmegate_v1_6.currency.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.currency, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Data Code: Data field code

bme_bmefixedincome_replay_bmegate_v1_6.data_code = {}

-- Size: Data Code
bme_bmefixedincome_replay_bmegate_v1_6.data_code.size = 1

-- Parse: Data Code
bme_bmefixedincome_replay_bmegate_v1_6.data_code.parse = TvbRange.string

-- Display: Data Code
bme_bmefixedincome_replay_bmegate_v1_6.data_code.labels = {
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

bme_bmefixedincome_replay_bmegate_v1_6.data_code.display = function(value)
  return bme_bmefixedincome_replay_bmegate_v1_6.data_code.labels[value] or "Data Code: Unknown("..value..")"
end

-- Dissect: Data Code
bme_bmefixedincome_replay_bmegate_v1_6.data_code.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.data_code.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.data_code.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.data_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.data_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Data Count: Number of data values

bme_bmefixedincome_replay_bmegate_v1_6.data_count = {}

-- Size: Data Count
bme_bmefixedincome_replay_bmegate_v1_6.data_count.size = 1

-- Parse: Data Count
bme_bmefixedincome_replay_bmegate_v1_6.data_count.parse = TvbRange.uint

-- Display: Data Count
bme_bmefixedincome_replay_bmegate_v1_6.data_count.display = function(value)
  return "Data Count: "..value
end

-- Dissect: Data Count
bme_bmefixedincome_replay_bmegate_v1_6.data_count.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.data_count.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.data_count.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.data_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.data_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Data Value: Data field value. Its type follows DataCode: P (price, 6 implicit decimals) for D, d,
-- G, H, h, M, Q, Z, z, j, k and n; V (volume, 6 implicit decimals) for J, V, v and W; A (amount, 4
-- implicit decimals) for E and e; R (rate, 4 implicit decimals) for l, m and R; U (unsigned
-- integer) for f (0 if not end of session) and N

bme_bmefixedincome_replay_bmegate_v1_6.data_value = {}

-- Size: Data Value
bme_bmefixedincome_replay_bmegate_v1_6.data_value.size = 8

-- Parse: Data Value
bme_bmefixedincome_replay_bmegate_v1_6.data_value.parse = TvbRange.le_int64

-- Display: Data Value
bme_bmefixedincome_replay_bmegate_v1_6.data_value.display = function(value)
  return "Data Value: "..value
end

-- Dissect: Data Value
bme_bmefixedincome_replay_bmegate_v1_6.data_value.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.data_value.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.data_value.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.data_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.data_value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Date Last Coupon Was Paid

bme_bmefixedincome_replay_bmegate_v1_6.date_last_coupon_was_paid = {}

-- Size: Date Last Coupon Was Paid
bme_bmefixedincome_replay_bmegate_v1_6.date_last_coupon_was_paid.size = 4

-- Parse: Date Last Coupon Was Paid
bme_bmefixedincome_replay_bmegate_v1_6.date_last_coupon_was_paid.parse = TvbRange.le_int

-- Display: Date Last Coupon Was Paid
bme_bmefixedincome_replay_bmegate_v1_6.date_last_coupon_was_paid.display = function(value)
  return string.format("Date Last Coupon Was Paid: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: Date Last Coupon Was Paid
bme_bmefixedincome_replay_bmegate_v1_6.date_last_coupon_was_paid.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.date_last_coupon_was_paid.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.date_last_coupon_was_paid.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.date_last_coupon_was_paid.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.date_last_coupon_was_paid, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Deferral Waiver

bme_bmefixedincome_replay_bmegate_v1_6.deferral_waiver = {}

-- Size: Deferral Waiver
bme_bmefixedincome_replay_bmegate_v1_6.deferral_waiver.size = 1

-- Parse: Deferral Waiver
bme_bmefixedincome_replay_bmegate_v1_6.deferral_waiver.parse = TvbRange.string

-- Display: Deferral Waiver
bme_bmefixedincome_replay_bmegate_v1_6.deferral_waiver.display = function(value)
  if value == " " then
    return "Deferral Waiver: Immediate Publication (<whitespace>)"
  end
  if value == "A" then
    return "Deferral Waiver: Non Immediate Publication Deferral For Medium Size Liquid Market Mlf 1 (A)"
  end
  if value == "B" then
    return "Deferral Waiver: Non Immediate Publication Deferral For Medium Size Illiquid Market Mif 2 (B)"
  end
  if value == "C" then
    return "Deferral Waiver: Non Immediate Publication Deferral For Large Size Liquid Market Llf 3 (C)"
  end
  if value == "D" then
    return "Deferral Waiver: Non Immediate Publication Deferral For Large Size Illiquid Market Lif 4 (D)"
  end
  if value == "E" then
    return "Deferral Waiver: Non Immediate Publication Deferral For Very Large Size Liquid Market Vlf 5 (E)"
  end
  if value == "F" then
    return "Deferral Waiver: Non Immediate Publication Deferral For Very Large Size Illiquid Market Vif 5 (F)"
  end
  if value == "G" then
    return "Deferral Waiver: Deferral For ETCs ETNs SFPs Emission Allowances DEFF (G)"
  end

  return "Deferral Waiver: Unknown("..value..")"
end

-- Dissect: Deferral Waiver
bme_bmefixedincome_replay_bmegate_v1_6.deferral_waiver.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.deferral_waiver.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.deferral_waiver.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.deferral_waiver.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.deferral_waiver, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Designation: Trade situation

bme_bmefixedincome_replay_bmegate_v1_6.designation = {}

-- Size: Designation
bme_bmefixedincome_replay_bmegate_v1_6.designation.size = 1

-- Parse: Designation
bme_bmefixedincome_replay_bmegate_v1_6.designation.parse = TvbRange.string

-- Display: Designation
bme_bmefixedincome_replay_bmegate_v1_6.designation.labels = {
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

bme_bmefixedincome_replay_bmegate_v1_6.designation.display = function(value)
  return bme_bmefixedincome_replay_bmegate_v1_6.designation.labels[value] or "Designation: Unknown("..value..")"
end

-- Dissect: Designation
bme_bmefixedincome_replay_bmegate_v1_6.designation.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.designation.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.designation.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.designation.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.designation, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Display Qty: Visible pending volume

bme_bmefixedincome_replay_bmegate_v1_6.display_qty = {}

-- Size: Display Qty
bme_bmefixedincome_replay_bmegate_v1_6.display_qty.size = 4

-- Parse: Display Qty
bme_bmefixedincome_replay_bmegate_v1_6.display_qty.parse = TvbRange.le_uint

-- Display: Display Qty
bme_bmefixedincome_replay_bmegate_v1_6.display_qty.display = function(value)
  return "Display Qty: "..value
end

-- Dissect: Display Qty
bme_bmefixedincome_replay_bmegate_v1_6.display_qty.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.display_qty.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.display_qty.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.display_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.display_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Display Qty 2: Visible pending volume

bme_bmefixedincome_replay_bmegate_v1_6.display_qty_2 = {}

-- Size: Display Qty 2
bme_bmefixedincome_replay_bmegate_v1_6.display_qty_2.size = 4

-- Parse: Display Qty 2
bme_bmefixedincome_replay_bmegate_v1_6.display_qty_2.parse = TvbRange.le_uint

-- Display: Display Qty 2
bme_bmefixedincome_replay_bmegate_v1_6.display_qty_2.display = function(value)
  return "Display Qty 2: "..value
end

-- Dissect: Display Qty 2
bme_bmefixedincome_replay_bmegate_v1_6.display_qty_2.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.display_qty_2.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.display_qty_2.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.display_qty_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.display_qty_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- End Cash: Amount to be settled at the end of the Repo Trade

bme_bmefixedincome_replay_bmegate_v1_6.end_cash = {}

-- Size: End Cash
bme_bmefixedincome_replay_bmegate_v1_6.end_cash.size = 8

-- Parse: End Cash
bme_bmefixedincome_replay_bmegate_v1_6.end_cash.parse = TvbRange.le_int64

-- Display: End Cash
bme_bmefixedincome_replay_bmegate_v1_6.end_cash.display = function(value)
  return "End Cash: "..value
end

-- Translate: End Cash
bme_bmefixedincome_replay_bmegate_v1_6.end_cash.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: End Cash
bme_bmefixedincome_replay_bmegate_v1_6.end_cash.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.end_cash.size
  local range = buffer(offset, length)
  local raw = bme_bmefixedincome_replay_bmegate_v1_6.end_cash.parse(range)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.end_cash.translate(raw)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.end_cash.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.end_cash, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Entry Date: System order entry date (when System Order Number was assigned)

bme_bmefixedincome_replay_bmegate_v1_6.entry_date = {}

-- Size: Entry Date
bme_bmefixedincome_replay_bmegate_v1_6.entry_date.size = 4

-- Parse: Entry Date
bme_bmefixedincome_replay_bmegate_v1_6.entry_date.parse = TvbRange.le_int

-- Display: Entry Date
bme_bmefixedincome_replay_bmegate_v1_6.entry_date.display = function(value)
  return string.format("Entry Date: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: Entry Date
bme_bmefixedincome_replay_bmegate_v1_6.entry_date.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.entry_date.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.entry_date.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.entry_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.entry_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Entry Date 2: System order entry date (when System Order Number was assigned)

bme_bmefixedincome_replay_bmegate_v1_6.entry_date_2 = {}

-- Size: Entry Date 2
bme_bmefixedincome_replay_bmegate_v1_6.entry_date_2.size = 4

-- Parse: Entry Date 2
bme_bmefixedincome_replay_bmegate_v1_6.entry_date_2.parse = TvbRange.le_int

-- Display: Entry Date 2
bme_bmefixedincome_replay_bmegate_v1_6.entry_date_2.display = function(value)
  return string.format("Entry Date 2: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: Entry Date 2
bme_bmefixedincome_replay_bmegate_v1_6.entry_date_2.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.entry_date_2.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.entry_date_2.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.entry_date_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.entry_date_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Environment Code

bme_bmefixedincome_replay_bmegate_v1_6.environment_code = {}

-- Size: Environment Code
bme_bmefixedincome_replay_bmegate_v1_6.environment_code.size = 2

-- Display: Environment Code
bme_bmefixedincome_replay_bmegate_v1_6.environment_code.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Environment Code: No Value"
  end

  return "Environment Code: "..value
end

-- Dissect: Environment Code
bme_bmefixedincome_replay_bmegate_v1_6.environment_code.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.environment_code.size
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

  local display = bme_bmefixedincome_replay_bmegate_v1_6.environment_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.environment_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Exec Ref Id: System Trade Number of the amended/cancelled trade

bme_bmefixedincome_replay_bmegate_v1_6.exec_ref_id = {}

-- Size: Exec Ref Id
bme_bmefixedincome_replay_bmegate_v1_6.exec_ref_id.size = 4

-- Parse: Exec Ref Id
bme_bmefixedincome_replay_bmegate_v1_6.exec_ref_id.parse = TvbRange.le_uint

-- Display: Exec Ref Id
bme_bmefixedincome_replay_bmegate_v1_6.exec_ref_id.display = function(value)
  return "Exec Ref Id: "..value
end

-- Dissect: Exec Ref Id
bme_bmefixedincome_replay_bmegate_v1_6.exec_ref_id.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.exec_ref_id.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.exec_ref_id.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.exec_ref_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.exec_ref_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Expected Sequence Number: Requested sequence number

bme_bmefixedincome_replay_bmegate_v1_6.expected_sequence_number = {}

-- Size: Expected Sequence Number
bme_bmefixedincome_replay_bmegate_v1_6.expected_sequence_number.size = 4

-- Parse: Expected Sequence Number
bme_bmefixedincome_replay_bmegate_v1_6.expected_sequence_number.parse = TvbRange.le_uint

-- Display: Expected Sequence Number
bme_bmefixedincome_replay_bmegate_v1_6.expected_sequence_number.display = function(value)
  return "Expected Sequence Number: "..value
end

-- Dissect: Expected Sequence Number
bme_bmefixedincome_replay_bmegate_v1_6.expected_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.expected_sequence_number.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.expected_sequence_number.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.expected_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.expected_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Facial

bme_bmefixedincome_replay_bmegate_v1_6.facial = {}

-- Size: Facial
bme_bmefixedincome_replay_bmegate_v1_6.facial.size = 8

-- Parse: Facial
bme_bmefixedincome_replay_bmegate_v1_6.facial.parse = TvbRange.le_int64

-- Display: Facial
bme_bmefixedincome_replay_bmegate_v1_6.facial.display = function(value)
  return "Facial: "..value
end

-- Translate: Facial
bme_bmefixedincome_replay_bmegate_v1_6.facial.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Facial
bme_bmefixedincome_replay_bmegate_v1_6.facial.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.facial.size
  local range = buffer(offset, length)
  local raw = bme_bmefixedincome_replay_bmegate_v1_6.facial.parse(range)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.facial.translate(raw)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.facial.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.facial, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- First Trading Date

bme_bmefixedincome_replay_bmegate_v1_6.first_trading_date = {}

-- Size: First Trading Date
bme_bmefixedincome_replay_bmegate_v1_6.first_trading_date.size = 4

-- Parse: First Trading Date
bme_bmefixedincome_replay_bmegate_v1_6.first_trading_date.parse = TvbRange.le_int

-- Display: First Trading Date
bme_bmefixedincome_replay_bmegate_v1_6.first_trading_date.display = function(value)
  return string.format("First Trading Date: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: First Trading Date
bme_bmefixedincome_replay_bmegate_v1_6.first_trading_date.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.first_trading_date.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.first_trading_date.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.first_trading_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.first_trading_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Fisn

bme_bmefixedincome_replay_bmegate_v1_6.fisn = {}

-- Size: Fisn
bme_bmefixedincome_replay_bmegate_v1_6.fisn.size = 35

-- Display: Fisn
bme_bmefixedincome_replay_bmegate_v1_6.fisn.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Fisn: No Value"
  end

  return "Fisn: "..value
end

-- Dissect: Fisn
bme_bmefixedincome_replay_bmegate_v1_6.fisn.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.fisn.size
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

  local display = bme_bmefixedincome_replay_bmegate_v1_6.fisn.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.fisn, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Gross Trade Amt: Premium / Trade amount

bme_bmefixedincome_replay_bmegate_v1_6.gross_trade_amt = {}

-- Size: Gross Trade Amt
bme_bmefixedincome_replay_bmegate_v1_6.gross_trade_amt.size = 8

-- Parse: Gross Trade Amt
bme_bmefixedincome_replay_bmegate_v1_6.gross_trade_amt.parse = TvbRange.le_int64

-- Display: Gross Trade Amt
bme_bmefixedincome_replay_bmegate_v1_6.gross_trade_amt.display = function(value)
  return "Gross Trade Amt: "..value
end

-- Translate: Gross Trade Amt
bme_bmefixedincome_replay_bmegate_v1_6.gross_trade_amt.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Gross Trade Amt
bme_bmefixedincome_replay_bmegate_v1_6.gross_trade_amt.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.gross_trade_amt.size
  local range = buffer(offset, length)
  local raw = bme_bmefixedincome_replay_bmegate_v1_6.gross_trade_amt.parse(range)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.gross_trade_amt.translate(raw)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.gross_trade_amt.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.gross_trade_amt, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Heart Bt Int: Interval at which messages are sent to verify the connection (Heartbeat message)
-- expressed in seconds

bme_bmefixedincome_replay_bmegate_v1_6.heart_bt_int = {}

-- Size: Heart Bt Int
bme_bmefixedincome_replay_bmegate_v1_6.heart_bt_int.size = 1

-- Parse: Heart Bt Int
bme_bmefixedincome_replay_bmegate_v1_6.heart_bt_int.parse = TvbRange.uint

-- Display: Heart Bt Int
bme_bmefixedincome_replay_bmegate_v1_6.heart_bt_int.display = function(value)
  return "Heart Bt Int: "..value
end

-- Dissect: Heart Bt Int
bme_bmefixedincome_replay_bmegate_v1_6.heart_bt_int.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.heart_bt_int.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.heart_bt_int.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.heart_bt_int.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.heart_bt_int, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- High Limit Price

bme_bmefixedincome_replay_bmegate_v1_6.high_limit_price = {}

-- Size: High Limit Price
bme_bmefixedincome_replay_bmegate_v1_6.high_limit_price.size = 8

-- Parse: High Limit Price
bme_bmefixedincome_replay_bmegate_v1_6.high_limit_price.parse = TvbRange.le_int64

-- Display: High Limit Price
bme_bmefixedincome_replay_bmegate_v1_6.high_limit_price.display = function(value)
  return "High Limit Price: "..value
end

-- Translate: High Limit Price
bme_bmefixedincome_replay_bmegate_v1_6.high_limit_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: High Limit Price
bme_bmefixedincome_replay_bmegate_v1_6.high_limit_price.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.high_limit_price.size
  local range = buffer(offset, length)
  local raw = bme_bmefixedincome_replay_bmegate_v1_6.high_limit_price.parse(range)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.high_limit_price.translate(raw)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.high_limit_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.high_limit_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Interest Accrual Date: Start date for the coupon yield

bme_bmefixedincome_replay_bmegate_v1_6.interest_accrual_date = {}

-- Size: Interest Accrual Date
bme_bmefixedincome_replay_bmegate_v1_6.interest_accrual_date.size = 4

-- Parse: Interest Accrual Date
bme_bmefixedincome_replay_bmegate_v1_6.interest_accrual_date.parse = TvbRange.le_int

-- Display: Interest Accrual Date
bme_bmefixedincome_replay_bmegate_v1_6.interest_accrual_date.display = function(value)
  return string.format("Interest Accrual Date: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: Interest Accrual Date
bme_bmefixedincome_replay_bmegate_v1_6.interest_accrual_date.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.interest_accrual_date.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.interest_accrual_date.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.interest_accrual_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.interest_accrual_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ioi Price: Requested indicative price

bme_bmefixedincome_replay_bmegate_v1_6.ioi_price = {}

-- Size: Ioi Price
bme_bmefixedincome_replay_bmegate_v1_6.ioi_price.size = 8

-- Parse: Ioi Price
bme_bmefixedincome_replay_bmegate_v1_6.ioi_price.parse = TvbRange.le_int64

-- Display: Ioi Price
bme_bmefixedincome_replay_bmegate_v1_6.ioi_price.display = function(value)
  return "Ioi Price: "..value
end

-- Translate: Ioi Price
bme_bmefixedincome_replay_bmegate_v1_6.ioi_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Ioi Price
bme_bmefixedincome_replay_bmegate_v1_6.ioi_price.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.ioi_price.size
  local range = buffer(offset, length)
  local raw = bme_bmefixedincome_replay_bmegate_v1_6.ioi_price.parse(range)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.ioi_price.translate(raw)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.ioi_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.ioi_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ioi Qty: Requested indicative volume

bme_bmefixedincome_replay_bmegate_v1_6.ioi_qty = {}

-- Size: Ioi Qty
bme_bmefixedincome_replay_bmegate_v1_6.ioi_qty.size = 4

-- Parse: Ioi Qty
bme_bmefixedincome_replay_bmegate_v1_6.ioi_qty.parse = TvbRange.le_uint

-- Display: Ioi Qty
bme_bmefixedincome_replay_bmegate_v1_6.ioi_qty.display = function(value)
  return "Ioi Qty: "..value
end

-- Dissect: Ioi Qty
bme_bmefixedincome_replay_bmegate_v1_6.ioi_qty.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.ioi_qty.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.ioi_qty.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.ioi_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.ioi_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ioi Trans Type: Message type

bme_bmefixedincome_replay_bmegate_v1_6.ioi_trans_type = {}

-- Size: Ioi Trans Type
bme_bmefixedincome_replay_bmegate_v1_6.ioi_trans_type.size = 1

-- Parse: Ioi Trans Type
bme_bmefixedincome_replay_bmegate_v1_6.ioi_trans_type.parse = TvbRange.string

-- Display: Ioi Trans Type
bme_bmefixedincome_replay_bmegate_v1_6.ioi_trans_type.labels = {
  ["N"] = "Ioi Trans Type: New (N)",
  ["C"] = "Ioi Trans Type: Cancel (C)",
  ["R"] = "Ioi Trans Type: Replace (R)",
}

bme_bmefixedincome_replay_bmegate_v1_6.ioi_trans_type.display = function(value)
  return bme_bmefixedincome_replay_bmegate_v1_6.ioi_trans_type.labels[value] or "Ioi Trans Type: Unknown("..value..")"
end

-- Dissect: Ioi Trans Type
bme_bmefixedincome_replay_bmegate_v1_6.ioi_trans_type.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.ioi_trans_type.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.ioi_trans_type.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.ioi_trans_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.ioi_trans_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ioiid: RFQ identifier

bme_bmefixedincome_replay_bmegate_v1_6.ioiid = {}

-- Size: Ioiid
bme_bmefixedincome_replay_bmegate_v1_6.ioiid.size = 4

-- Parse: Ioiid
bme_bmefixedincome_replay_bmegate_v1_6.ioiid.parse = TvbRange.le_uint

-- Display: Ioiid
bme_bmefixedincome_replay_bmegate_v1_6.ioiid.display = function(value)
  return "Ioiid: "..value
end

-- Dissect: Ioiid
bme_bmefixedincome_replay_bmegate_v1_6.ioiid.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.ioiid.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.ioiid.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.ioiid.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.ioiid, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Issue Date: Date security issued

bme_bmefixedincome_replay_bmegate_v1_6.issue_date = {}

-- Size: Issue Date
bme_bmefixedincome_replay_bmegate_v1_6.issue_date.size = 4

-- Parse: Issue Date
bme_bmefixedincome_replay_bmegate_v1_6.issue_date.parse = TvbRange.le_int

-- Display: Issue Date
bme_bmefixedincome_replay_bmegate_v1_6.issue_date.display = function(value)
  return string.format("Issue Date: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: Issue Date
bme_bmefixedincome_replay_bmegate_v1_6.issue_date.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.issue_date.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.issue_date.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.issue_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.issue_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Issuer

bme_bmefixedincome_replay_bmegate_v1_6.issuer = {}

-- Size: Issuer
bme_bmefixedincome_replay_bmegate_v1_6.issuer.size = 12

-- Display: Issuer
bme_bmefixedincome_replay_bmegate_v1_6.issuer.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Issuer: Not Specified"
  end

  return "Issuer: "..value
end

-- Dissect: Issuer
bme_bmefixedincome_replay_bmegate_v1_6.issuer.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.issuer.size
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

  local display = bme_bmefixedincome_replay_bmegate_v1_6.issuer.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.issuer, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Issuer Lei

bme_bmefixedincome_replay_bmegate_v1_6.issuer_lei = {}

-- Size: Issuer Lei
bme_bmefixedincome_replay_bmegate_v1_6.issuer_lei.size = 20

-- Display: Issuer Lei
bme_bmefixedincome_replay_bmegate_v1_6.issuer_lei.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Issuer Lei: No Value"
  end

  return "Issuer Lei: "..value
end

-- Dissect: Issuer Lei
bme_bmefixedincome_replay_bmegate_v1_6.issuer_lei.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.issuer_lei.size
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

  local display = bme_bmefixedincome_replay_bmegate_v1_6.issuer_lei.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.issuer_lei, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Change Flag: Indicates if this trade changes the instrument Last price

bme_bmefixedincome_replay_bmegate_v1_6.last_change_flag = {}

-- Size: Last Change Flag
bme_bmefixedincome_replay_bmegate_v1_6.last_change_flag.size = 1

-- Parse: Last Change Flag
bme_bmefixedincome_replay_bmegate_v1_6.last_change_flag.parse = TvbRange.uint

-- Display: Last Change Flag
bme_bmefixedincome_replay_bmegate_v1_6.last_change_flag.display = function(value)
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
bme_bmefixedincome_replay_bmegate_v1_6.last_change_flag.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.last_change_flag.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.last_change_flag.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.last_change_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.last_change_flag, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Px: Trade price

bme_bmefixedincome_replay_bmegate_v1_6.last_px = {}

-- Size: Last Px
bme_bmefixedincome_replay_bmegate_v1_6.last_px.size = 8

-- Parse: Last Px
bme_bmefixedincome_replay_bmegate_v1_6.last_px.parse = TvbRange.le_int64

-- Display: Last Px
bme_bmefixedincome_replay_bmegate_v1_6.last_px.display = function(value)
  return "Last Px: "..value
end

-- Translate: Last Px
bme_bmefixedincome_replay_bmegate_v1_6.last_px.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Last Px
bme_bmefixedincome_replay_bmegate_v1_6.last_px.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.last_px.size
  local range = buffer(offset, length)
  local raw = bme_bmefixedincome_replay_bmegate_v1_6.last_px.parse(range)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.last_px.translate(raw)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.last_px.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.last_px, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Qty: Current trade volume

bme_bmefixedincome_replay_bmegate_v1_6.last_qty = {}

-- Size: Last Qty
bme_bmefixedincome_replay_bmegate_v1_6.last_qty.size = 4

-- Parse: Last Qty
bme_bmefixedincome_replay_bmegate_v1_6.last_qty.parse = TvbRange.le_uint

-- Display: Last Qty
bme_bmefixedincome_replay_bmegate_v1_6.last_qty.display = function(value)
  return "Last Qty: "..value
end

-- Dissect: Last Qty
bme_bmefixedincome_replay_bmegate_v1_6.last_qty.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.last_qty.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.last_qty.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.last_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.last_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Li Spost: LIS posttransparency threshold

bme_bmefixedincome_replay_bmegate_v1_6.li_spost = {}

-- Size: Li Spost
bme_bmefixedincome_replay_bmegate_v1_6.li_spost.size = 8

-- Parse: Li Spost
bme_bmefixedincome_replay_bmegate_v1_6.li_spost.parse = TvbRange.le_int64

-- Display: Li Spost
bme_bmefixedincome_replay_bmegate_v1_6.li_spost.display = function(value)
  return "Li Spost: "..value
end

-- Translate: Li Spost
bme_bmefixedincome_replay_bmegate_v1_6.li_spost.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Li Spost
bme_bmefixedincome_replay_bmegate_v1_6.li_spost.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.li_spost.size
  local range = buffer(offset, length)
  local raw = bme_bmefixedincome_replay_bmegate_v1_6.li_spost.parse(range)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.li_spost.translate(raw)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.li_spost.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.li_spost, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Li Spre: LIS pretransparency threshold

bme_bmefixedincome_replay_bmegate_v1_6.li_spre = {}

-- Size: Li Spre
bme_bmefixedincome_replay_bmegate_v1_6.li_spre.size = 8

-- Parse: Li Spre
bme_bmefixedincome_replay_bmegate_v1_6.li_spre.parse = TvbRange.le_int64

-- Display: Li Spre
bme_bmefixedincome_replay_bmegate_v1_6.li_spre.display = function(value)
  return "Li Spre: "..value
end

-- Translate: Li Spre
bme_bmefixedincome_replay_bmegate_v1_6.li_spre.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Li Spre
bme_bmefixedincome_replay_bmegate_v1_6.li_spre.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.li_spre.size
  local range = buffer(offset, length)
  local raw = bme_bmefixedincome_replay_bmegate_v1_6.li_spre.parse(range)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.li_spre.translate(raw)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.li_spre.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.li_spre, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Liquid Instrument

bme_bmefixedincome_replay_bmegate_v1_6.liquid_instrument = {}

-- Size: Liquid Instrument
bme_bmefixedincome_replay_bmegate_v1_6.liquid_instrument.size = 1

-- Parse: Liquid Instrument
bme_bmefixedincome_replay_bmegate_v1_6.liquid_instrument.parse = TvbRange.uint

-- Display: Liquid Instrument
bme_bmefixedincome_replay_bmegate_v1_6.liquid_instrument.display = function(value)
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
bme_bmefixedincome_replay_bmegate_v1_6.liquid_instrument.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.liquid_instrument.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.liquid_instrument.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.liquid_instrument.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.liquid_instrument, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Logout Reason

bme_bmefixedincome_replay_bmegate_v1_6.logout_reason = {}

-- Size: Logout Reason
bme_bmefixedincome_replay_bmegate_v1_6.logout_reason.size = 1

-- Parse: Logout Reason
bme_bmefixedincome_replay_bmegate_v1_6.logout_reason.parse = TvbRange.uint

-- Display: Logout Reason
bme_bmefixedincome_replay_bmegate_v1_6.logout_reason.labels = {
  [0] = "Logout Reason: Termination After A Solicited Logout Request (0)",
  [1] = "Logout Reason: End Of Session Termination In Recovery Server End Of Recovery Snapshot (1)",
  [2] = "Logout Reason: Timeout Connection Lost (2)",
  [3] = "Logout Reason: Lack Of Heartbeat (3)",
  [16] = "Logout Reason: Invalid Username Or Password (16)",
  [17] = "Logout Reason: Invalid Expected Sequence Number (17)",
  [18] = "Logout Reason: Invalid Protocol Version (18)",
  [19] = "Logout Reason: New Connection From User (19)",
}

bme_bmefixedincome_replay_bmegate_v1_6.logout_reason.display = function(value)
  return bme_bmefixedincome_replay_bmegate_v1_6.logout_reason.labels[value] or "Logout Reason: Unknown("..value..")"
end

-- Dissect: Logout Reason
bme_bmefixedincome_replay_bmegate_v1_6.logout_reason.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.logout_reason.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.logout_reason.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.logout_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.logout_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Low Limit Price

bme_bmefixedincome_replay_bmegate_v1_6.low_limit_price = {}

-- Size: Low Limit Price
bme_bmefixedincome_replay_bmegate_v1_6.low_limit_price.size = 8

-- Parse: Low Limit Price
bme_bmefixedincome_replay_bmegate_v1_6.low_limit_price.parse = TvbRange.le_int64

-- Display: Low Limit Price
bme_bmefixedincome_replay_bmegate_v1_6.low_limit_price.display = function(value)
  return "Low Limit Price: "..value
end

-- Translate: Low Limit Price
bme_bmefixedincome_replay_bmegate_v1_6.low_limit_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Low Limit Price
bme_bmefixedincome_replay_bmegate_v1_6.low_limit_price.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.low_limit_price.size
  local range = buffer(offset, length)
  local raw = bme_bmefixedincome_replay_bmegate_v1_6.low_limit_price.parse(range)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.low_limit_price.translate(raw)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.low_limit_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.low_limit_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Id: Operating MIC Code

bme_bmefixedincome_replay_bmegate_v1_6.market_id = {}

-- Size: Market Id
bme_bmefixedincome_replay_bmegate_v1_6.market_id.size = 4

-- Display: Market Id
bme_bmefixedincome_replay_bmegate_v1_6.market_id.labels = {
  ["BMEX"] = "Market Id: BMEX (BMEX)",
  ["XNAF"] = "Market Id: XNAF (XNAF)",
}

bme_bmefixedincome_replay_bmegate_v1_6.market_id.display = function(value)
  return bme_bmefixedincome_replay_bmegate_v1_6.market_id.labels[value] or "Market Id: Unknown("..value..")"
end

-- Dissect: Market Id
bme_bmefixedincome_replay_bmegate_v1_6.market_id.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.market_id.size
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

  local display = bme_bmefixedincome_replay_bmegate_v1_6.market_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.market_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Mechanism

bme_bmefixedincome_replay_bmegate_v1_6.market_mechanism = {}

-- Size: Market Mechanism
bme_bmefixedincome_replay_bmegate_v1_6.market_mechanism.size = 1

-- Parse: Market Mechanism
bme_bmefixedincome_replay_bmegate_v1_6.market_mechanism.parse = TvbRange.string

-- Display: Market Mechanism
bme_bmefixedincome_replay_bmegate_v1_6.market_mechanism.labels = {
  ["0"] = "Market Mechanism: Central Limit Order Book (0)",
  ["1"] = "Market Mechanism: Off Book Messaging Trading (1)",
  ["6"] = "Market Mechanism: Request For Quotes (6)",
}

bme_bmefixedincome_replay_bmegate_v1_6.market_mechanism.display = function(value)
  return bme_bmefixedincome_replay_bmegate_v1_6.market_mechanism.labels[value] or "Market Mechanism: Unknown("..value..")"
end

-- Dissect: Market Mechanism
bme_bmefixedincome_replay_bmegate_v1_6.market_mechanism.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.market_mechanism.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.market_mechanism.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.market_mechanism.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.market_mechanism, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Segment Id: Segment MIC Code

bme_bmefixedincome_replay_bmegate_v1_6.market_segment_id = {}

-- Size: Market Segment Id
bme_bmefixedincome_replay_bmegate_v1_6.market_segment_id.size = 4

-- Display: Market Segment Id
bme_bmefixedincome_replay_bmegate_v1_6.market_segment_id.labels = {
  ["MARF"] = "Market Segment Id: Mercado Alternativo De Renta Fija (MARF)",
  ["MERF"] = "Market Segment Id: Mercado Electrónico De Renta Fija (MERF)",
  ["SBAR"] = "Market Segment Id: Bolsa De Barcelona Renta Fija (SBAR)",
  ["SBIL"] = "Market Segment Id: Bolsa De Bilbao Renta Fija (SBIL)",
  ["SEND"] = "Market Segment Id: Send Sistema Electrónico De Negociación De Deuda (SEND)",
  ["XDRF"] = "Market Segment Id: Aiaf Mercado De Renta Fija (XDRF)",
  ["XNAF"] = "Market Segment Id: Senaf Sistema Electrónico De Negociación De Activos Financieros (XNAF)",
}

bme_bmefixedincome_replay_bmegate_v1_6.market_segment_id.display = function(value)
  return bme_bmefixedincome_replay_bmegate_v1_6.market_segment_id.labels[value] or "Market Segment Id: Unknown("..value..")"
end

-- Dissect: Market Segment Id
bme_bmefixedincome_replay_bmegate_v1_6.market_segment_id.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.market_segment_id.size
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

  local display = bme_bmefixedincome_replay_bmegate_v1_6.market_segment_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.market_segment_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Maturity: Maturity Price

bme_bmefixedincome_replay_bmegate_v1_6.maturity = {}

-- Size: Maturity
bme_bmefixedincome_replay_bmegate_v1_6.maturity.size = 8

-- Parse: Maturity
bme_bmefixedincome_replay_bmegate_v1_6.maturity.parse = TvbRange.le_int64

-- Display: Maturity
bme_bmefixedincome_replay_bmegate_v1_6.maturity.display = function(value)
  return "Maturity: "..value
end

-- Translate: Maturity
bme_bmefixedincome_replay_bmegate_v1_6.maturity.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Maturity
bme_bmefixedincome_replay_bmegate_v1_6.maturity.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.maturity.size
  local range = buffer(offset, length)
  local raw = bme_bmefixedincome_replay_bmegate_v1_6.maturity.parse(range)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.maturity.translate(raw)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.maturity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.maturity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Maturity Date: Expiration date

bme_bmefixedincome_replay_bmegate_v1_6.maturity_date = {}

-- Size: Maturity Date
bme_bmefixedincome_replay_bmegate_v1_6.maturity_date.size = 4

-- Parse: Maturity Date
bme_bmefixedincome_replay_bmegate_v1_6.maturity_date.parse = TvbRange.le_int

-- Display: Maturity Date
bme_bmefixedincome_replay_bmegate_v1_6.maturity_date.display = function(value)
  return string.format("Maturity Date: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: Maturity Date
bme_bmefixedincome_replay_bmegate_v1_6.maturity_date.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.maturity_date.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.maturity_date.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.maturity_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.maturity_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Size: Length of message, including this field

bme_bmefixedincome_replay_bmegate_v1_6.message_size = {}

-- Size: Message Size
bme_bmefixedincome_replay_bmegate_v1_6.message_size.size = 2

-- Parse: Message Size
bme_bmefixedincome_replay_bmegate_v1_6.message_size.parse = TvbRange.le_uint

-- Display: Message Size
bme_bmefixedincome_replay_bmegate_v1_6.message_size.display = function(value)
  return "Message Size: "..value
end

-- Dissect: Message Size
bme_bmefixedincome_replay_bmegate_v1_6.message_size.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.message_size.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.message_size.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.message_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.message_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Message type. Section 3.3 assigns the message code of the equivalent Fix protocol
-- message where there is one, so Logon is 0x41, and gives the rest a hexadecimal value below 0x20
-- or at or above 0x80

bme_bmefixedincome_replay_bmegate_v1_6.message_type = {}

-- Size: Message Type
bme_bmefixedincome_replay_bmegate_v1_6.message_type.size = 1

-- Parse: Message Type
bme_bmefixedincome_replay_bmegate_v1_6.message_type.parse = TvbRange.uint

-- Display: Message Type
bme_bmefixedincome_replay_bmegate_v1_6.message_type.display = function(value)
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
  if value == 0x09 then
    return "Message Type: Replay Request Message (0x09)"
  end
  if value == 0x0C then
    return "Message Type: Replay Request Ack Nack Message (0x0C)"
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
  if value == 0x36 then
    return "Message Type: Indication Of Interest Message (0x36)"
  end
  if value == 0x85 then
    return "Message Type: Rfq Market Pre Transparency Information Message (0x85)"
  end
  if value == 0x82 then
    return "Message Type: Top Of Book Message (0x82)"
  end

  return "Message Type: Unknown("..string.format("0x%02X", value)..")"
end

-- Dissect: Message Type
bme_bmefixedincome_replay_bmegate_v1_6.message_type.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.message_type.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.message_type.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mid Buy Price: Mid price of buying RFQs

bme_bmefixedincome_replay_bmegate_v1_6.mid_buy_price = {}

-- Size: Mid Buy Price
bme_bmefixedincome_replay_bmegate_v1_6.mid_buy_price.size = 8

-- Parse: Mid Buy Price
bme_bmefixedincome_replay_bmegate_v1_6.mid_buy_price.parse = TvbRange.le_int64

-- Display: Mid Buy Price
bme_bmefixedincome_replay_bmegate_v1_6.mid_buy_price.display = function(value)
  return "Mid Buy Price: "..value
end

-- Translate: Mid Buy Price
bme_bmefixedincome_replay_bmegate_v1_6.mid_buy_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Mid Buy Price
bme_bmefixedincome_replay_bmegate_v1_6.mid_buy_price.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.mid_buy_price.size
  local range = buffer(offset, length)
  local raw = bme_bmefixedincome_replay_bmegate_v1_6.mid_buy_price.parse(range)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.mid_buy_price.translate(raw)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.mid_buy_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.mid_buy_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mid Buy Volume: Mid volume of buying RFQs

bme_bmefixedincome_replay_bmegate_v1_6.mid_buy_volume = {}

-- Size: Mid Buy Volume
bme_bmefixedincome_replay_bmegate_v1_6.mid_buy_volume.size = 4

-- Parse: Mid Buy Volume
bme_bmefixedincome_replay_bmegate_v1_6.mid_buy_volume.parse = TvbRange.le_uint

-- Display: Mid Buy Volume
bme_bmefixedincome_replay_bmegate_v1_6.mid_buy_volume.display = function(value)
  return "Mid Buy Volume: "..value
end

-- Dissect: Mid Buy Volume
bme_bmefixedincome_replay_bmegate_v1_6.mid_buy_volume.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.mid_buy_volume.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.mid_buy_volume.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.mid_buy_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.mid_buy_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mid Sell Price: Mid price of selling RFQs

bme_bmefixedincome_replay_bmegate_v1_6.mid_sell_price = {}

-- Size: Mid Sell Price
bme_bmefixedincome_replay_bmegate_v1_6.mid_sell_price.size = 8

-- Parse: Mid Sell Price
bme_bmefixedincome_replay_bmegate_v1_6.mid_sell_price.parse = TvbRange.le_int64

-- Display: Mid Sell Price
bme_bmefixedincome_replay_bmegate_v1_6.mid_sell_price.display = function(value)
  return "Mid Sell Price: "..value
end

-- Translate: Mid Sell Price
bme_bmefixedincome_replay_bmegate_v1_6.mid_sell_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Mid Sell Price
bme_bmefixedincome_replay_bmegate_v1_6.mid_sell_price.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.mid_sell_price.size
  local range = buffer(offset, length)
  local raw = bme_bmefixedincome_replay_bmegate_v1_6.mid_sell_price.parse(range)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.mid_sell_price.translate(raw)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.mid_sell_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.mid_sell_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mid Sell Volume: Mid volume of selling RFQs

bme_bmefixedincome_replay_bmegate_v1_6.mid_sell_volume = {}

-- Size: Mid Sell Volume
bme_bmefixedincome_replay_bmegate_v1_6.mid_sell_volume.size = 4

-- Parse: Mid Sell Volume
bme_bmefixedincome_replay_bmegate_v1_6.mid_sell_volume.parse = TvbRange.le_uint

-- Display: Mid Sell Volume
bme_bmefixedincome_replay_bmegate_v1_6.mid_sell_volume.display = function(value)
  return "Mid Sell Volume: "..value
end

-- Dissect: Mid Sell Volume
bme_bmefixedincome_replay_bmegate_v1_6.mid_sell_volume.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.mid_sell_volume.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.mid_sell_volume.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.mid_sell_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.mid_sell_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Min Price Increment: Minimum Price Increment

bme_bmefixedincome_replay_bmegate_v1_6.min_price_increment = {}

-- Size: Min Price Increment
bme_bmefixedincome_replay_bmegate_v1_6.min_price_increment.size = 8

-- Parse: Min Price Increment
bme_bmefixedincome_replay_bmegate_v1_6.min_price_increment.parse = TvbRange.le_int64

-- Display: Min Price Increment
bme_bmefixedincome_replay_bmegate_v1_6.min_price_increment.display = function(value)
  return "Min Price Increment: "..value
end

-- Translate: Min Price Increment
bme_bmefixedincome_replay_bmegate_v1_6.min_price_increment.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Min Price Increment
bme_bmefixedincome_replay_bmegate_v1_6.min_price_increment.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.min_price_increment.size
  local range = buffer(offset, length)
  local raw = bme_bmefixedincome_replay_bmegate_v1_6.min_price_increment.parse(range)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.min_price_increment.translate(raw)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.min_price_increment.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.min_price_increment, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Min Trade Vol: Minimum Tradeable Volume

bme_bmefixedincome_replay_bmegate_v1_6.min_trade_vol = {}

-- Size: Min Trade Vol
bme_bmefixedincome_replay_bmegate_v1_6.min_trade_vol.size = 4

-- Parse: Min Trade Vol
bme_bmefixedincome_replay_bmegate_v1_6.min_trade_vol.parse = TvbRange.le_uint

-- Display: Min Trade Vol
bme_bmefixedincome_replay_bmegate_v1_6.min_trade_vol.display = function(value)
  return "Min Trade Vol: "..value
end

-- Dissect: Min Trade Vol
bme_bmefixedincome_replay_bmegate_v1_6.min_trade_vol.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.min_trade_vol.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.min_trade_vol.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.min_trade_vol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.min_trade_vol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Modality Mask B 4: Modality mask ∑ 2^(ModalityCode - 100) ModalityCode valid values are the
-- TradingSessionID values listed in Table 25 - TradingSessionID in “BMEGate Codification Tables”

bme_bmefixedincome_replay_bmegate_v1_6.modality_mask_b_4 = {}

-- Size: Modality Mask B 4
bme_bmefixedincome_replay_bmegate_v1_6.modality_mask_b_4.size = 4

-- Parse: Modality Mask B 4
bme_bmefixedincome_replay_bmegate_v1_6.modality_mask_b_4.parse = TvbRange.le_uint

-- Display: Modality Mask B 4
bme_bmefixedincome_replay_bmegate_v1_6.modality_mask_b_4.display = function(value)
  return "Modality Mask B 4: "..value
end

-- Dissect: Modality Mask B 4
bme_bmefixedincome_replay_bmegate_v1_6.modality_mask_b_4.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.modality_mask_b_4.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.modality_mask_b_4.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.modality_mask_b_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.modality_mask_b_4, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Msg Rejected Reference: Provides the seven first bytes of the message being rejected

bme_bmefixedincome_replay_bmegate_v1_6.msg_rejected_reference = {}

-- Size: Msg Rejected Reference
bme_bmefixedincome_replay_bmegate_v1_6.msg_rejected_reference.size = 7

-- Parse: Msg Rejected Reference
bme_bmefixedincome_replay_bmegate_v1_6.msg_rejected_reference.parse = TvbRange.bytes

-- Display: Msg Rejected Reference
bme_bmefixedincome_replay_bmegate_v1_6.msg_rejected_reference.display = function(value)
  return "Msg Rejected Reference: "..value
end

-- Dissect: Msg Rejected Reference
bme_bmefixedincome_replay_bmegate_v1_6.msg_rejected_reference.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.msg_rejected_reference.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.msg_rejected_reference.parse(range):tohex(false, " ")
  local display = bme_bmefixedincome_replay_bmegate_v1_6.msg_rejected_reference.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.msg_rejected_reference, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Network Status Value: Connection status

bme_bmefixedincome_replay_bmegate_v1_6.network_status_value = {}

-- Size: Network Status Value
bme_bmefixedincome_replay_bmegate_v1_6.network_status_value.size = 1

-- Parse: Network Status Value
bme_bmefixedincome_replay_bmegate_v1_6.network_status_value.parse = TvbRange.uint

-- Display: Network Status Value
bme_bmefixedincome_replay_bmegate_v1_6.network_status_value.labels = {
  [1] = "Network Status Value: Connected (1)",
  [2] = "Network Status Value: Not Connected Down Expected Up (2)",
  [3] = "Network Status Value: Not Connected Down Expected Down (3)",
  [4] = "Network Status Value: In Process (4)",
}

bme_bmefixedincome_replay_bmegate_v1_6.network_status_value.display = function(value)
  return bme_bmefixedincome_replay_bmegate_v1_6.network_status_value.labels[value] or "Network Status Value: Unknown("..value..")"
end

-- Dissect: Network Status Value
bme_bmefixedincome_replay_bmegate_v1_6.network_status_value.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.network_status_value.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.network_status_value.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.network_status_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.network_status_value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- News Text

bme_bmefixedincome_replay_bmegate_v1_6.news_text = {}

-- Size: News Text
bme_bmefixedincome_replay_bmegate_v1_6.news_text.size = 78

-- Display: News Text
bme_bmefixedincome_replay_bmegate_v1_6.news_text.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "News Text: No Value"
  end

  return "News Text: "..value
end

-- Dissect: News Text
bme_bmefixedincome_replay_bmegate_v1_6.news_text.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.news_text.size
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

  local display = bme_bmefixedincome_replay_bmegate_v1_6.news_text.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.news_text, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Next Redemption Date

bme_bmefixedincome_replay_bmegate_v1_6.next_redemption_date = {}

-- Size: Next Redemption Date
bme_bmefixedincome_replay_bmegate_v1_6.next_redemption_date.size = 4

-- Parse: Next Redemption Date
bme_bmefixedincome_replay_bmegate_v1_6.next_redemption_date.parse = TvbRange.le_int

-- Display: Next Redemption Date
bme_bmefixedincome_replay_bmegate_v1_6.next_redemption_date.display = function(value)
  return string.format("Next Redemption Date: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: Next Redemption Date
bme_bmefixedincome_replay_bmegate_v1_6.next_redemption_date.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.next_redemption_date.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.next_redemption_date.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.next_redemption_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.next_redemption_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Non Availability Reason: Reason security halted

bme_bmefixedincome_replay_bmegate_v1_6.non_availability_reason = {}

-- Size: Non Availability Reason
bme_bmefixedincome_replay_bmegate_v1_6.non_availability_reason.size = 1

-- Parse: Non Availability Reason
bme_bmefixedincome_replay_bmegate_v1_6.non_availability_reason.parse = TvbRange.uint

-- Display: Non Availability Reason
bme_bmefixedincome_replay_bmegate_v1_6.non_availability_reason.labels = {
  [0] = "Non Availability Reason: Not Halted (0)",
  [100] = "Non Availability Reason: Halted By Regulator (100)",
  [101] = "Non Availability Reason: Halted By Market Surveillance (101)",
  [102] = "Non Availability Reason: Knock Out (102)",
  [103] = "Non Availability Reason: Knock In Pending (103)",
}

bme_bmefixedincome_replay_bmegate_v1_6.non_availability_reason.display = function(value)
  return bme_bmefixedincome_replay_bmegate_v1_6.non_availability_reason.labels[value] or "Non Availability Reason: Unknown("..value..")"
end

-- Dissect: Non Availability Reason
bme_bmefixedincome_replay_bmegate_v1_6.non_availability_reason.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.non_availability_reason.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.non_availability_reason.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.non_availability_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.non_availability_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Decimals

bme_bmefixedincome_replay_bmegate_v1_6.number_of_decimals = {}

-- Size: Number Of Decimals
bme_bmefixedincome_replay_bmegate_v1_6.number_of_decimals.size = 1

-- Parse: Number Of Decimals
bme_bmefixedincome_replay_bmegate_v1_6.number_of_decimals.parse = TvbRange.uint

-- Display: Number Of Decimals
bme_bmefixedincome_replay_bmegate_v1_6.number_of_decimals.display = function(value)
  return "Number Of Decimals: "..value
end

-- Dissect: Number Of Decimals
bme_bmefixedincome_replay_bmegate_v1_6.number_of_decimals.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.number_of_decimals.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.number_of_decimals.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.number_of_decimals.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.number_of_decimals, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Number Of Decimals: Number of Decimals in Order Entry

bme_bmefixedincome_replay_bmegate_v1_6.order_number_of_decimals = {}

-- Size: Order Number Of Decimals
bme_bmefixedincome_replay_bmegate_v1_6.order_number_of_decimals.size = 1

-- Parse: Order Number Of Decimals
bme_bmefixedincome_replay_bmegate_v1_6.order_number_of_decimals.parse = TvbRange.uint

-- Display: Order Number Of Decimals
bme_bmefixedincome_replay_bmegate_v1_6.order_number_of_decimals.display = function(value)
  return "Order Number Of Decimals: "..value
end

-- Dissect: Order Number Of Decimals
bme_bmefixedincome_replay_bmegate_v1_6.order_number_of_decimals.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.order_number_of_decimals.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.order_number_of_decimals.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.order_number_of_decimals.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.order_number_of_decimals, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Static Range: Percentage of static range

bme_bmefixedincome_replay_bmegate_v1_6.order_static_range = {}

-- Size: Order Static Range
bme_bmefixedincome_replay_bmegate_v1_6.order_static_range.size = 8

-- Parse: Order Static Range
bme_bmefixedincome_replay_bmegate_v1_6.order_static_range.parse = TvbRange.le_int64

-- Display: Order Static Range
bme_bmefixedincome_replay_bmegate_v1_6.order_static_range.display = function(value)
  return "Order Static Range: "..value
end

-- Translate: Order Static Range
bme_bmefixedincome_replay_bmegate_v1_6.order_static_range.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Order Static Range
bme_bmefixedincome_replay_bmegate_v1_6.order_static_range.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.order_static_range.size
  local range = buffer(offset, length)
  local raw = bme_bmefixedincome_replay_bmegate_v1_6.order_static_range.parse(range)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.order_static_range.translate(raw)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.order_static_range.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.order_static_range, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Password: User password

bme_bmefixedincome_replay_bmegate_v1_6.password = {}

-- Size: Password
bme_bmefixedincome_replay_bmegate_v1_6.password.size = 10

-- Display: Password
bme_bmefixedincome_replay_bmegate_v1_6.password.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Password: No Value"
  end

  return "Password: "..value
end

-- Dissect: Password
bme_bmefixedincome_replay_bmegate_v1_6.password.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.password.size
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

  local display = bme_bmefixedincome_replay_bmegate_v1_6.password.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.password, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Post Deferral Publication Type: Post-deferral publication type

bme_bmefixedincome_replay_bmegate_v1_6.post_deferral_publication_type = {}

-- Size: Post Deferral Publication Type
bme_bmefixedincome_replay_bmegate_v1_6.post_deferral_publication_type.size = 1

-- Parse: Post Deferral Publication Type
bme_bmefixedincome_replay_bmegate_v1_6.post_deferral_publication_type.parse = TvbRange.string

-- Display: Post Deferral Publication Type
bme_bmefixedincome_replay_bmegate_v1_6.post_deferral_publication_type.display = function(value)
  if value == " " then
    return "Post Deferral Publication Type: Not Applicable No Relevant Deferral Or Enrichment Type (<whitespace>)"
  end

  return "Post Deferral Publication Type: Unknown("..value..")"
end

-- Dissect: Post Deferral Publication Type
bme_bmefixedincome_replay_bmegate_v1_6.post_deferral_publication_type.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.post_deferral_publication_type.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.post_deferral_publication_type.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.post_deferral_publication_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.post_deferral_publication_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Pre Trade Transparency Waiver: Pre-trade transparency waiver

bme_bmefixedincome_replay_bmegate_v1_6.pre_trade_transparency_waiver = {}

-- Size: Pre Trade Transparency Waiver
bme_bmefixedincome_replay_bmegate_v1_6.pre_trade_transparency_waiver.size = 1

-- Parse: Pre Trade Transparency Waiver
bme_bmefixedincome_replay_bmegate_v1_6.pre_trade_transparency_waiver.parse = TvbRange.string

-- Display: Pre Trade Transparency Waiver
bme_bmefixedincome_replay_bmegate_v1_6.pre_trade_transparency_waiver.display = function(value)
  if value == " " then
    return "Pre Trade Transparency Waiver: Negotiated Trade Nego (<whitespace>)"
  end

  return "Pre Trade Transparency Waiver: Unknown("..value..")"
end

-- Dissect: Pre Trade Transparency Waiver
bme_bmefixedincome_replay_bmegate_v1_6.pre_trade_transparency_waiver.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.pre_trade_transparency_waiver.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.pre_trade_transparency_waiver.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.pre_trade_transparency_waiver.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.pre_trade_transparency_waiver, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price: Limit price

bme_bmefixedincome_replay_bmegate_v1_6.price = {}

-- Size: Price
bme_bmefixedincome_replay_bmegate_v1_6.price.size = 8

-- Parse: Price
bme_bmefixedincome_replay_bmegate_v1_6.price.parse = TvbRange.le_int64

-- Display: Price
bme_bmefixedincome_replay_bmegate_v1_6.price.display = function(value)
  return "Price: "..value
end

-- Translate: Price
bme_bmefixedincome_replay_bmegate_v1_6.price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Price
bme_bmefixedincome_replay_bmegate_v1_6.price.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.price.size
  local range = buffer(offset, length)
  local raw = bme_bmefixedincome_replay_bmegate_v1_6.price.parse(range)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.price.translate(raw)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price 2: Limit price

bme_bmefixedincome_replay_bmegate_v1_6.price_2 = {}

-- Size: Price 2
bme_bmefixedincome_replay_bmegate_v1_6.price_2.size = 8

-- Parse: Price 2
bme_bmefixedincome_replay_bmegate_v1_6.price_2.parse = TvbRange.le_int64

-- Display: Price 2
bme_bmefixedincome_replay_bmegate_v1_6.price_2.display = function(value)
  return "Price 2: "..value
end

-- Translate: Price 2
bme_bmefixedincome_replay_bmegate_v1_6.price_2.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Price 2
bme_bmefixedincome_replay_bmegate_v1_6.price_2.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.price_2.size
  local range = buffer(offset, length)
  local raw = bme_bmefixedincome_replay_bmegate_v1_6.price_2.parse(range)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.price_2.translate(raw)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.price_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.price_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Type

bme_bmefixedincome_replay_bmegate_v1_6.price_type = {}

-- Size: Price Type
bme_bmefixedincome_replay_bmegate_v1_6.price_type.size = 1

-- Parse: Price Type
bme_bmefixedincome_replay_bmegate_v1_6.price_type.parse = TvbRange.string

-- Display: Price Type
bme_bmefixedincome_replay_bmegate_v1_6.price_type.labels = {
  ["1"] = "Price Type: Price (1)",
  ["2"] = "Price Type: Rate (2)",
}

bme_bmefixedincome_replay_bmegate_v1_6.price_type.display = function(value)
  return bme_bmefixedincome_replay_bmegate_v1_6.price_type.labels[value] or "Price Type: Unknown("..value..")"
end

-- Dissect: Price Type
bme_bmefixedincome_replay_bmegate_v1_6.price_type.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.price_type.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.price_type.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.price_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.price_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Priority

bme_bmefixedincome_replay_bmegate_v1_6.priority = {}

-- Size: Priority
bme_bmefixedincome_replay_bmegate_v1_6.priority.size = 4

-- Parse: Priority
bme_bmefixedincome_replay_bmegate_v1_6.priority.parse = TvbRange.le_uint

-- Display: Priority
bme_bmefixedincome_replay_bmegate_v1_6.priority.display = function(value)
  return "Priority: "..value
end

-- Dissect: Priority
bme_bmefixedincome_replay_bmegate_v1_6.priority.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.priority.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.priority.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.priority.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.priority, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Priority 2: Priority

bme_bmefixedincome_replay_bmegate_v1_6.priority_2 = {}

-- Size: Priority 2
bme_bmefixedincome_replay_bmegate_v1_6.priority_2.size = 4

-- Parse: Priority 2
bme_bmefixedincome_replay_bmegate_v1_6.priority_2.parse = TvbRange.le_uint

-- Display: Priority 2
bme_bmefixedincome_replay_bmegate_v1_6.priority_2.display = function(value)
  return "Priority 2: "..value
end

-- Dissect: Priority 2
bme_bmefixedincome_replay_bmegate_v1_6.priority_2.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.priority_2.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.priority_2.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.priority_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.priority_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Protocol Version: Identification of the binary protocol version

bme_bmefixedincome_replay_bmegate_v1_6.protocol_version = {}

-- Size: Protocol Version
bme_bmefixedincome_replay_bmegate_v1_6.protocol_version.size = 6

-- Display: Protocol Version
bme_bmefixedincome_replay_bmegate_v1_6.protocol_version.labels = {
  ["BBP001"] = "Protocol Version: BBP001 (BBP001)",
}

bme_bmefixedincome_replay_bmegate_v1_6.protocol_version.display = function(value)
  return bme_bmefixedincome_replay_bmegate_v1_6.protocol_version.labels[value] or "Protocol Version: Unknown("..value..")"
end

-- Dissect: Protocol Version
bme_bmefixedincome_replay_bmegate_v1_6.protocol_version.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.protocol_version.size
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

  local display = bme_bmefixedincome_replay_bmegate_v1_6.protocol_version.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Protocol Version: No Value"
  end

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.protocol_version, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Publish Date And Time: Publication Date and Time in nanoseconds since 1-jan-1970 UTC

bme_bmefixedincome_replay_bmegate_v1_6.publish_date_and_time = {}

-- Size: Publish Date And Time
bme_bmefixedincome_replay_bmegate_v1_6.publish_date_and_time.size = 8

-- Parse: Publish Date And Time
bme_bmefixedincome_replay_bmegate_v1_6.publish_date_and_time.parse = TvbRange.le_int64

-- Dissect: Publish Date And Time
bme_bmefixedincome_replay_bmegate_v1_6.publish_date_and_time.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.publish_date_and_time.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.publish_date_and_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.publish_date_and_time
  if bme_bmefixedincome_replay_bmegate_v1_6.timestamp_format == 3 then field = omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.publish_date_and_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Reference Price

bme_bmefixedincome_replay_bmegate_v1_6.reference_price = {}

-- Size: Reference Price
bme_bmefixedincome_replay_bmegate_v1_6.reference_price.size = 8

-- Parse: Reference Price
bme_bmefixedincome_replay_bmegate_v1_6.reference_price.parse = TvbRange.le_int64

-- Display: Reference Price
bme_bmefixedincome_replay_bmegate_v1_6.reference_price.display = function(value)
  return "Reference Price: "..value
end

-- Translate: Reference Price
bme_bmefixedincome_replay_bmegate_v1_6.reference_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Reference Price
bme_bmefixedincome_replay_bmegate_v1_6.reference_price.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.reference_price.size
  local range = buffer(offset, length)
  local raw = bme_bmefixedincome_replay_bmegate_v1_6.reference_price.parse(range)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.reference_price.translate(raw)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.reference_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.reference_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Request Id: Request ID (for application feedback)

bme_bmefixedincome_replay_bmegate_v1_6.request_id = {}

-- Size: Request Id
bme_bmefixedincome_replay_bmegate_v1_6.request_id.size = 4

-- Parse: Request Id
bme_bmefixedincome_replay_bmegate_v1_6.request_id.parse = TvbRange.le_uint

-- Display: Request Id
bme_bmefixedincome_replay_bmegate_v1_6.request_id.display = function(value)
  return "Request Id: "..value
end

-- Dissect: Request Id
bme_bmefixedincome_replay_bmegate_v1_6.request_id.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.request_id.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.request_id.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.request_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.request_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Rfqid: RFQ identifier

bme_bmefixedincome_replay_bmegate_v1_6.rfqid = {}

-- Size: Rfqid
bme_bmefixedincome_replay_bmegate_v1_6.rfqid.size = 4

-- Parse: Rfqid
bme_bmefixedincome_replay_bmegate_v1_6.rfqid.parse = TvbRange.le_uint

-- Display: Rfqid
bme_bmefixedincome_replay_bmegate_v1_6.rfqid.display = function(value)
  return "Rfqid: "..value
end

-- Dissect: Rfqid
bme_bmefixedincome_replay_bmegate_v1_6.rfqid.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.rfqid.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.rfqid.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.rfqid.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.rfqid, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Round Lot: Lot Size

bme_bmefixedincome_replay_bmegate_v1_6.round_lot = {}

-- Size: Round Lot
bme_bmefixedincome_replay_bmegate_v1_6.round_lot.size = 4

-- Parse: Round Lot
bme_bmefixedincome_replay_bmegate_v1_6.round_lot.parse = TvbRange.le_uint

-- Display: Round Lot
bme_bmefixedincome_replay_bmegate_v1_6.round_lot.display = function(value)
  return "Round Lot: "..value
end

-- Dissect: Round Lot
bme_bmefixedincome_replay_bmegate_v1_6.round_lot.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.round_lot.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.round_lot.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.round_lot.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.round_lot, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Secondary Order Id: System Order Number

bme_bmefixedincome_replay_bmegate_v1_6.secondary_order_id = {}

-- Size: Secondary Order Id
bme_bmefixedincome_replay_bmegate_v1_6.secondary_order_id.size = 4

-- Parse: Secondary Order Id
bme_bmefixedincome_replay_bmegate_v1_6.secondary_order_id.parse = TvbRange.le_uint

-- Display: Secondary Order Id
bme_bmefixedincome_replay_bmegate_v1_6.secondary_order_id.display = function(value)
  return "Secondary Order Id: "..value
end

-- Dissect: Secondary Order Id
bme_bmefixedincome_replay_bmegate_v1_6.secondary_order_id.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.secondary_order_id.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.secondary_order_id.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.secondary_order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.secondary_order_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Secondary Order Id 2: System Order Number

bme_bmefixedincome_replay_bmegate_v1_6.secondary_order_id_2 = {}

-- Size: Secondary Order Id 2
bme_bmefixedincome_replay_bmegate_v1_6.secondary_order_id_2.size = 4

-- Parse: Secondary Order Id 2
bme_bmefixedincome_replay_bmegate_v1_6.secondary_order_id_2.parse = TvbRange.le_uint

-- Display: Secondary Order Id 2
bme_bmefixedincome_replay_bmegate_v1_6.secondary_order_id_2.display = function(value)
  return "Secondary Order Id 2: "..value
end

-- Dissect: Secondary Order Id 2
bme_bmefixedincome_replay_bmegate_v1_6.secondary_order_id_2.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.secondary_order_id_2.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.secondary_order_id_2.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.secondary_order_id_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.secondary_order_id_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Code: Instrument (or Book) code

bme_bmefixedincome_replay_bmegate_v1_6.security_code = {}

-- Size: Security Code
bme_bmefixedincome_replay_bmegate_v1_6.security_code.size = 4

-- Parse: Security Code
bme_bmefixedincome_replay_bmegate_v1_6.security_code.parse = TvbRange.le_uint

-- Display: Security Code
bme_bmefixedincome_replay_bmegate_v1_6.security_code.display = function(value)
  -- Check if field has value
  if value == 0 then
    return "Security Code: Not Specified"
  end

  return "Security Code: "..value
end

-- Dissect: Security Code
bme_bmefixedincome_replay_bmegate_v1_6.security_code.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.security_code.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.security_code.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.security_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.security_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Description

bme_bmefixedincome_replay_bmegate_v1_6.security_description = {}

-- Size: Security Description
bme_bmefixedincome_replay_bmegate_v1_6.security_description.size = 80

-- Display: Security Description
bme_bmefixedincome_replay_bmegate_v1_6.security_description.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Security Description: No Value"
  end

  return "Security Description: "..value
end

-- Dissect: Security Description
bme_bmefixedincome_replay_bmegate_v1_6.security_description.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.security_description.size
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

  local display = bme_bmefixedincome_replay_bmegate_v1_6.security_description.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.security_description, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Group

bme_bmefixedincome_replay_bmegate_v1_6.security_group = {}

-- Size: Security Group
bme_bmefixedincome_replay_bmegate_v1_6.security_group.size = 2

-- Display: Security Group
bme_bmefixedincome_replay_bmegate_v1_6.security_group.labels = {
  ["CR"] = "Security Group: MERF Corporates (CR)",
  ["DB"] = "Security Group: Bilbao Stock Exchange Debt (DB)",
  ["DC"] = "Security Group: Barcelona Stock Exchange Debt (DC)",
  ["CP"] = "Security Group: AIAF SEND Corporates (CP)",
  ["DE"] = "Security Group: AIAF Spanish Treasury Debt (DE)",
  ["DT"] = "Security Group: AIAF DLT Issues (DT)",
  ["EX"] = "Security Group: AIAF Non Spanish Issues (EX)",
  ["MA"] = "Security Group: MARF Corporates (MA)",
  ["DS"] = "Security Group: Senaf Spanish Treasury Debt (DS)",
}

bme_bmefixedincome_replay_bmegate_v1_6.security_group.display = function(value)
  return bme_bmefixedincome_replay_bmegate_v1_6.security_group.labels[value] or "Security Group: Unknown("..value..")"
end

-- Dissect: Security Group
bme_bmefixedincome_replay_bmegate_v1_6.security_group.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.security_group.size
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

  local display = bme_bmefixedincome_replay_bmegate_v1_6.security_group.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.security_group, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Name

bme_bmefixedincome_replay_bmegate_v1_6.security_name = {}

-- Size: Security Name
bme_bmefixedincome_replay_bmegate_v1_6.security_name.size = 40

-- Display: Security Name
bme_bmefixedincome_replay_bmegate_v1_6.security_name.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Security Name: No Value"
  end

  return "Security Name: "..value
end

-- Dissect: Security Name
bme_bmefixedincome_replay_bmegate_v1_6.security_name.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.security_name.size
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

  local display = bme_bmefixedincome_replay_bmegate_v1_6.security_name.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.security_name, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Status

bme_bmefixedincome_replay_bmegate_v1_6.security_status = {}

-- Size: Security Status
bme_bmefixedincome_replay_bmegate_v1_6.security_status.size = 1

-- Parse: Security Status
bme_bmefixedincome_replay_bmegate_v1_6.security_status.parse = TvbRange.string

-- Display: Security Status
bme_bmefixedincome_replay_bmegate_v1_6.security_status.labels = {
  ["1"] = "Security Status: Active (1)",
  ["2"] = "Security Status: Inactive Provissionaly Assumed (2)",
}

bme_bmefixedincome_replay_bmegate_v1_6.security_status.display = function(value)
  return bme_bmefixedincome_replay_bmegate_v1_6.security_status.labels[value] or "Security Status: Unknown("..value..")"
end

-- Dissect: Security Status
bme_bmefixedincome_replay_bmegate_v1_6.security_status.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.security_status.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.security_status.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.security_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.security_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Trading Status

bme_bmefixedincome_replay_bmegate_v1_6.security_trading_status = {}

-- Size: Security Trading Status
bme_bmefixedincome_replay_bmegate_v1_6.security_trading_status.size = 1

-- Parse: Security Trading Status
bme_bmefixedincome_replay_bmegate_v1_6.security_trading_status.parse = TvbRange.uint

-- Display: Security Trading Status
bme_bmefixedincome_replay_bmegate_v1_6.security_trading_status.labels = {
  [17] = "Security Trading Status: Ready To Trade (17)",
  [18] = "Security Trading Status: Not Available For Trading (18)",
  [19] = "Security Trading Status: Not Traded On This Segment (19)",
  [20] = "Security Trading Status: Unknown Or Invalid (20)",
  [21] = "Security Trading Status: Pre Open (21)",
  [26] = "Security Trading Status: Post Close Ready To Trade In Tal (26)",
  [23] = "Security Trading Status: Fast Market (23)",
  [100] = "Security Trading Status: Extraordinary Market Conditions (100)",
}

bme_bmefixedincome_replay_bmegate_v1_6.security_trading_status.display = function(value)
  return bme_bmefixedincome_replay_bmegate_v1_6.security_trading_status.labels[value] or "Security Trading Status: Unknown("..value..")"
end

-- Dissect: Security Trading Status
bme_bmefixedincome_replay_bmegate_v1_6.security_trading_status.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.security_trading_status.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.security_trading_status.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.security_trading_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.security_trading_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Type

bme_bmefixedincome_replay_bmegate_v1_6.security_type = {}

-- Size: Security Type
bme_bmefixedincome_replay_bmegate_v1_6.security_type.size = 2

-- Display: Security Type
bme_bmefixedincome_replay_bmegate_v1_6.security_type.labels = {
  ["BC"] = "Security Type: Bonos Y Obligaciones Convertibles (BC)",
  ["BO"] = "Security Type: Bonos Y Obligaciones (BO)",
  ["CA"] = "Security Type: Cupones Segregados (CA)",
  ["CD"] = "Security Type: Cédulas (CD)",
  ["LT"] = "Security Type: Letras Del Tesoro (LT)",
  ["PG"] = "Security Type: Pagarés (PG)",
  ["PP"] = "Security Type: Participaciones Preferentes (PP)",
  ["PS"] = "Security Type: Principales Segregados (PS)",
  ["TZ"] = "Security Type: Titulizaciones (TZ)",
}

bme_bmefixedincome_replay_bmegate_v1_6.security_type.display = function(value)
  return bme_bmefixedincome_replay_bmegate_v1_6.security_type.labels[value] or "Security Type: Unknown("..value..")"
end

-- Dissect: Security Type
bme_bmefixedincome_replay_bmegate_v1_6.security_type.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.security_type.size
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

  local display = bme_bmefixedincome_replay_bmegate_v1_6.security_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.security_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sell Rf Qs Number: Number of selling RFQs

bme_bmefixedincome_replay_bmegate_v1_6.sell_rf_qs_number = {}

-- Size: Sell Rf Qs Number
bme_bmefixedincome_replay_bmegate_v1_6.sell_rf_qs_number.size = 2

-- Parse: Sell Rf Qs Number
bme_bmefixedincome_replay_bmegate_v1_6.sell_rf_qs_number.parse = TvbRange.le_uint

-- Display: Sell Rf Qs Number
bme_bmefixedincome_replay_bmegate_v1_6.sell_rf_qs_number.display = function(value)
  return "Sell Rf Qs Number: "..value
end

-- Dissect: Sell Rf Qs Number
bme_bmefixedincome_replay_bmegate_v1_6.sell_rf_qs_number.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.sell_rf_qs_number.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.sell_rf_qs_number.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.sell_rf_qs_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.sell_rf_qs_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence Number: Message sequence number

bme_bmefixedincome_replay_bmegate_v1_6.sequence_number = {}

-- Size: Sequence Number
bme_bmefixedincome_replay_bmegate_v1_6.sequence_number.size = 4

-- Parse: Sequence Number
bme_bmefixedincome_replay_bmegate_v1_6.sequence_number.parse = TvbRange.le_uint

-- Display: Sequence Number
bme_bmefixedincome_replay_bmegate_v1_6.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
bme_bmefixedincome_replay_bmegate_v1_6.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.sequence_number.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.sequence_number.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence Number From: Sequence number of first message to be replayed

bme_bmefixedincome_replay_bmegate_v1_6.sequence_number_from = {}

-- Size: Sequence Number From
bme_bmefixedincome_replay_bmegate_v1_6.sequence_number_from.size = 4

-- Parse: Sequence Number From
bme_bmefixedincome_replay_bmegate_v1_6.sequence_number_from.parse = TvbRange.le_uint

-- Display: Sequence Number From
bme_bmefixedincome_replay_bmegate_v1_6.sequence_number_from.display = function(value)
  return "Sequence Number From: "..value
end

-- Dissect: Sequence Number From
bme_bmefixedincome_replay_bmegate_v1_6.sequence_number_from.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.sequence_number_from.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.sequence_number_from.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.sequence_number_from.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.sequence_number_from, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence Number To: Actual sequence number corresponding to the Snapshot

bme_bmefixedincome_replay_bmegate_v1_6.sequence_number_to = {}

-- Size: Sequence Number To
bme_bmefixedincome_replay_bmegate_v1_6.sequence_number_to.size = 4

-- Parse: Sequence Number To
bme_bmefixedincome_replay_bmegate_v1_6.sequence_number_to.parse = TvbRange.le_uint

-- Display: Sequence Number To
bme_bmefixedincome_replay_bmegate_v1_6.sequence_number_to.display = function(value)
  return "Sequence Number To: "..value
end

-- Dissect: Sequence Number To
bme_bmefixedincome_replay_bmegate_v1_6.sequence_number_to.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.sequence_number_to.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.sequence_number_to.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.sequence_number_to.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.sequence_number_to, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session Date

bme_bmefixedincome_replay_bmegate_v1_6.session_date = {}

-- Size: Session Date
bme_bmefixedincome_replay_bmegate_v1_6.session_date.size = 4

-- Parse: Session Date
bme_bmefixedincome_replay_bmegate_v1_6.session_date.parse = TvbRange.le_int

-- Display: Session Date
bme_bmefixedincome_replay_bmegate_v1_6.session_date.display = function(value)
  return string.format("Session Date: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: Session Date
bme_bmefixedincome_replay_bmegate_v1_6.session_date.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.session_date.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.session_date.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.session_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.session_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session Reject Reason: Code indicating the rejection motive

bme_bmefixedincome_replay_bmegate_v1_6.session_reject_reason = {}

-- Size: Session Reject Reason
bme_bmefixedincome_replay_bmegate_v1_6.session_reject_reason.size = 1

-- Parse: Session Reject Reason
bme_bmefixedincome_replay_bmegate_v1_6.session_reject_reason.parse = TvbRange.uint

-- Display: Session Reject Reason
bme_bmefixedincome_replay_bmegate_v1_6.session_reject_reason.labels = {
  [11] = "Session Reject Reason: Invalid Msg Type (11)",
  [30] = "Session Reject Reason: Wrong Message Size (30)",
  [31] = "Session Reject Reason: Throttle Limit Exceeded (31)",
  [33] = "Session Reject Reason: Invalid Client Session Status (33)",
  [99] = "Session Reject Reason: Other (99)",
}

bme_bmefixedincome_replay_bmegate_v1_6.session_reject_reason.display = function(value)
  return bme_bmefixedincome_replay_bmegate_v1_6.session_reject_reason.labels[value] or "Session Reject Reason: Unknown("..value..")"
end

-- Dissect: Session Reject Reason
bme_bmefixedincome_replay_bmegate_v1_6.session_reject_reason.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.session_reject_reason.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.session_reject_reason.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.session_reject_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.session_reject_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Settl Date: Settlement date

bme_bmefixedincome_replay_bmegate_v1_6.settl_date = {}

-- Size: Settl Date
bme_bmefixedincome_replay_bmegate_v1_6.settl_date.size = 4

-- Parse: Settl Date
bme_bmefixedincome_replay_bmegate_v1_6.settl_date.parse = TvbRange.le_int

-- Display: Settl Date
bme_bmefixedincome_replay_bmegate_v1_6.settl_date.display = function(value)
  return string.format("Settl Date: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: Settl Date
bme_bmefixedincome_replay_bmegate_v1_6.settl_date.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.settl_date.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.settl_date.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.settl_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.settl_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Settl Date 2: Settlement date of the second leg

bme_bmefixedincome_replay_bmegate_v1_6.settl_date_2 = {}

-- Size: Settl Date 2
bme_bmefixedincome_replay_bmegate_v1_6.settl_date_2.size = 4

-- Parse: Settl Date 2
bme_bmefixedincome_replay_bmegate_v1_6.settl_date_2.parse = TvbRange.le_int

-- Display: Settl Date 2
bme_bmefixedincome_replay_bmegate_v1_6.settl_date_2.display = function(value)
  return string.format("Settl Date 2: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: Settl Date 2
bme_bmefixedincome_replay_bmegate_v1_6.settl_date_2.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.settl_date_2.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.settl_date_2.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.settl_date_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.settl_date_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Settlement System

bme_bmefixedincome_replay_bmegate_v1_6.settlement_system = {}

-- Size: Settlement System
bme_bmefixedincome_replay_bmegate_v1_6.settlement_system.size = 1

-- Parse: Settlement System
bme_bmefixedincome_replay_bmegate_v1_6.settlement_system.parse = TvbRange.string

-- Display: Settlement System
bme_bmefixedincome_replay_bmegate_v1_6.settlement_system.labels = {
  ["A"] = "Settlement System: Iberclear Cade (A)",
  ["D"] = "Settlement System: Dlt Bme (D)",
  ["O"] = "Settlement System: Other (O)",
}

bme_bmefixedincome_replay_bmegate_v1_6.settlement_system.display = function(value)
  return bme_bmefixedincome_replay_bmegate_v1_6.settlement_system.labels[value] or "Settlement System: Unknown("..value..")"
end

-- Dissect: Settlement System
bme_bmefixedincome_replay_bmegate_v1_6.settlement_system.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.settlement_system.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.settlement_system.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.settlement_system.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.settlement_system, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Side

bme_bmefixedincome_replay_bmegate_v1_6.side = {}

-- Size: Side
bme_bmefixedincome_replay_bmegate_v1_6.side.size = 1

-- Display: Side
bme_bmefixedincome_replay_bmegate_v1_6.side.display = function(value)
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
bme_bmefixedincome_replay_bmegate_v1_6.side.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.side.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = bme_bmefixedincome_replay_bmegate_v1_6.side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Software Name: Descriptive string of the software name used

bme_bmefixedincome_replay_bmegate_v1_6.software_name = {}

-- Size: Software Name
bme_bmefixedincome_replay_bmegate_v1_6.software_name.size = 25

-- Display: Software Name
bme_bmefixedincome_replay_bmegate_v1_6.software_name.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Software Name: No Value"
  end

  return "Software Name: "..value
end

-- Dissect: Software Name
bme_bmefixedincome_replay_bmegate_v1_6.software_name.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.software_name.size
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

  local display = bme_bmefixedincome_replay_bmegate_v1_6.software_name.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.software_name, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Spread To Index

bme_bmefixedincome_replay_bmegate_v1_6.spread_to_index = {}

-- Size: Spread To Index
bme_bmefixedincome_replay_bmegate_v1_6.spread_to_index.size = 8

-- Parse: Spread To Index
bme_bmefixedincome_replay_bmegate_v1_6.spread_to_index.parse = TvbRange.le_int64

-- Display: Spread To Index
bme_bmefixedincome_replay_bmegate_v1_6.spread_to_index.display = function(value)
  return "Spread To Index: "..value
end

-- Translate: Spread To Index
bme_bmefixedincome_replay_bmegate_v1_6.spread_to_index.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Spread To Index
bme_bmefixedincome_replay_bmegate_v1_6.spread_to_index.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.spread_to_index.size
  local range = buffer(offset, length)
  local raw = bme_bmefixedincome_replay_bmegate_v1_6.spread_to_index.parse(range)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.spread_to_index.translate(raw)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.spread_to_index.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.spread_to_index, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sst Ipost: SSTI posttransparency threshold

bme_bmefixedincome_replay_bmegate_v1_6.sst_ipost = {}

-- Size: Sst Ipost
bme_bmefixedincome_replay_bmegate_v1_6.sst_ipost.size = 8

-- Parse: Sst Ipost
bme_bmefixedincome_replay_bmegate_v1_6.sst_ipost.parse = TvbRange.le_int64

-- Display: Sst Ipost
bme_bmefixedincome_replay_bmegate_v1_6.sst_ipost.display = function(value)
  return "Sst Ipost: "..value
end

-- Translate: Sst Ipost
bme_bmefixedincome_replay_bmegate_v1_6.sst_ipost.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Sst Ipost
bme_bmefixedincome_replay_bmegate_v1_6.sst_ipost.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.sst_ipost.size
  local range = buffer(offset, length)
  local raw = bme_bmefixedincome_replay_bmegate_v1_6.sst_ipost.parse(range)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.sst_ipost.translate(raw)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.sst_ipost.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.sst_ipost, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sst Ipre: SSTI pretransparency threshold

bme_bmefixedincome_replay_bmegate_v1_6.sst_ipre = {}

-- Size: Sst Ipre
bme_bmefixedincome_replay_bmegate_v1_6.sst_ipre.size = 8

-- Parse: Sst Ipre
bme_bmefixedincome_replay_bmegate_v1_6.sst_ipre.parse = TvbRange.le_int64

-- Display: Sst Ipre
bme_bmefixedincome_replay_bmegate_v1_6.sst_ipre.display = function(value)
  return "Sst Ipre: "..value
end

-- Translate: Sst Ipre
bme_bmefixedincome_replay_bmegate_v1_6.sst_ipre.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Sst Ipre
bme_bmefixedincome_replay_bmegate_v1_6.sst_ipre.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.sst_ipre.size
  local range = buffer(offset, length)
  local raw = bme_bmefixedincome_replay_bmegate_v1_6.sst_ipre.parse(range)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.sst_ipre.translate(raw)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.sst_ipre.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.sst_ipre, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Start Date: Value date

bme_bmefixedincome_replay_bmegate_v1_6.start_date = {}

-- Size: Start Date
bme_bmefixedincome_replay_bmegate_v1_6.start_date.size = 4

-- Parse: Start Date
bme_bmefixedincome_replay_bmegate_v1_6.start_date.parse = TvbRange.le_int

-- Display: Start Date
bme_bmefixedincome_replay_bmegate_v1_6.start_date.display = function(value)
  return string.format("Start Date: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: Start Date
bme_bmefixedincome_replay_bmegate_v1_6.start_date.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.start_date.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.start_date.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.start_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.start_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Static Range Type

bme_bmefixedincome_replay_bmegate_v1_6.static_range_type = {}

-- Size: Static Range Type
bme_bmefixedincome_replay_bmegate_v1_6.static_range_type.size = 1

-- Parse: Static Range Type
bme_bmefixedincome_replay_bmegate_v1_6.static_range_type.parse = TvbRange.string

-- Display: Static Range Type
bme_bmefixedincome_replay_bmegate_v1_6.static_range_type.labels = {
  ["P"] = "Static Range Type: Percentage (P)",
  ["T"] = "Static Range Type: Price (T)",
}

bme_bmefixedincome_replay_bmegate_v1_6.static_range_type.display = function(value)
  return bme_bmefixedincome_replay_bmegate_v1_6.static_range_type.labels[value] or "Static Range Type: Unknown("..value..")"
end

-- Dissect: Static Range Type
bme_bmefixedincome_replay_bmegate_v1_6.static_range_type.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.static_range_type.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.static_range_type.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.static_range_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.static_range_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Status: 0x00 = Rejected/NAck

bme_bmefixedincome_replay_bmegate_v1_6.status = {}

-- Size: Status
bme_bmefixedincome_replay_bmegate_v1_6.status.size = 1

-- Parse: Status
bme_bmefixedincome_replay_bmegate_v1_6.status.parse = TvbRange.uint

-- Display: Status
bme_bmefixedincome_replay_bmegate_v1_6.status.display = function(value)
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
bme_bmefixedincome_replay_bmegate_v1_6.status.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.status.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.status.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Strippable

bme_bmefixedincome_replay_bmegate_v1_6.strippable = {}

-- Size: Strippable
bme_bmefixedincome_replay_bmegate_v1_6.strippable.size = 1

-- Parse: Strippable
bme_bmefixedincome_replay_bmegate_v1_6.strippable.parse = TvbRange.uint

-- Display: Strippable
bme_bmefixedincome_replay_bmegate_v1_6.strippable.display = function(value)
  if value == 0 then
    return "Strippable: False (0)"
  end
  if value == 1 then
    return "Strippable: True (1)"
  end
  if value == 255 then
    return "Strippable: No Value"
  end

  return "Strippable: Unknown("..value..")"
end

-- Dissect: Strippable
bme_bmefixedincome_replay_bmegate_v1_6.strippable.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.strippable.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.strippable.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.strippable.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.strippable, range, value, display)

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

bme_bmefixedincome_replay_bmegate_v1_6.subscriptions = {}

-- Size: Subscriptions
bme_bmefixedincome_replay_bmegate_v1_6.subscriptions.size = 1

-- Parse: Subscriptions
bme_bmefixedincome_replay_bmegate_v1_6.subscriptions.parse = TvbRange.uint

-- Display: Subscriptions
bme_bmefixedincome_replay_bmegate_v1_6.subscriptions.display = function(value)
  return "Subscriptions: "..value
end

-- Dissect: Subscriptions
bme_bmefixedincome_replay_bmegate_v1_6.subscriptions.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.subscriptions.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.subscriptions.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.subscriptions.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.subscriptions, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol

bme_bmefixedincome_replay_bmegate_v1_6.symbol = {}

-- Size: Symbol
bme_bmefixedincome_replay_bmegate_v1_6.symbol.size = 22

-- Display: Symbol
bme_bmefixedincome_replay_bmegate_v1_6.symbol.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Symbol: No Value"
  end

  return "Symbol: "..value
end

-- Dissect: Symbol
bme_bmefixedincome_replay_bmegate_v1_6.symbol.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.symbol.size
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

  local display = bme_bmefixedincome_replay_bmegate_v1_6.symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol Isin: Instrument ISIN

bme_bmefixedincome_replay_bmegate_v1_6.symbol_isin = {}

-- Size: Symbol Isin
bme_bmefixedincome_replay_bmegate_v1_6.symbol_isin.size = 12

-- Display: Symbol Isin
bme_bmefixedincome_replay_bmegate_v1_6.symbol_isin.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Symbol Isin: No Value"
  end

  return "Symbol Isin: "..value
end

-- Dissect: Symbol Isin
bme_bmefixedincome_replay_bmegate_v1_6.symbol_isin.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.symbol_isin.size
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

  local display = bme_bmefixedincome_replay_bmegate_v1_6.symbol_isin.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.symbol_isin, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Test Production Ind: T: Test P: Production

bme_bmefixedincome_replay_bmegate_v1_6.test_production_ind = {}

-- Size: Test Production Ind
bme_bmefixedincome_replay_bmegate_v1_6.test_production_ind.size = 1

-- Parse: Test Production Ind
bme_bmefixedincome_replay_bmegate_v1_6.test_production_ind.parse = TvbRange.string

-- Display: Test Production Ind
bme_bmefixedincome_replay_bmegate_v1_6.test_production_ind.labels = {
  ["T"] = "Test Production Ind: Test (T)",
  ["P"] = "Test Production Ind: Production (P)",
}

bme_bmefixedincome_replay_bmegate_v1_6.test_production_ind.display = function(value)
  return bme_bmefixedincome_replay_bmegate_v1_6.test_production_ind.labels[value] or "Test Production Ind: Unknown("..value..")"
end

-- Dissect: Test Production Ind
bme_bmefixedincome_replay_bmegate_v1_6.test_production_ind.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.test_production_ind.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.test_production_ind.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.test_production_ind.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.test_production_ind, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Text: Explanation of rejection

bme_bmefixedincome_replay_bmegate_v1_6.text = {}

-- Size: Text
bme_bmefixedincome_replay_bmegate_v1_6.text.size = 58

-- Display: Text
bme_bmefixedincome_replay_bmegate_v1_6.text.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Text: No Value"
  end

  return "Text: "..value
end

-- Dissect: Text
bme_bmefixedincome_replay_bmegate_v1_6.text.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.text.size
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

  local display = bme_bmefixedincome_replay_bmegate_v1_6.text.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.text, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trad Ses Status: Trading session status

bme_bmefixedincome_replay_bmegate_v1_6.trad_ses_status = {}

-- Size: Trad Ses Status
bme_bmefixedincome_replay_bmegate_v1_6.trad_ses_status.size = 1

-- Parse: Trad Ses Status
bme_bmefixedincome_replay_bmegate_v1_6.trad_ses_status.parse = TvbRange.uint

-- Display: Trad Ses Status
bme_bmefixedincome_replay_bmegate_v1_6.trad_ses_status.labels = {
  [1] = "Trad Ses Status: Halted (1)",
  [2] = "Trad Ses Status: Open (2)",
  [3] = "Trad Ses Status: Closed (3)",
  [4] = "Trad Ses Status: Pre Open Not Started (4)",
  [5] = "Trad Ses Status: Pre Close (5)",
  [6] = "Trad Ses Status: Request Rejected (6)",
}

bme_bmefixedincome_replay_bmegate_v1_6.trad_ses_status.display = function(value)
  return bme_bmefixedincome_replay_bmegate_v1_6.trad_ses_status.labels[value] or "Trad Ses Status: Unknown("..value..")"
end

-- Dissect: Trad Ses Status
bme_bmefixedincome_replay_bmegate_v1_6.trad_ses_status.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.trad_ses_status.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.trad_ses_status.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.trad_ses_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.trad_ses_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Date: Trade date and time

bme_bmefixedincome_replay_bmegate_v1_6.trade_date = {}

-- Size: Trade Date
bme_bmefixedincome_replay_bmegate_v1_6.trade_date.size = 8

-- Parse: Trade Date
bme_bmefixedincome_replay_bmegate_v1_6.trade_date.parse = TvbRange.le_int64

-- Dissect: Trade Date
bme_bmefixedincome_replay_bmegate_v1_6.trade_date.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.trade_date.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.trade_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.trade_date
  if bme_bmefixedincome_replay_bmegate_v1_6.timestamp_format == 3 then field = omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.trade_date_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Trade Price Condition: MMT 3.8

bme_bmefixedincome_replay_bmegate_v1_6.trade_price_condition = {}

-- Size: Trade Price Condition
bme_bmefixedincome_replay_bmegate_v1_6.trade_price_condition.size = 1

-- Parse: Trade Price Condition
bme_bmefixedincome_replay_bmegate_v1_6.trade_price_condition.parse = TvbRange.string

-- Display: Trade Price Condition
bme_bmefixedincome_replay_bmegate_v1_6.trade_price_condition.display = function(value)
  if value == " " then
    return "Trade Price Condition: Plain Vanilla Trade (<whitespace>)"
  end
  if value == "5" then
    return "Trade Price Condition: Non Price Forming Trade Formerly Defined As A Technical Trade Npft (5)"
  end
  if value == "Z" then
    return "Trade Price Condition: Price Is Not Applicable Noap (Z)"
  end

  return "Trade Price Condition: Unknown("..value..")"
end

-- Dissect: Trade Price Condition
bme_bmefixedincome_replay_bmegate_v1_6.trade_price_condition.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.trade_price_condition.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.trade_price_condition.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.trade_price_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.trade_price_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Session Date

bme_bmefixedincome_replay_bmegate_v1_6.trade_session_date = {}

-- Size: Trade Session Date
bme_bmefixedincome_replay_bmegate_v1_6.trade_session_date.size = 4

-- Parse: Trade Session Date
bme_bmefixedincome_replay_bmegate_v1_6.trade_session_date.parse = TvbRange.le_int

-- Display: Trade Session Date
bme_bmefixedincome_replay_bmegate_v1_6.trade_session_date.display = function(value)
  return string.format("Trade Session Date: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: Trade Session Date
bme_bmefixedincome_replay_bmegate_v1_6.trade_session_date.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.trade_session_date.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.trade_session_date.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.trade_session_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.trade_session_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Type

bme_bmefixedincome_replay_bmegate_v1_6.trade_type = {}

-- Size: Trade Type
bme_bmefixedincome_replay_bmegate_v1_6.trade_type.size = 1

-- Parse: Trade Type
bme_bmefixedincome_replay_bmegate_v1_6.trade_type.parse = TvbRange.string

-- Display: Trade Type
bme_bmefixedincome_replay_bmegate_v1_6.trade_type.labels = {
  ["M"] = "Trade Type: Market (M)",
  ["K"] = "Trade Type: Block Trade (K)",
  ["X"] = "Trade Type: Cancellation (X)",
  ["T"] = "Trade Type: Trade Amendment (T)",
  ["Q"] = "Trade Type: Application (Q)",
  ["A"] = "Trade Type: Block Trade With Settlement Date Equal To Session Date (A)",
  ["B"] = "Trade Type: Application With Settlement Date Equal To Session Date (B)",
  ["C"] = "Trade Type: Repo Block Trade (C)",
  ["D"] = "Trade Type: Repo Application (D)",
  ["E"] = "Trade Type: Repo Block Trade With Start Date Equal To Session Date (E)",
  ["F"] = "Trade Type: Repo Application With Start Date Equal To Session Date (F)",
  ["3"] = "Trade Type: Rfq (3)",
}

bme_bmefixedincome_replay_bmegate_v1_6.trade_type.display = function(value)
  return bme_bmefixedincome_replay_bmegate_v1_6.trade_type.labels[value] or "Trade Type: Unknown("..value..")"
end

-- Dissect: Trade Type
bme_bmefixedincome_replay_bmegate_v1_6.trade_type.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.trade_type.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.trade_type.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.trade_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.trade_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Obligation: Trading obligation. Indicates whether the security has to be traded in a
-- regulated exchange

bme_bmefixedincome_replay_bmegate_v1_6.trading_obligation = {}

-- Size: Trading Obligation
bme_bmefixedincome_replay_bmegate_v1_6.trading_obligation.size = 1

-- Parse: Trading Obligation
bme_bmefixedincome_replay_bmegate_v1_6.trading_obligation.parse = TvbRange.uint

-- Display: Trading Obligation
bme_bmefixedincome_replay_bmegate_v1_6.trading_obligation.display = function(value)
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
bme_bmefixedincome_replay_bmegate_v1_6.trading_obligation.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.trading_obligation.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.trading_obligation.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.trading_obligation.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.trading_obligation, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Scope B 1: Trading Scope

bme_bmefixedincome_replay_bmegate_v1_6.trading_scope_b_1 = {}

-- Size: Trading Scope B 1
bme_bmefixedincome_replay_bmegate_v1_6.trading_scope_b_1.size = 1

-- Parse: Trading Scope B 1
bme_bmefixedincome_replay_bmegate_v1_6.trading_scope_b_1.parse = TvbRange.uint

-- Display: Trading Scope B 1
bme_bmefixedincome_replay_bmegate_v1_6.trading_scope_b_1.display = function(value)
  return "Trading Scope B 1: "..value
end

-- Dissect: Trading Scope B 1
bme_bmefixedincome_replay_bmegate_v1_6.trading_scope_b_1.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.trading_scope_b_1.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.trading_scope_b_1.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.trading_scope_b_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.trading_scope_b_1, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Session Id: Trading mode

bme_bmefixedincome_replay_bmegate_v1_6.trading_session_id = {}

-- Size: Trading Session Id
bme_bmefixedincome_replay_bmegate_v1_6.trading_session_id.size = 1

-- Parse: Trading Session Id
bme_bmefixedincome_replay_bmegate_v1_6.trading_session_id.parse = TvbRange.uint

-- Display: Trading Session Id
bme_bmefixedincome_replay_bmegate_v1_6.trading_session_id.labels = {
  [100] = "Trading Session Id: Continuous Trading (100)",
  [102] = "Trading Session Id: Block Trades (102)",
  [111] = "Trading Session Id: Repo Cross Trades Within The Member And Repo Block Trading (111)",
  [114] = "Trading Session Id: Rfq (114)",
}

bme_bmefixedincome_replay_bmegate_v1_6.trading_session_id.display = function(value)
  return bme_bmefixedincome_replay_bmegate_v1_6.trading_session_id.labels[value] or "Trading Session Id: Unknown("..value..")"
end

-- Dissect: Trading Session Id
bme_bmefixedincome_replay_bmegate_v1_6.trading_session_id.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.trading_session_id.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.trading_session_id.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.trading_session_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.trading_session_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Session Sub Id: Session phase

bme_bmefixedincome_replay_bmegate_v1_6.trading_session_sub_id = {}

-- Size: Trading Session Sub Id
bme_bmefixedincome_replay_bmegate_v1_6.trading_session_sub_id.size = 1

-- Parse: Trading Session Sub Id
bme_bmefixedincome_replay_bmegate_v1_6.trading_session_sub_id.parse = TvbRange.uint

-- Display: Trading Session Sub Id
bme_bmefixedincome_replay_bmegate_v1_6.trading_session_sub_id.labels = {
  [1] = "Trading Session Sub Id: Pre Trading Not Started (1)",
  [3] = "Trading Session Sub Id: Continuous Trading (3)",
  [5] = "Trading Session Sub Id: Post Trading (5)",
  [202] = "Trading Session Sub Id: Not Started (202)",
  [203] = "Trading Session Sub Id: Open (203)",
  [204] = "Trading Session Sub Id: Closed (204)",
}

bme_bmefixedincome_replay_bmegate_v1_6.trading_session_sub_id.display = function(value)
  return bme_bmefixedincome_replay_bmegate_v1_6.trading_session_sub_id.labels[value] or "Trading Session Sub Id: Unknown("..value..")"
end

-- Dissect: Trading Session Sub Id
bme_bmefixedincome_replay_bmegate_v1_6.trading_session_sub_id.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.trading_session_sub_id.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.trading_session_sub_id.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.trading_session_sub_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.trading_session_sub_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Transaction Category

bme_bmefixedincome_replay_bmegate_v1_6.transaction_category = {}

-- Size: Transaction Category
bme_bmefixedincome_replay_bmegate_v1_6.transaction_category.size = 1

-- Parse: Transaction Category
bme_bmefixedincome_replay_bmegate_v1_6.transaction_category.parse = TvbRange.string

-- Display: Transaction Category
bme_bmefixedincome_replay_bmegate_v1_6.transaction_category.display = function(value)
  if value == " " then
    return "Transaction Category: Normal Category (<whitespace>)"
  end
  if value == "Z" then
    return "Transaction Category: Package Trade Excluding Exchange For Physicals Tpac (Z)"
  end

  return "Transaction Category: Unknown("..value..")"
end

-- Dissect: Transaction Category
bme_bmefixedincome_replay_bmegate_v1_6.transaction_category.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.transaction_category.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.transaction_category.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.transaction_category.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.transaction_category, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Transaction Date And Time: Transaction Date and Time in nanoseconds since 1-jan-1970 UTC

bme_bmefixedincome_replay_bmegate_v1_6.transaction_date_and_time = {}

-- Size: Transaction Date And Time
bme_bmefixedincome_replay_bmegate_v1_6.transaction_date_and_time.size = 8

-- Parse: Transaction Date And Time
bme_bmefixedincome_replay_bmegate_v1_6.transaction_date_and_time.parse = TvbRange.le_int64

-- Dissect: Transaction Date And Time
bme_bmefixedincome_replay_bmegate_v1_6.transaction_date_and_time.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.transaction_date_and_time.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.transaction_date_and_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.transaction_date_and_time
  if bme_bmefixedincome_replay_bmegate_v1_6.timestamp_format == 3 then field = omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.transaction_date_and_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Trd Match Id: System Trade Number

bme_bmefixedincome_replay_bmegate_v1_6.trd_match_id = {}

-- Size: Trd Match Id
bme_bmefixedincome_replay_bmegate_v1_6.trd_match_id.size = 4

-- Parse: Trd Match Id
bme_bmefixedincome_replay_bmegate_v1_6.trd_match_id.parse = TvbRange.le_uint

-- Display: Trd Match Id
bme_bmefixedincome_replay_bmegate_v1_6.trd_match_id.display = function(value)
  return "Trd Match Id: "..value
end

-- Dissect: Trd Match Id
bme_bmefixedincome_replay_bmegate_v1_6.trd_match_id.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.trd_match_id.size
  local range = buffer(offset, length)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.trd_match_id.parse(range)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.trd_match_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.trd_match_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Type Of Redemption

bme_bmefixedincome_replay_bmegate_v1_6.type_of_redemption = {}

-- Size: Type Of Redemption
bme_bmefixedincome_replay_bmegate_v1_6.type_of_redemption.size = 2

-- Display: Type Of Redemption
bme_bmefixedincome_replay_bmegate_v1_6.type_of_redemption.labels = {
  ["RN"] = "Type Of Redemption: Nominal Reduction (RN)",
  ["UN"] = "Type Of Redemption: Redemption At Maturity (UN)",
  ["VE"] = "Type Of Redemption: Call Redemption (VE)",
  ["VT"] = "Type Of Redemption: Put Redemption (VT)",
  ["VL"] = "Type Of Redemption: Call And Put Redemptions (VL)",
}

bme_bmefixedincome_replay_bmegate_v1_6.type_of_redemption.display = function(value)
  return bme_bmefixedincome_replay_bmegate_v1_6.type_of_redemption.labels[value] or "Type Of Redemption: Unknown("..value..")"
end

-- Dissect: Type Of Redemption
bme_bmefixedincome_replay_bmegate_v1_6.type_of_redemption.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.type_of_redemption.size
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

  local display = bme_bmefixedincome_replay_bmegate_v1_6.type_of_redemption.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.type_of_redemption, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Username: Identifier of the user as assigned by BME

bme_bmefixedincome_replay_bmegate_v1_6.username = {}

-- Size: Username
bme_bmefixedincome_replay_bmegate_v1_6.username.size = 7

-- Display: Username
bme_bmefixedincome_replay_bmegate_v1_6.username.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Username: No Value"
  end

  return "Username: "..value
end

-- Dissect: Username
bme_bmefixedincome_replay_bmegate_v1_6.username.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.username.size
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

  local display = bme_bmefixedincome_replay_bmegate_v1_6.username.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.username, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Volume Issued

bme_bmefixedincome_replay_bmegate_v1_6.volume_issued = {}

-- Size: Volume Issued
bme_bmefixedincome_replay_bmegate_v1_6.volume_issued.size = 8

-- Parse: Volume Issued
bme_bmefixedincome_replay_bmegate_v1_6.volume_issued.parse = TvbRange.le_int64

-- Display: Volume Issued
bme_bmefixedincome_replay_bmegate_v1_6.volume_issued.display = function(value)
  return "Volume Issued: "..value
end

-- Translate: Volume Issued
bme_bmefixedincome_replay_bmegate_v1_6.volume_issued.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Volume Issued
bme_bmefixedincome_replay_bmegate_v1_6.volume_issued.dissect = function(buffer, offset, packet, parent)
  local length = bme_bmefixedincome_replay_bmegate_v1_6.volume_issued.size
  local range = buffer(offset, length)
  local raw = bme_bmefixedincome_replay_bmegate_v1_6.volume_issued.parse(range)
  local value = bme_bmefixedincome_replay_bmegate_v1_6.volume_issued.translate(raw)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.volume_issued.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.volume_issued, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Bme BmeFixedIncome Replay BmeGate 1.6
-----------------------------------------------------------------------

-- ***********************************************************************
-- Top Of Book Message: Used by the UDP Servers to communicate Top-of-book price information during
-- auctions. When there is an indicative match price, the fields BidPx1 and AskPx1 will have the
-- same value

bme_bmefixedincome_replay_bmegate_v1_6.top_of_book_message = {}

-- Size: Top Of Book Message
bme_bmefixedincome_replay_bmegate_v1_6.top_of_book_message.size =
  bme_bmefixedincome_replay_bmegate_v1_6.sequence_number.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.security_code.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.transaction_date_and_time.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.bid_orders_1.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.bid_size_1.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.bid_px_1.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.alt_bid_px_1.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.ask_orders_1.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.ask_size_1.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.ask_px_1.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.alt_sell_px_1.size

-- Display: Top Of Book Message
bme_bmefixedincome_replay_bmegate_v1_6.top_of_book_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Top Of Book Message
bme_bmefixedincome_replay_bmegate_v1_6.top_of_book_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number: U
  index, sequence_number = bme_bmefixedincome_replay_bmegate_v1_6.sequence_number.dissect(buffer, index, packet, parent)

  -- Security Code: U
  index, security_code = bme_bmefixedincome_replay_bmegate_v1_6.security_code.dissect(buffer, index, packet, parent)

  -- Transaction Date And Time: T
  index, transaction_date_and_time = bme_bmefixedincome_replay_bmegate_v1_6.transaction_date_and_time.dissect(buffer, index, packet, parent)

  -- Bid Orders 1: U
  index, bid_orders_1 = bme_bmefixedincome_replay_bmegate_v1_6.bid_orders_1.dissect(buffer, index, packet, parent)

  -- Bid Size 1: Q
  index, bid_size_1 = bme_bmefixedincome_replay_bmegate_v1_6.bid_size_1.dissect(buffer, index, packet, parent)

  -- Bid Px 1: P
  index, bid_px_1 = bme_bmefixedincome_replay_bmegate_v1_6.bid_px_1.dissect(buffer, index, packet, parent)

  -- Alt Bid Px 1: P
  index, alt_bid_px_1 = bme_bmefixedincome_replay_bmegate_v1_6.alt_bid_px_1.dissect(buffer, index, packet, parent)

  -- Ask Orders 1: U
  index, ask_orders_1 = bme_bmefixedincome_replay_bmegate_v1_6.ask_orders_1.dissect(buffer, index, packet, parent)

  -- Ask Size 1: Q
  index, ask_size_1 = bme_bmefixedincome_replay_bmegate_v1_6.ask_size_1.dissect(buffer, index, packet, parent)

  -- Ask Px 1: P
  index, ask_px_1 = bme_bmefixedincome_replay_bmegate_v1_6.ask_px_1.dissect(buffer, index, packet, parent)

  -- Alt Sell Px 1: P
  index, alt_sell_px_1 = bme_bmefixedincome_replay_bmegate_v1_6.alt_sell_px_1.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Top Of Book Message
bme_bmefixedincome_replay_bmegate_v1_6.top_of_book_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.top_of_book_message, buffer(offset, 0))
    local index = bme_bmefixedincome_replay_bmegate_v1_6.top_of_book_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bme_bmefixedincome_replay_bmegate_v1_6.top_of_book_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bme_bmefixedincome_replay_bmegate_v1_6.top_of_book_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Rfq Market Pre Transparency Information Message: Used by the server to communicate price
-- information about RFQs. The contents of the RFQID field match those of the field IOIID in the
-- corresponding Indication of Interest message

bme_bmefixedincome_replay_bmegate_v1_6.rfq_market_pre_transparency_information_message = {}

-- Size: Rfq Market Pre Transparency Information Message
bme_bmefixedincome_replay_bmegate_v1_6.rfq_market_pre_transparency_information_message.size =
  bme_bmefixedincome_replay_bmegate_v1_6.sequence_number.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.rfqid.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.trading_session_id.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.security_code.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.transaction_date_and_time.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.mid_buy_price.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.mid_buy_volume.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.buy_rf_qs_number.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.mid_sell_price.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.mid_sell_volume.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.sell_rf_qs_number.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.bid_orders_1.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.bid_size_1.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.bid_px_1.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.ask_orders_1.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.ask_size_1.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.ask_px_1.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.bid_orders_2.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.bid_size_2.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.bid_px_2.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.ask_orders_2.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.ask_size_2.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.ask_px_2.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.bid_orders_3.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.bid_size_3.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.bid_px_3.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.ask_orders_3.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.ask_size_3.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.ask_px_3.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.bid_orders_4.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.bid_size_4.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.bid_px_4.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.ask_orders_4.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.ask_size_4.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.ask_px_4.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.bid_orders_5.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.bid_size_5.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.bid_px_5.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.ask_orders_5.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.ask_size_5.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.ask_px_5.size

-- Display: Rfq Market Pre Transparency Information Message
bme_bmefixedincome_replay_bmegate_v1_6.rfq_market_pre_transparency_information_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Rfq Market Pre Transparency Information Message
bme_bmefixedincome_replay_bmegate_v1_6.rfq_market_pre_transparency_information_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number: U
  index, sequence_number = bme_bmefixedincome_replay_bmegate_v1_6.sequence_number.dissect(buffer, index, packet, parent)

  -- Rfqid: U
  index, rfqid = bme_bmefixedincome_replay_bmegate_v1_6.rfqid.dissect(buffer, index, packet, parent)

  -- Trading Session Id: U
  index, trading_session_id = bme_bmefixedincome_replay_bmegate_v1_6.trading_session_id.dissect(buffer, index, packet, parent)

  -- Security Code: U
  index, security_code = bme_bmefixedincome_replay_bmegate_v1_6.security_code.dissect(buffer, index, packet, parent)

  -- Transaction Date And Time: T
  index, transaction_date_and_time = bme_bmefixedincome_replay_bmegate_v1_6.transaction_date_and_time.dissect(buffer, index, packet, parent)

  -- Mid Buy Price: P
  index, mid_buy_price = bme_bmefixedincome_replay_bmegate_v1_6.mid_buy_price.dissect(buffer, index, packet, parent)

  -- Mid Buy Volume: Q
  index, mid_buy_volume = bme_bmefixedincome_replay_bmegate_v1_6.mid_buy_volume.dissect(buffer, index, packet, parent)

  -- Buy Rf Qs Number: U
  index, buy_rf_qs_number = bme_bmefixedincome_replay_bmegate_v1_6.buy_rf_qs_number.dissect(buffer, index, packet, parent)

  -- Mid Sell Price: P
  index, mid_sell_price = bme_bmefixedincome_replay_bmegate_v1_6.mid_sell_price.dissect(buffer, index, packet, parent)

  -- Mid Sell Volume: Q
  index, mid_sell_volume = bme_bmefixedincome_replay_bmegate_v1_6.mid_sell_volume.dissect(buffer, index, packet, parent)

  -- Sell Rf Qs Number: U
  index, sell_rf_qs_number = bme_bmefixedincome_replay_bmegate_v1_6.sell_rf_qs_number.dissect(buffer, index, packet, parent)

  -- Bid Orders 1: U
  index, bid_orders_1 = bme_bmefixedincome_replay_bmegate_v1_6.bid_orders_1.dissect(buffer, index, packet, parent)

  -- Bid Size 1: Q
  index, bid_size_1 = bme_bmefixedincome_replay_bmegate_v1_6.bid_size_1.dissect(buffer, index, packet, parent)

  -- Bid Px 1: P
  index, bid_px_1 = bme_bmefixedincome_replay_bmegate_v1_6.bid_px_1.dissect(buffer, index, packet, parent)

  -- Ask Orders 1: U
  index, ask_orders_1 = bme_bmefixedincome_replay_bmegate_v1_6.ask_orders_1.dissect(buffer, index, packet, parent)

  -- Ask Size 1: Q
  index, ask_size_1 = bme_bmefixedincome_replay_bmegate_v1_6.ask_size_1.dissect(buffer, index, packet, parent)

  -- Ask Px 1: P
  index, ask_px_1 = bme_bmefixedincome_replay_bmegate_v1_6.ask_px_1.dissect(buffer, index, packet, parent)

  -- Bid Orders 2: U
  index, bid_orders_2 = bme_bmefixedincome_replay_bmegate_v1_6.bid_orders_2.dissect(buffer, index, packet, parent)

  -- Bid Size 2: Q
  index, bid_size_2 = bme_bmefixedincome_replay_bmegate_v1_6.bid_size_2.dissect(buffer, index, packet, parent)

  -- Bid Px 2: P
  index, bid_px_2 = bme_bmefixedincome_replay_bmegate_v1_6.bid_px_2.dissect(buffer, index, packet, parent)

  -- Ask Orders 2: U
  index, ask_orders_2 = bme_bmefixedincome_replay_bmegate_v1_6.ask_orders_2.dissect(buffer, index, packet, parent)

  -- Ask Size 2: Q
  index, ask_size_2 = bme_bmefixedincome_replay_bmegate_v1_6.ask_size_2.dissect(buffer, index, packet, parent)

  -- Ask Px 2: P
  index, ask_px_2 = bme_bmefixedincome_replay_bmegate_v1_6.ask_px_2.dissect(buffer, index, packet, parent)

  -- Bid Orders 3: U
  index, bid_orders_3 = bme_bmefixedincome_replay_bmegate_v1_6.bid_orders_3.dissect(buffer, index, packet, parent)

  -- Bid Size 3: Q
  index, bid_size_3 = bme_bmefixedincome_replay_bmegate_v1_6.bid_size_3.dissect(buffer, index, packet, parent)

  -- Bid Px 3: P
  index, bid_px_3 = bme_bmefixedincome_replay_bmegate_v1_6.bid_px_3.dissect(buffer, index, packet, parent)

  -- Ask Orders 3: U
  index, ask_orders_3 = bme_bmefixedincome_replay_bmegate_v1_6.ask_orders_3.dissect(buffer, index, packet, parent)

  -- Ask Size 3: Q
  index, ask_size_3 = bme_bmefixedincome_replay_bmegate_v1_6.ask_size_3.dissect(buffer, index, packet, parent)

  -- Ask Px 3: P
  index, ask_px_3 = bme_bmefixedincome_replay_bmegate_v1_6.ask_px_3.dissect(buffer, index, packet, parent)

  -- Bid Orders 4: U
  index, bid_orders_4 = bme_bmefixedincome_replay_bmegate_v1_6.bid_orders_4.dissect(buffer, index, packet, parent)

  -- Bid Size 4: Q
  index, bid_size_4 = bme_bmefixedincome_replay_bmegate_v1_6.bid_size_4.dissect(buffer, index, packet, parent)

  -- Bid Px 4: P
  index, bid_px_4 = bme_bmefixedincome_replay_bmegate_v1_6.bid_px_4.dissect(buffer, index, packet, parent)

  -- Ask Orders 4: U
  index, ask_orders_4 = bme_bmefixedincome_replay_bmegate_v1_6.ask_orders_4.dissect(buffer, index, packet, parent)

  -- Ask Size 4: Q
  index, ask_size_4 = bme_bmefixedincome_replay_bmegate_v1_6.ask_size_4.dissect(buffer, index, packet, parent)

  -- Ask Px 4: P
  index, ask_px_4 = bme_bmefixedincome_replay_bmegate_v1_6.ask_px_4.dissect(buffer, index, packet, parent)

  -- Bid Orders 5: U
  index, bid_orders_5 = bme_bmefixedincome_replay_bmegate_v1_6.bid_orders_5.dissect(buffer, index, packet, parent)

  -- Bid Size 5: Q
  index, bid_size_5 = bme_bmefixedincome_replay_bmegate_v1_6.bid_size_5.dissect(buffer, index, packet, parent)

  -- Bid Px 5: P
  index, bid_px_5 = bme_bmefixedincome_replay_bmegate_v1_6.bid_px_5.dissect(buffer, index, packet, parent)

  -- Ask Orders 5: U
  index, ask_orders_5 = bme_bmefixedincome_replay_bmegate_v1_6.ask_orders_5.dissect(buffer, index, packet, parent)

  -- Ask Size 5: Q
  index, ask_size_5 = bme_bmefixedincome_replay_bmegate_v1_6.ask_size_5.dissect(buffer, index, packet, parent)

  -- Ask Px 5: P
  index, ask_px_5 = bme_bmefixedincome_replay_bmegate_v1_6.ask_px_5.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Rfq Market Pre Transparency Information Message
bme_bmefixedincome_replay_bmegate_v1_6.rfq_market_pre_transparency_information_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.rfq_market_pre_transparency_information_message, buffer(offset, 0))
    local index = bme_bmefixedincome_replay_bmegate_v1_6.rfq_market_pre_transparency_information_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bme_bmefixedincome_replay_bmegate_v1_6.rfq_market_pre_transparency_information_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bme_bmefixedincome_replay_bmegate_v1_6.rfq_market_pre_transparency_information_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Indication Of Interest Message: Used by the Server to notify an indication of interest on a
-- specific instrument. This functionality is available in Fixed Income and Derivatives

bme_bmefixedincome_replay_bmegate_v1_6.indication_of_interest_message = {}

-- Size: Indication Of Interest Message
bme_bmefixedincome_replay_bmegate_v1_6.indication_of_interest_message.size =
  bme_bmefixedincome_replay_bmegate_v1_6.sequence_number.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.security_code.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.transaction_date_and_time.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.ioiid.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.ioi_trans_type.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.side.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.ioi_qty.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.ioi_price.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.trading_session_id.size

-- Display: Indication Of Interest Message
bme_bmefixedincome_replay_bmegate_v1_6.indication_of_interest_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Indication Of Interest Message
bme_bmefixedincome_replay_bmegate_v1_6.indication_of_interest_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number: U
  index, sequence_number = bme_bmefixedincome_replay_bmegate_v1_6.sequence_number.dissect(buffer, index, packet, parent)

  -- Security Code: U
  index, security_code = bme_bmefixedincome_replay_bmegate_v1_6.security_code.dissect(buffer, index, packet, parent)

  -- Transaction Date And Time: T
  index, transaction_date_and_time = bme_bmefixedincome_replay_bmegate_v1_6.transaction_date_and_time.dissect(buffer, index, packet, parent)

  -- Ioiid: U
  index, ioiid = bme_bmefixedincome_replay_bmegate_v1_6.ioiid.dissect(buffer, index, packet, parent)

  -- Ioi Trans Type: C
  index, ioi_trans_type = bme_bmefixedincome_replay_bmegate_v1_6.ioi_trans_type.dissect(buffer, index, packet, parent)

  -- Side: C
  index, side = bme_bmefixedincome_replay_bmegate_v1_6.side.dissect(buffer, index, packet, parent)

  -- Ioi Qty: Q
  index, ioi_qty = bme_bmefixedincome_replay_bmegate_v1_6.ioi_qty.dissect(buffer, index, packet, parent)

  -- Ioi Price: P
  index, ioi_price = bme_bmefixedincome_replay_bmegate_v1_6.ioi_price.dissect(buffer, index, packet, parent)

  -- Trading Session Id: U
  index, trading_session_id = bme_bmefixedincome_replay_bmegate_v1_6.trading_session_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Indication Of Interest Message
bme_bmefixedincome_replay_bmegate_v1_6.indication_of_interest_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.indication_of_interest_message, buffer(offset, 0))
    local index = bme_bmefixedincome_replay_bmegate_v1_6.indication_of_interest_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bme_bmefixedincome_replay_bmegate_v1_6.indication_of_interest_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bme_bmefixedincome_replay_bmegate_v1_6.indication_of_interest_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Market Post Transparency Information Full Depth Message: Used by the server to communicate
-- trade information related to trades resulting from order matching. The message also contains the
-- situation in which the relevant orders will remain in the books

bme_bmefixedincome_replay_bmegate_v1_6.trade_market_post_transparency_information_full_depth_message = {}

-- Size: Trade Market Post Transparency Information Full Depth Message
bme_bmefixedincome_replay_bmegate_v1_6.trade_market_post_transparency_information_full_depth_message.size =
  bme_bmefixedincome_replay_bmegate_v1_6.sequence_number.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.security_code.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.transaction_date_and_time.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.market_segment_id.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.trading_session_id.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.trd_match_id.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.trade_type.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.last_px.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.last_qty.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.gross_trade_amt.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.designation.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.market_mechanism.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.algo_flag.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.alt_last_px.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.accrued_interest_amt.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.accrued_interest_rate_p_8.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.settl_date.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.transaction_category.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.secondary_order_id.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.entry_date.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.priority.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.price.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.display_qty.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.alt_price.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.secondary_order_id_2.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.entry_date_2.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.priority_2.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.price_2.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.display_qty_2.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.alt_price_2.size

-- Display: Trade Market Post Transparency Information Full Depth Message
bme_bmefixedincome_replay_bmegate_v1_6.trade_market_post_transparency_information_full_depth_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Market Post Transparency Information Full Depth Message
bme_bmefixedincome_replay_bmegate_v1_6.trade_market_post_transparency_information_full_depth_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number: U
  index, sequence_number = bme_bmefixedincome_replay_bmegate_v1_6.sequence_number.dissect(buffer, index, packet, parent)

  -- Security Code: U
  index, security_code = bme_bmefixedincome_replay_bmegate_v1_6.security_code.dissect(buffer, index, packet, parent)

  -- Transaction Date And Time: T
  index, transaction_date_and_time = bme_bmefixedincome_replay_bmegate_v1_6.transaction_date_and_time.dissect(buffer, index, packet, parent)

  -- Market Segment Id: C
  index, market_segment_id = bme_bmefixedincome_replay_bmegate_v1_6.market_segment_id.dissect(buffer, index, packet, parent)

  -- Trading Session Id: U
  index, trading_session_id = bme_bmefixedincome_replay_bmegate_v1_6.trading_session_id.dissect(buffer, index, packet, parent)

  -- Trd Match Id: U
  index, trd_match_id = bme_bmefixedincome_replay_bmegate_v1_6.trd_match_id.dissect(buffer, index, packet, parent)

  -- Trade Type: C
  index, trade_type = bme_bmefixedincome_replay_bmegate_v1_6.trade_type.dissect(buffer, index, packet, parent)

  -- Last Px: P
  index, last_px = bme_bmefixedincome_replay_bmegate_v1_6.last_px.dissect(buffer, index, packet, parent)

  -- Last Qty: Q
  index, last_qty = bme_bmefixedincome_replay_bmegate_v1_6.last_qty.dissect(buffer, index, packet, parent)

  -- Gross Trade Amt: A
  index, gross_trade_amt = bme_bmefixedincome_replay_bmegate_v1_6.gross_trade_amt.dissect(buffer, index, packet, parent)

  -- Designation: C
  index, designation = bme_bmefixedincome_replay_bmegate_v1_6.designation.dissect(buffer, index, packet, parent)

  -- Market Mechanism: C
  index, market_mechanism = bme_bmefixedincome_replay_bmegate_v1_6.market_mechanism.dissect(buffer, index, packet, parent)

  -- Algo Flag: F
  index, algo_flag = bme_bmefixedincome_replay_bmegate_v1_6.algo_flag.dissect(buffer, index, packet, parent)

  -- Alt Last Px: P
  index, alt_last_px = bme_bmefixedincome_replay_bmegate_v1_6.alt_last_px.dissect(buffer, index, packet, parent)

  -- Accrued Interest Amt: A
  index, accrued_interest_amt = bme_bmefixedincome_replay_bmegate_v1_6.accrued_interest_amt.dissect(buffer, index, packet, parent)

  -- Accrued Interest Rate P 8: P
  index, accrued_interest_rate_p_8 = bme_bmefixedincome_replay_bmegate_v1_6.accrued_interest_rate_p_8.dissect(buffer, index, packet, parent)

  -- Settl Date: D
  index, settl_date = bme_bmefixedincome_replay_bmegate_v1_6.settl_date.dissect(buffer, index, packet, parent)

  -- Transaction Category: C
  index, transaction_category = bme_bmefixedincome_replay_bmegate_v1_6.transaction_category.dissect(buffer, index, packet, parent)

  -- Secondary Order Id: U
  index, secondary_order_id = bme_bmefixedincome_replay_bmegate_v1_6.secondary_order_id.dissect(buffer, index, packet, parent)

  -- Entry Date: D
  index, entry_date = bme_bmefixedincome_replay_bmegate_v1_6.entry_date.dissect(buffer, index, packet, parent)

  -- Priority: U
  index, priority = bme_bmefixedincome_replay_bmegate_v1_6.priority.dissect(buffer, index, packet, parent)

  -- Price: P
  index, price = bme_bmefixedincome_replay_bmegate_v1_6.price.dissect(buffer, index, packet, parent)

  -- Display Qty: Q
  index, display_qty = bme_bmefixedincome_replay_bmegate_v1_6.display_qty.dissect(buffer, index, packet, parent)

  -- Alt Price: P
  index, alt_price = bme_bmefixedincome_replay_bmegate_v1_6.alt_price.dissect(buffer, index, packet, parent)

  -- Secondary Order Id 2: U
  index, secondary_order_id_2 = bme_bmefixedincome_replay_bmegate_v1_6.secondary_order_id_2.dissect(buffer, index, packet, parent)

  -- Entry Date 2: D
  index, entry_date_2 = bme_bmefixedincome_replay_bmegate_v1_6.entry_date_2.dissect(buffer, index, packet, parent)

  -- Priority 2: U
  index, priority_2 = bme_bmefixedincome_replay_bmegate_v1_6.priority_2.dissect(buffer, index, packet, parent)

  -- Price 2: P
  index, price_2 = bme_bmefixedincome_replay_bmegate_v1_6.price_2.dissect(buffer, index, packet, parent)

  -- Display Qty 2: Q
  index, display_qty_2 = bme_bmefixedincome_replay_bmegate_v1_6.display_qty_2.dissect(buffer, index, packet, parent)

  -- Alt Price 2: P
  index, alt_price_2 = bme_bmefixedincome_replay_bmegate_v1_6.alt_price_2.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Market Post Transparency Information Full Depth Message
bme_bmefixedincome_replay_bmegate_v1_6.trade_market_post_transparency_information_full_depth_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.trade_market_post_transparency_information_full_depth_message, buffer(offset, 0))
    local index = bme_bmefixedincome_replay_bmegate_v1_6.trade_market_post_transparency_information_full_depth_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bme_bmefixedincome_replay_bmegate_v1_6.trade_market_post_transparency_information_full_depth_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bme_bmefixedincome_replay_bmegate_v1_6.trade_market_post_transparency_information_full_depth_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Trade Amendment Or Cancellation Message: Sent by the server to inform about a trade
-- produced due to any reason other than order matching, also to inform about trades produced due to
-- order matching in a Dark pool. In this message, all fields with the suffix 2 refer to the sell
-- order, and the ones without the suffix refer either to both legs or the buy order

bme_bmefixedincome_replay_bmegate_v1_6.trade_trade_amendment_or_cancellation_message = {}

-- Size: Trade Trade Amendment Or Cancellation Message
bme_bmefixedincome_replay_bmegate_v1_6.trade_trade_amendment_or_cancellation_message.size =
  bme_bmefixedincome_replay_bmegate_v1_6.sequence_number.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.security_code.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.transaction_date_and_time.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.market_segment_id.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.trading_session_id.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.trd_match_id.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.trade_type.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.last_px.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.last_qty.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.gross_trade_amt.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.designation.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.market_mechanism.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.algo_flag.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.alt_last_px.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.accrued_interest_amt.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.accrued_interest_rate_p_8.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.settl_date.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.transaction_category.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.last_change_flag.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.benc_rfpt_flag.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.trade_price_condition.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.pre_trade_transparency_waiver.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.deferral_waiver.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.post_deferral_publication_type.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.publish_date_and_time.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.trade_date.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.trade_session_date.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.settl_date_2.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.end_cash.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.amended_trade_type.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.exec_ref_id.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.amended_trade_date.size

-- Display: Trade Trade Amendment Or Cancellation Message
bme_bmefixedincome_replay_bmegate_v1_6.trade_trade_amendment_or_cancellation_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Trade Amendment Or Cancellation Message
bme_bmefixedincome_replay_bmegate_v1_6.trade_trade_amendment_or_cancellation_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number: U
  index, sequence_number = bme_bmefixedincome_replay_bmegate_v1_6.sequence_number.dissect(buffer, index, packet, parent)

  -- Security Code: U
  index, security_code = bme_bmefixedincome_replay_bmegate_v1_6.security_code.dissect(buffer, index, packet, parent)

  -- Transaction Date And Time: T
  index, transaction_date_and_time = bme_bmefixedincome_replay_bmegate_v1_6.transaction_date_and_time.dissect(buffer, index, packet, parent)

  -- Market Segment Id: C
  index, market_segment_id = bme_bmefixedincome_replay_bmegate_v1_6.market_segment_id.dissect(buffer, index, packet, parent)

  -- Trading Session Id: U
  index, trading_session_id = bme_bmefixedincome_replay_bmegate_v1_6.trading_session_id.dissect(buffer, index, packet, parent)

  -- Trd Match Id: U
  index, trd_match_id = bme_bmefixedincome_replay_bmegate_v1_6.trd_match_id.dissect(buffer, index, packet, parent)

  -- Trade Type: C
  index, trade_type = bme_bmefixedincome_replay_bmegate_v1_6.trade_type.dissect(buffer, index, packet, parent)

  -- Last Px: P
  index, last_px = bme_bmefixedincome_replay_bmegate_v1_6.last_px.dissect(buffer, index, packet, parent)

  -- Last Qty: Q
  index, last_qty = bme_bmefixedincome_replay_bmegate_v1_6.last_qty.dissect(buffer, index, packet, parent)

  -- Gross Trade Amt: A
  index, gross_trade_amt = bme_bmefixedincome_replay_bmegate_v1_6.gross_trade_amt.dissect(buffer, index, packet, parent)

  -- Designation: C
  index, designation = bme_bmefixedincome_replay_bmegate_v1_6.designation.dissect(buffer, index, packet, parent)

  -- Market Mechanism: C
  index, market_mechanism = bme_bmefixedincome_replay_bmegate_v1_6.market_mechanism.dissect(buffer, index, packet, parent)

  -- Algo Flag: F
  index, algo_flag = bme_bmefixedincome_replay_bmegate_v1_6.algo_flag.dissect(buffer, index, packet, parent)

  -- Alt Last Px: P
  index, alt_last_px = bme_bmefixedincome_replay_bmegate_v1_6.alt_last_px.dissect(buffer, index, packet, parent)

  -- Accrued Interest Amt: A
  index, accrued_interest_amt = bme_bmefixedincome_replay_bmegate_v1_6.accrued_interest_amt.dissect(buffer, index, packet, parent)

  -- Accrued Interest Rate P 8: P
  index, accrued_interest_rate_p_8 = bme_bmefixedincome_replay_bmegate_v1_6.accrued_interest_rate_p_8.dissect(buffer, index, packet, parent)

  -- Settl Date: D
  index, settl_date = bme_bmefixedincome_replay_bmegate_v1_6.settl_date.dissect(buffer, index, packet, parent)

  -- Transaction Category: C
  index, transaction_category = bme_bmefixedincome_replay_bmegate_v1_6.transaction_category.dissect(buffer, index, packet, parent)

  -- Last Change Flag: F
  index, last_change_flag = bme_bmefixedincome_replay_bmegate_v1_6.last_change_flag.dissect(buffer, index, packet, parent)

  -- Benc Rfpt Flag: C
  index, benc_rfpt_flag = bme_bmefixedincome_replay_bmegate_v1_6.benc_rfpt_flag.dissect(buffer, index, packet, parent)

  -- Trade Price Condition: C
  index, trade_price_condition = bme_bmefixedincome_replay_bmegate_v1_6.trade_price_condition.dissect(buffer, index, packet, parent)

  -- Pre Trade Transparency Waiver: C
  index, pre_trade_transparency_waiver = bme_bmefixedincome_replay_bmegate_v1_6.pre_trade_transparency_waiver.dissect(buffer, index, packet, parent)

  -- Deferral Waiver: C
  index, deferral_waiver = bme_bmefixedincome_replay_bmegate_v1_6.deferral_waiver.dissect(buffer, index, packet, parent)

  -- Post Deferral Publication Type: C
  index, post_deferral_publication_type = bme_bmefixedincome_replay_bmegate_v1_6.post_deferral_publication_type.dissect(buffer, index, packet, parent)

  -- Publish Date And Time: T
  index, publish_date_and_time = bme_bmefixedincome_replay_bmegate_v1_6.publish_date_and_time.dissect(buffer, index, packet, parent)

  -- Trade Date: T
  index, trade_date = bme_bmefixedincome_replay_bmegate_v1_6.trade_date.dissect(buffer, index, packet, parent)

  -- Trade Session Date: D
  index, trade_session_date = bme_bmefixedincome_replay_bmegate_v1_6.trade_session_date.dissect(buffer, index, packet, parent)

  -- Settl Date 2: D
  index, settl_date_2 = bme_bmefixedincome_replay_bmegate_v1_6.settl_date_2.dissect(buffer, index, packet, parent)

  -- End Cash: A
  index, end_cash = bme_bmefixedincome_replay_bmegate_v1_6.end_cash.dissect(buffer, index, packet, parent)

  -- Amended Trade Type: C
  index, amended_trade_type = bme_bmefixedincome_replay_bmegate_v1_6.amended_trade_type.dissect(buffer, index, packet, parent)

  -- Exec Ref Id: U
  index, exec_ref_id = bme_bmefixedincome_replay_bmegate_v1_6.exec_ref_id.dissect(buffer, index, packet, parent)

  -- Amended Trade Date: D
  index, amended_trade_date = bme_bmefixedincome_replay_bmegate_v1_6.amended_trade_date.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Trade Amendment Or Cancellation Message
bme_bmefixedincome_replay_bmegate_v1_6.trade_trade_amendment_or_cancellation_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.trade_trade_amendment_or_cancellation_message, buffer(offset, 0))
    local index = bme_bmefixedincome_replay_bmegate_v1_6.trade_trade_amendment_or_cancellation_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bme_bmefixedincome_replay_bmegate_v1_6.trade_trade_amendment_or_cancellation_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bme_bmefixedincome_replay_bmegate_v1_6.trade_trade_amendment_or_cancellation_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Market Post Transparency Information Top Of Book Message: Used by the server to communicate
-- trade information related to trades resulting from order matching in channels C/D and E/F. It is
-- also used in channels A/B when the trade is the result of order matching at the end of an auction
-- period (where only top-of-book information is shown)

bme_bmefixedincome_replay_bmegate_v1_6.trade_market_post_transparency_information_top_of_book_message = {}

-- Size: Trade Market Post Transparency Information Top Of Book Message
bme_bmefixedincome_replay_bmegate_v1_6.trade_market_post_transparency_information_top_of_book_message.size =
  bme_bmefixedincome_replay_bmegate_v1_6.sequence_number.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.security_code.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.transaction_date_and_time.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.market_segment_id.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.trading_session_id.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.trd_match_id.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.trade_type.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.last_px.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.last_qty.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.gross_trade_amt.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.designation.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.market_mechanism.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.algo_flag.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.alt_last_px.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.accrued_interest_amt.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.accrued_interest_rate_p_8.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.settl_date.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.transaction_category.size

-- Display: Trade Market Post Transparency Information Top Of Book Message
bme_bmefixedincome_replay_bmegate_v1_6.trade_market_post_transparency_information_top_of_book_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Market Post Transparency Information Top Of Book Message
bme_bmefixedincome_replay_bmegate_v1_6.trade_market_post_transparency_information_top_of_book_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number: U
  index, sequence_number = bme_bmefixedincome_replay_bmegate_v1_6.sequence_number.dissect(buffer, index, packet, parent)

  -- Security Code: U
  index, security_code = bme_bmefixedincome_replay_bmegate_v1_6.security_code.dissect(buffer, index, packet, parent)

  -- Transaction Date And Time: T
  index, transaction_date_and_time = bme_bmefixedincome_replay_bmegate_v1_6.transaction_date_and_time.dissect(buffer, index, packet, parent)

  -- Market Segment Id: C
  index, market_segment_id = bme_bmefixedincome_replay_bmegate_v1_6.market_segment_id.dissect(buffer, index, packet, parent)

  -- Trading Session Id: U
  index, trading_session_id = bme_bmefixedincome_replay_bmegate_v1_6.trading_session_id.dissect(buffer, index, packet, parent)

  -- Trd Match Id: U
  index, trd_match_id = bme_bmefixedincome_replay_bmegate_v1_6.trd_match_id.dissect(buffer, index, packet, parent)

  -- Trade Type: C
  index, trade_type = bme_bmefixedincome_replay_bmegate_v1_6.trade_type.dissect(buffer, index, packet, parent)

  -- Last Px: P
  index, last_px = bme_bmefixedincome_replay_bmegate_v1_6.last_px.dissect(buffer, index, packet, parent)

  -- Last Qty: Q
  index, last_qty = bme_bmefixedincome_replay_bmegate_v1_6.last_qty.dissect(buffer, index, packet, parent)

  -- Gross Trade Amt: A
  index, gross_trade_amt = bme_bmefixedincome_replay_bmegate_v1_6.gross_trade_amt.dissect(buffer, index, packet, parent)

  -- Designation: C
  index, designation = bme_bmefixedincome_replay_bmegate_v1_6.designation.dissect(buffer, index, packet, parent)

  -- Market Mechanism: C
  index, market_mechanism = bme_bmefixedincome_replay_bmegate_v1_6.market_mechanism.dissect(buffer, index, packet, parent)

  -- Algo Flag: F
  index, algo_flag = bme_bmefixedincome_replay_bmegate_v1_6.algo_flag.dissect(buffer, index, packet, parent)

  -- Alt Last Px: P
  index, alt_last_px = bme_bmefixedincome_replay_bmegate_v1_6.alt_last_px.dissect(buffer, index, packet, parent)

  -- Accrued Interest Amt: A
  index, accrued_interest_amt = bme_bmefixedincome_replay_bmegate_v1_6.accrued_interest_amt.dissect(buffer, index, packet, parent)

  -- Accrued Interest Rate P 8: P
  index, accrued_interest_rate_p_8 = bme_bmefixedincome_replay_bmegate_v1_6.accrued_interest_rate_p_8.dissect(buffer, index, packet, parent)

  -- Settl Date: D
  index, settl_date = bme_bmefixedincome_replay_bmegate_v1_6.settl_date.dissect(buffer, index, packet, parent)

  -- Transaction Category: C
  index, transaction_category = bme_bmefixedincome_replay_bmegate_v1_6.transaction_category.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Market Post Transparency Information Top Of Book Message
bme_bmefixedincome_replay_bmegate_v1_6.trade_market_post_transparency_information_top_of_book_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.trade_market_post_transparency_information_top_of_book_message, buffer(offset, 0))
    local index = bme_bmefixedincome_replay_bmegate_v1_6.trade_market_post_transparency_information_top_of_book_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bme_bmefixedincome_replay_bmegate_v1_6.trade_market_post_transparency_information_top_of_book_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bme_bmefixedincome_replay_bmegate_v1_6.trade_market_post_transparency_information_top_of_book_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Quote Cancellation Market Member Message: Used by the Server to communicate information about
-- quote cancellation. The same message is used in Full-Depth data feeds (for quote cancellations of
-- any user), in the Order Entry Server (for cancellations of user quotes) and in the Market & Order
-- Server (for quote cancellations of any user)

bme_bmefixedincome_replay_bmegate_v1_6.quote_cancellation_market_member_message = {}

-- Size: Quote Cancellation Market Member Message
bme_bmefixedincome_replay_bmegate_v1_6.quote_cancellation_market_member_message.size =
  bme_bmefixedincome_replay_bmegate_v1_6.sequence_number.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.security_code.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.transaction_date_and_time.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.secondary_order_id.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.secondary_order_id_2.size

-- Display: Quote Cancellation Market Member Message
bme_bmefixedincome_replay_bmegate_v1_6.quote_cancellation_market_member_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Quote Cancellation Market Member Message
bme_bmefixedincome_replay_bmegate_v1_6.quote_cancellation_market_member_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number: U
  index, sequence_number = bme_bmefixedincome_replay_bmegate_v1_6.sequence_number.dissect(buffer, index, packet, parent)

  -- Security Code: U
  index, security_code = bme_bmefixedincome_replay_bmegate_v1_6.security_code.dissect(buffer, index, packet, parent)

  -- Transaction Date And Time: T
  index, transaction_date_and_time = bme_bmefixedincome_replay_bmegate_v1_6.transaction_date_and_time.dissect(buffer, index, packet, parent)

  -- Secondary Order Id: U
  index, secondary_order_id = bme_bmefixedincome_replay_bmegate_v1_6.secondary_order_id.dissect(buffer, index, packet, parent)

  -- Secondary Order Id 2: U
  index, secondary_order_id_2 = bme_bmefixedincome_replay_bmegate_v1_6.secondary_order_id_2.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Quote Cancellation Market Member Message
bme_bmefixedincome_replay_bmegate_v1_6.quote_cancellation_market_member_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.quote_cancellation_market_member_message, buffer(offset, 0))
    local index = bme_bmefixedincome_replay_bmegate_v1_6.quote_cancellation_market_member_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bme_bmefixedincome_replay_bmegate_v1_6.quote_cancellation_market_member_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bme_bmefixedincome_replay_bmegate_v1_6.quote_cancellation_market_member_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Cancellation Market Member Message: Used by the Server to communicate information order
-- cancellation. The same message is used in Full-Depth data feeds (for order cancellations of any
-- user), in the Order Entry Server (for cancellations of user orders) and in the Market & Order
-- Server (for order cancellations of any user)

bme_bmefixedincome_replay_bmegate_v1_6.order_cancellation_market_member_message = {}

-- Size: Order Cancellation Market Member Message
bme_bmefixedincome_replay_bmegate_v1_6.order_cancellation_market_member_message.size =
  bme_bmefixedincome_replay_bmegate_v1_6.sequence_number.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.security_code.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.transaction_date_and_time.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.secondary_order_id.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.entry_date.size

-- Display: Order Cancellation Market Member Message
bme_bmefixedincome_replay_bmegate_v1_6.order_cancellation_market_member_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Cancellation Market Member Message
bme_bmefixedincome_replay_bmegate_v1_6.order_cancellation_market_member_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number: U
  index, sequence_number = bme_bmefixedincome_replay_bmegate_v1_6.sequence_number.dissect(buffer, index, packet, parent)

  -- Security Code: U
  index, security_code = bme_bmefixedincome_replay_bmegate_v1_6.security_code.dissect(buffer, index, packet, parent)

  -- Transaction Date And Time: T
  index, transaction_date_and_time = bme_bmefixedincome_replay_bmegate_v1_6.transaction_date_and_time.dissect(buffer, index, packet, parent)

  -- Secondary Order Id: U
  index, secondary_order_id = bme_bmefixedincome_replay_bmegate_v1_6.secondary_order_id.dissect(buffer, index, packet, parent)

  -- Entry Date: D
  index, entry_date = bme_bmefixedincome_replay_bmegate_v1_6.entry_date.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Cancellation Market Member Message
bme_bmefixedincome_replay_bmegate_v1_6.order_cancellation_market_member_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.order_cancellation_market_member_message, buffer(offset, 0))
    local index = bme_bmefixedincome_replay_bmegate_v1_6.order_cancellation_market_member_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bme_bmefixedincome_replay_bmegate_v1_6.order_cancellation_market_member_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bme_bmefixedincome_replay_bmegate_v1_6.order_cancellation_market_member_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Quote Market Pre Transparency Information Message: Used by the Server to communicate information
-- about active quotes. In a session, a Quote is univoquely identified by its two orders:
-- SecurityCode and SecondaryOrderID (buy order) and SecondaryOrderID2 (sell order)

bme_bmefixedincome_replay_bmegate_v1_6.quote_market_pre_transparency_information_message = {}

-- Size: Quote Market Pre Transparency Information Message
bme_bmefixedincome_replay_bmegate_v1_6.quote_market_pre_transparency_information_message.size =
  bme_bmefixedincome_replay_bmegate_v1_6.sequence_number.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.security_code.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.transaction_date_and_time.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.secondary_order_id.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.secondary_order_id_2.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.priority.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.price.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.display_qty.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.alt_price.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.priority_2.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.price_2.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.display_qty_2.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.alt_price_2.size

-- Display: Quote Market Pre Transparency Information Message
bme_bmefixedincome_replay_bmegate_v1_6.quote_market_pre_transparency_information_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Quote Market Pre Transparency Information Message
bme_bmefixedincome_replay_bmegate_v1_6.quote_market_pre_transparency_information_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number: U
  index, sequence_number = bme_bmefixedincome_replay_bmegate_v1_6.sequence_number.dissect(buffer, index, packet, parent)

  -- Security Code: U
  index, security_code = bme_bmefixedincome_replay_bmegate_v1_6.security_code.dissect(buffer, index, packet, parent)

  -- Transaction Date And Time: T
  index, transaction_date_and_time = bme_bmefixedincome_replay_bmegate_v1_6.transaction_date_and_time.dissect(buffer, index, packet, parent)

  -- Secondary Order Id: U
  index, secondary_order_id = bme_bmefixedincome_replay_bmegate_v1_6.secondary_order_id.dissect(buffer, index, packet, parent)

  -- Secondary Order Id 2: U
  index, secondary_order_id_2 = bme_bmefixedincome_replay_bmegate_v1_6.secondary_order_id_2.dissect(buffer, index, packet, parent)

  -- Priority: U
  index, priority = bme_bmefixedincome_replay_bmegate_v1_6.priority.dissect(buffer, index, packet, parent)

  -- Price: P
  index, price = bme_bmefixedincome_replay_bmegate_v1_6.price.dissect(buffer, index, packet, parent)

  -- Display Qty: Q
  index, display_qty = bme_bmefixedincome_replay_bmegate_v1_6.display_qty.dissect(buffer, index, packet, parent)

  -- Alt Price: P
  index, alt_price = bme_bmefixedincome_replay_bmegate_v1_6.alt_price.dissect(buffer, index, packet, parent)

  -- Priority 2: U
  index, priority_2 = bme_bmefixedincome_replay_bmegate_v1_6.priority_2.dissect(buffer, index, packet, parent)

  -- Price 2: P
  index, price_2 = bme_bmefixedincome_replay_bmegate_v1_6.price_2.dissect(buffer, index, packet, parent)

  -- Display Qty 2: Q
  index, display_qty_2 = bme_bmefixedincome_replay_bmegate_v1_6.display_qty_2.dissect(buffer, index, packet, parent)

  -- Alt Price 2: P
  index, alt_price_2 = bme_bmefixedincome_replay_bmegate_v1_6.alt_price_2.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Quote Market Pre Transparency Information Message
bme_bmefixedincome_replay_bmegate_v1_6.quote_market_pre_transparency_information_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.quote_market_pre_transparency_information_message, buffer(offset, 0))
    local index = bme_bmefixedincome_replay_bmegate_v1_6.quote_market_pre_transparency_information_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bme_bmefixedincome_replay_bmegate_v1_6.quote_market_pre_transparency_information_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bme_bmefixedincome_replay_bmegate_v1_6.quote_market_pre_transparency_information_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Market Pre Transparency Information Message: Used by the Server to communicate information
-- about all active visible orders. During a session, any order is uniquely identified by the
-- SecondaryOrderID

bme_bmefixedincome_replay_bmegate_v1_6.order_market_pre_transparency_information_message = {}

-- Size: Order Market Pre Transparency Information Message
bme_bmefixedincome_replay_bmegate_v1_6.order_market_pre_transparency_information_message.size =
  bme_bmefixedincome_replay_bmegate_v1_6.sequence_number.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.security_code.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.transaction_date_and_time.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.secondary_order_id.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.entry_date.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.side.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.priority.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.price.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.display_qty.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.alt_price.size

-- Display: Order Market Pre Transparency Information Message
bme_bmefixedincome_replay_bmegate_v1_6.order_market_pre_transparency_information_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Market Pre Transparency Information Message
bme_bmefixedincome_replay_bmegate_v1_6.order_market_pre_transparency_information_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number: U
  index, sequence_number = bme_bmefixedincome_replay_bmegate_v1_6.sequence_number.dissect(buffer, index, packet, parent)

  -- Security Code: U
  index, security_code = bme_bmefixedincome_replay_bmegate_v1_6.security_code.dissect(buffer, index, packet, parent)

  -- Transaction Date And Time: T
  index, transaction_date_and_time = bme_bmefixedincome_replay_bmegate_v1_6.transaction_date_and_time.dissect(buffer, index, packet, parent)

  -- Secondary Order Id: U
  index, secondary_order_id = bme_bmefixedincome_replay_bmegate_v1_6.secondary_order_id.dissect(buffer, index, packet, parent)

  -- Entry Date: D
  index, entry_date = bme_bmefixedincome_replay_bmegate_v1_6.entry_date.dissect(buffer, index, packet, parent)

  -- Side: C
  index, side = bme_bmefixedincome_replay_bmegate_v1_6.side.dissect(buffer, index, packet, parent)

  -- Priority: U
  index, priority = bme_bmefixedincome_replay_bmegate_v1_6.priority.dissect(buffer, index, packet, parent)

  -- Price: P
  index, price = bme_bmefixedincome_replay_bmegate_v1_6.price.dissect(buffer, index, packet, parent)

  -- Display Qty: Q
  index, display_qty = bme_bmefixedincome_replay_bmegate_v1_6.display_qty.dissect(buffer, index, packet, parent)

  -- Alt Price: P
  index, alt_price = bme_bmefixedincome_replay_bmegate_v1_6.alt_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Market Pre Transparency Information Message
bme_bmefixedincome_replay_bmegate_v1_6.order_market_pre_transparency_information_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.order_market_pre_transparency_information_message, buffer(offset, 0))
    local index = bme_bmefixedincome_replay_bmegate_v1_6.order_market_pre_transparency_information_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bme_bmefixedincome_replay_bmegate_v1_6.order_market_pre_transparency_information_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bme_bmefixedincome_replay_bmegate_v1_6.order_market_pre_transparency_information_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Book Clear Message: Message sent by the UDP full-depth server whenever the information
-- about order prices must be reset. In particular, it is sent by the server when the trading mode
-- changes from auction to open market and vice versa

bme_bmefixedincome_replay_bmegate_v1_6.order_book_clear_message = {}

-- Size: Order Book Clear Message
bme_bmefixedincome_replay_bmegate_v1_6.order_book_clear_message.size =
  bme_bmefixedincome_replay_bmegate_v1_6.sequence_number.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.security_code.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.transaction_date_and_time.size

-- Display: Order Book Clear Message
bme_bmefixedincome_replay_bmegate_v1_6.order_book_clear_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Book Clear Message
bme_bmefixedincome_replay_bmegate_v1_6.order_book_clear_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number: U
  index, sequence_number = bme_bmefixedincome_replay_bmegate_v1_6.sequence_number.dissect(buffer, index, packet, parent)

  -- Security Code: U
  index, security_code = bme_bmefixedincome_replay_bmegate_v1_6.security_code.dissect(buffer, index, packet, parent)

  -- Transaction Date And Time: T
  index, transaction_date_and_time = bme_bmefixedincome_replay_bmegate_v1_6.transaction_date_and_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Book Clear Message
bme_bmefixedincome_replay_bmegate_v1_6.order_book_clear_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.order_book_clear_message, buffer(offset, 0))
    local index = bme_bmefixedincome_replay_bmegate_v1_6.order_book_clear_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bme_bmefixedincome_replay_bmegate_v1_6.order_book_clear_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bme_bmefixedincome_replay_bmegate_v1_6.order_book_clear_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Security Status Message: Message sent by the server to inform on the status of one security

bme_bmefixedincome_replay_bmegate_v1_6.security_status_message = {}

-- Size: Security Status Message
bme_bmefixedincome_replay_bmegate_v1_6.security_status_message.size =
  bme_bmefixedincome_replay_bmegate_v1_6.sequence_number.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.security_code.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.transaction_date_and_time.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.reference_price.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.security_trading_status.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.non_availability_reason.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.high_limit_price.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.low_limit_price.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.static_range_type.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.order_static_range.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.block_static_range.size

-- Display: Security Status Message
bme_bmefixedincome_replay_bmegate_v1_6.security_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Status Message
bme_bmefixedincome_replay_bmegate_v1_6.security_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number: U
  index, sequence_number = bme_bmefixedincome_replay_bmegate_v1_6.sequence_number.dissect(buffer, index, packet, parent)

  -- Security Code: U
  index, security_code = bme_bmefixedincome_replay_bmegate_v1_6.security_code.dissect(buffer, index, packet, parent)

  -- Transaction Date And Time: T
  index, transaction_date_and_time = bme_bmefixedincome_replay_bmegate_v1_6.transaction_date_and_time.dissect(buffer, index, packet, parent)

  -- Reference Price: P
  index, reference_price = bme_bmefixedincome_replay_bmegate_v1_6.reference_price.dissect(buffer, index, packet, parent)

  -- Security Trading Status: U
  index, security_trading_status = bme_bmefixedincome_replay_bmegate_v1_6.security_trading_status.dissect(buffer, index, packet, parent)

  -- Non Availability Reason: U
  index, non_availability_reason = bme_bmefixedincome_replay_bmegate_v1_6.non_availability_reason.dissect(buffer, index, packet, parent)

  -- High Limit Price: P
  index, high_limit_price = bme_bmefixedincome_replay_bmegate_v1_6.high_limit_price.dissect(buffer, index, packet, parent)

  -- Low Limit Price: P
  index, low_limit_price = bme_bmefixedincome_replay_bmegate_v1_6.low_limit_price.dissect(buffer, index, packet, parent)

  -- Static Range Type: C
  index, static_range_type = bme_bmefixedincome_replay_bmegate_v1_6.static_range_type.dissect(buffer, index, packet, parent)

  -- Order Static Range: P
  index, order_static_range = bme_bmefixedincome_replay_bmegate_v1_6.order_static_range.dissect(buffer, index, packet, parent)

  -- Block Static Range: P
  index, block_static_range = bme_bmefixedincome_replay_bmegate_v1_6.block_static_range.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Security Status Message
bme_bmefixedincome_replay_bmegate_v1_6.security_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.security_status_message, buffer(offset, 0))
    local index = bme_bmefixedincome_replay_bmegate_v1_6.security_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bme_bmefixedincome_replay_bmegate_v1_6.security_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bme_bmefixedincome_replay_bmegate_v1_6.security_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Security List Update Report Message: Message sent by the server for reporting updates, during the
-- session, to the security definition

bme_bmefixedincome_replay_bmegate_v1_6.security_list_update_report_message = {}

-- Size: Security List Update Report Message
bme_bmefixedincome_replay_bmegate_v1_6.security_list_update_report_message.size =
  bme_bmefixedincome_replay_bmegate_v1_6.sequence_number.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.market_id.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.market_segment_id.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.security_code.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.symbol.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.symbol_isin.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.fisn.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.issuer_lei.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.security_group.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.cfi_code.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.security_type.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.maturity_date.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.issue_date.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.contract_multiplier.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.li_spre.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.sst_ipre.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.li_spost.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.sst_ipost.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.liquid_instrument.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.admission_requested_by_issuer.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.min_trade_vol.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.round_lot.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.currency.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.modality_mask_b_4.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.security_description.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.trading_obligation.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.security_name.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.security_status.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.coupon_payment_date.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.min_price_increment.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.number_of_decimals.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.order_number_of_decimals.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.coupon_rate.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.issuer.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.trading_scope_b_1.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.first_trading_date.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.settlement_system.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.maturity.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.coupon_periodicity.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.benchmark.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.strippable.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.volume_issued.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.alive_volume.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.coupon_type.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.coupon_quotation.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.accrued_interest_calculation_procedure.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.next_redemption_date.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.type_of_redemption.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.facial.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.calculation_method.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.date_last_coupon_was_paid.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.bond_seniority.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.interest_accrual_date.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.start_date.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.price_type.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.spread_to_index.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.benchmark_curve_points_units.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.benchmark_curve_points_value.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.benchmark_security_id.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.accrued_interest_rate_r_8.size

-- Display: Security List Update Report Message
bme_bmefixedincome_replay_bmegate_v1_6.security_list_update_report_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security List Update Report Message
bme_bmefixedincome_replay_bmegate_v1_6.security_list_update_report_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number: U
  index, sequence_number = bme_bmefixedincome_replay_bmegate_v1_6.sequence_number.dissect(buffer, index, packet, parent)

  -- Market Id: C
  index, market_id = bme_bmefixedincome_replay_bmegate_v1_6.market_id.dissect(buffer, index, packet, parent)

  -- Market Segment Id: C
  index, market_segment_id = bme_bmefixedincome_replay_bmegate_v1_6.market_segment_id.dissect(buffer, index, packet, parent)

  -- Security Code: U
  index, security_code = bme_bmefixedincome_replay_bmegate_v1_6.security_code.dissect(buffer, index, packet, parent)

  -- Symbol: C
  index, symbol = bme_bmefixedincome_replay_bmegate_v1_6.symbol.dissect(buffer, index, packet, parent)

  -- Symbol Isin: C
  index, symbol_isin = bme_bmefixedincome_replay_bmegate_v1_6.symbol_isin.dissect(buffer, index, packet, parent)

  -- Fisn: C
  index, fisn = bme_bmefixedincome_replay_bmegate_v1_6.fisn.dissect(buffer, index, packet, parent)

  -- Issuer Lei: C
  index, issuer_lei = bme_bmefixedincome_replay_bmegate_v1_6.issuer_lei.dissect(buffer, index, packet, parent)

  -- Security Group: C
  index, security_group = bme_bmefixedincome_replay_bmegate_v1_6.security_group.dissect(buffer, index, packet, parent)

  -- Cfi Code: C
  index, cfi_code = bme_bmefixedincome_replay_bmegate_v1_6.cfi_code.dissect(buffer, index, packet, parent)

  -- Security Type: C
  index, security_type = bme_bmefixedincome_replay_bmegate_v1_6.security_type.dissect(buffer, index, packet, parent)

  -- Maturity Date: D
  index, maturity_date = bme_bmefixedincome_replay_bmegate_v1_6.maturity_date.dissect(buffer, index, packet, parent)

  -- Issue Date: D
  index, issue_date = bme_bmefixedincome_replay_bmegate_v1_6.issue_date.dissect(buffer, index, packet, parent)

  -- Contract Multiplier: A
  index, contract_multiplier = bme_bmefixedincome_replay_bmegate_v1_6.contract_multiplier.dissect(buffer, index, packet, parent)

  -- Li Spre: A
  index, li_spre = bme_bmefixedincome_replay_bmegate_v1_6.li_spre.dissect(buffer, index, packet, parent)

  -- Sst Ipre: A
  index, sst_ipre = bme_bmefixedincome_replay_bmegate_v1_6.sst_ipre.dissect(buffer, index, packet, parent)

  -- Li Spost: A
  index, li_spost = bme_bmefixedincome_replay_bmegate_v1_6.li_spost.dissect(buffer, index, packet, parent)

  -- Sst Ipost: A
  index, sst_ipost = bme_bmefixedincome_replay_bmegate_v1_6.sst_ipost.dissect(buffer, index, packet, parent)

  -- Liquid Instrument: F
  index, liquid_instrument = bme_bmefixedincome_replay_bmegate_v1_6.liquid_instrument.dissect(buffer, index, packet, parent)

  -- Admission Requested By Issuer: F
  index, admission_requested_by_issuer = bme_bmefixedincome_replay_bmegate_v1_6.admission_requested_by_issuer.dissect(buffer, index, packet, parent)

  -- Min Trade Vol: Q
  index, min_trade_vol = bme_bmefixedincome_replay_bmegate_v1_6.min_trade_vol.dissect(buffer, index, packet, parent)

  -- Round Lot: Q
  index, round_lot = bme_bmefixedincome_replay_bmegate_v1_6.round_lot.dissect(buffer, index, packet, parent)

  -- Currency: C
  index, currency = bme_bmefixedincome_replay_bmegate_v1_6.currency.dissect(buffer, index, packet, parent)

  -- Modality Mask B 4: B
  index, modality_mask_b_4 = bme_bmefixedincome_replay_bmegate_v1_6.modality_mask_b_4.dissect(buffer, index, packet, parent)

  -- Security Description: C
  index, security_description = bme_bmefixedincome_replay_bmegate_v1_6.security_description.dissect(buffer, index, packet, parent)

  -- Trading Obligation: F
  index, trading_obligation = bme_bmefixedincome_replay_bmegate_v1_6.trading_obligation.dissect(buffer, index, packet, parent)

  -- Security Name: C
  index, security_name = bme_bmefixedincome_replay_bmegate_v1_6.security_name.dissect(buffer, index, packet, parent)

  -- Security Status: C
  index, security_status = bme_bmefixedincome_replay_bmegate_v1_6.security_status.dissect(buffer, index, packet, parent)

  -- Coupon Payment Date: D
  index, coupon_payment_date = bme_bmefixedincome_replay_bmegate_v1_6.coupon_payment_date.dissect(buffer, index, packet, parent)

  -- Min Price Increment: P
  index, min_price_increment = bme_bmefixedincome_replay_bmegate_v1_6.min_price_increment.dissect(buffer, index, packet, parent)

  -- Number Of Decimals: U
  index, number_of_decimals = bme_bmefixedincome_replay_bmegate_v1_6.number_of_decimals.dissect(buffer, index, packet, parent)

  -- Order Number Of Decimals: U
  index, order_number_of_decimals = bme_bmefixedincome_replay_bmegate_v1_6.order_number_of_decimals.dissect(buffer, index, packet, parent)

  -- Coupon Rate: R
  index, coupon_rate = bme_bmefixedincome_replay_bmegate_v1_6.coupon_rate.dissect(buffer, index, packet, parent)

  -- Issuer: C
  index, issuer = bme_bmefixedincome_replay_bmegate_v1_6.issuer.dissect(buffer, index, packet, parent)

  -- Trading Scope B 1: B
  index, trading_scope_b_1 = bme_bmefixedincome_replay_bmegate_v1_6.trading_scope_b_1.dissect(buffer, index, packet, parent)

  -- First Trading Date: D
  index, first_trading_date = bme_bmefixedincome_replay_bmegate_v1_6.first_trading_date.dissect(buffer, index, packet, parent)

  -- Settlement System: C
  index, settlement_system = bme_bmefixedincome_replay_bmegate_v1_6.settlement_system.dissect(buffer, index, packet, parent)

  -- Maturity: P
  index, maturity = bme_bmefixedincome_replay_bmegate_v1_6.maturity.dissect(buffer, index, packet, parent)

  -- Coupon Periodicity: U
  index, coupon_periodicity = bme_bmefixedincome_replay_bmegate_v1_6.coupon_periodicity.dissect(buffer, index, packet, parent)

  -- Benchmark: F
  index, benchmark = bme_bmefixedincome_replay_bmegate_v1_6.benchmark.dissect(buffer, index, packet, parent)

  -- Strippable: F
  index, strippable = bme_bmefixedincome_replay_bmegate_v1_6.strippable.dissect(buffer, index, packet, parent)

  -- Volume Issued: A
  index, volume_issued = bme_bmefixedincome_replay_bmegate_v1_6.volume_issued.dissect(buffer, index, packet, parent)

  -- Alive Volume: A
  index, alive_volume = bme_bmefixedincome_replay_bmegate_v1_6.alive_volume.dissect(buffer, index, packet, parent)

  -- Coupon Type: C
  index, coupon_type = bme_bmefixedincome_replay_bmegate_v1_6.coupon_type.dissect(buffer, index, packet, parent)

  -- Coupon Quotation: F
  index, coupon_quotation = bme_bmefixedincome_replay_bmegate_v1_6.coupon_quotation.dissect(buffer, index, packet, parent)

  -- Accrued Interest Calculation Procedure: C
  index, accrued_interest_calculation_procedure = bme_bmefixedincome_replay_bmegate_v1_6.accrued_interest_calculation_procedure.dissect(buffer, index, packet, parent)

  -- Next Redemption Date: D
  index, next_redemption_date = bme_bmefixedincome_replay_bmegate_v1_6.next_redemption_date.dissect(buffer, index, packet, parent)

  -- Type Of Redemption: C
  index, type_of_redemption = bme_bmefixedincome_replay_bmegate_v1_6.type_of_redemption.dissect(buffer, index, packet, parent)

  -- Facial: R
  index, facial = bme_bmefixedincome_replay_bmegate_v1_6.facial.dissect(buffer, index, packet, parent)

  -- Calculation Method: C
  index, calculation_method = bme_bmefixedincome_replay_bmegate_v1_6.calculation_method.dissect(buffer, index, packet, parent)

  -- Date Last Coupon Was Paid: D
  index, date_last_coupon_was_paid = bme_bmefixedincome_replay_bmegate_v1_6.date_last_coupon_was_paid.dissect(buffer, index, packet, parent)

  -- Bond Seniority: C
  index, bond_seniority = bme_bmefixedincome_replay_bmegate_v1_6.bond_seniority.dissect(buffer, index, packet, parent)

  -- Interest Accrual Date: D
  index, interest_accrual_date = bme_bmefixedincome_replay_bmegate_v1_6.interest_accrual_date.dissect(buffer, index, packet, parent)

  -- Start Date: D
  index, start_date = bme_bmefixedincome_replay_bmegate_v1_6.start_date.dissect(buffer, index, packet, parent)

  -- Price Type: C
  index, price_type = bme_bmefixedincome_replay_bmegate_v1_6.price_type.dissect(buffer, index, packet, parent)

  -- Spread To Index: R
  index, spread_to_index = bme_bmefixedincome_replay_bmegate_v1_6.spread_to_index.dissect(buffer, index, packet, parent)

  -- Benchmark Curve Points Units: C
  index, benchmark_curve_points_units = bme_bmefixedincome_replay_bmegate_v1_6.benchmark_curve_points_units.dissect(buffer, index, packet, parent)

  -- Benchmark Curve Points Value: U
  index, benchmark_curve_points_value = bme_bmefixedincome_replay_bmegate_v1_6.benchmark_curve_points_value.dissect(buffer, index, packet, parent)

  -- Benchmark Security Id: C
  index, benchmark_security_id = bme_bmefixedincome_replay_bmegate_v1_6.benchmark_security_id.dissect(buffer, index, packet, parent)

  -- Accrued Interest Rate R 8: R
  index, accrued_interest_rate_r_8 = bme_bmefixedincome_replay_bmegate_v1_6.accrued_interest_rate_r_8.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Security List Update Report Message
bme_bmefixedincome_replay_bmegate_v1_6.security_list_update_report_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.security_list_update_report_message, buffer(offset, 0))
    local index = bme_bmefixedincome_replay_bmegate_v1_6.security_list_update_report_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bme_bmefixedincome_replay_bmegate_v1_6.security_list_update_report_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bme_bmefixedincome_replay_bmegate_v1_6.security_list_update_report_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Security List Message: Message sent by the server to provide the definition of one security. It
-- shares the same layout as the Security List Update Report message, but with a different Message
-- Type

bme_bmefixedincome_replay_bmegate_v1_6.security_list_message = {}

-- Size: Security List Message
bme_bmefixedincome_replay_bmegate_v1_6.security_list_message.size =
  bme_bmefixedincome_replay_bmegate_v1_6.sequence_number.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.market_id.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.market_segment_id.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.security_code.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.symbol.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.symbol_isin.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.fisn.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.issuer_lei.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.security_group.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.cfi_code.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.security_type.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.maturity_date.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.issue_date.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.contract_multiplier.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.li_spre.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.sst_ipre.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.li_spost.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.sst_ipost.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.liquid_instrument.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.admission_requested_by_issuer.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.min_trade_vol.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.round_lot.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.currency.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.modality_mask_b_4.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.security_description.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.trading_obligation.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.security_name.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.security_status.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.coupon_payment_date.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.min_price_increment.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.number_of_decimals.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.order_number_of_decimals.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.coupon_rate.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.issuer.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.trading_scope_b_1.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.first_trading_date.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.settlement_system.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.maturity.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.coupon_periodicity.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.benchmark.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.strippable.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.volume_issued.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.alive_volume.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.coupon_type.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.coupon_quotation.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.accrued_interest_calculation_procedure.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.next_redemption_date.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.type_of_redemption.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.facial.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.calculation_method.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.date_last_coupon_was_paid.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.bond_seniority.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.interest_accrual_date.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.start_date.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.price_type.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.spread_to_index.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.benchmark_curve_points_units.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.benchmark_curve_points_value.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.benchmark_security_id.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.accrued_interest_rate_r_8.size

-- Display: Security List Message
bme_bmefixedincome_replay_bmegate_v1_6.security_list_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security List Message
bme_bmefixedincome_replay_bmegate_v1_6.security_list_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number: U
  index, sequence_number = bme_bmefixedincome_replay_bmegate_v1_6.sequence_number.dissect(buffer, index, packet, parent)

  -- Market Id: C
  index, market_id = bme_bmefixedincome_replay_bmegate_v1_6.market_id.dissect(buffer, index, packet, parent)

  -- Market Segment Id: C
  index, market_segment_id = bme_bmefixedincome_replay_bmegate_v1_6.market_segment_id.dissect(buffer, index, packet, parent)

  -- Security Code: U
  index, security_code = bme_bmefixedincome_replay_bmegate_v1_6.security_code.dissect(buffer, index, packet, parent)

  -- Symbol: C
  index, symbol = bme_bmefixedincome_replay_bmegate_v1_6.symbol.dissect(buffer, index, packet, parent)

  -- Symbol Isin: C
  index, symbol_isin = bme_bmefixedincome_replay_bmegate_v1_6.symbol_isin.dissect(buffer, index, packet, parent)

  -- Fisn: C
  index, fisn = bme_bmefixedincome_replay_bmegate_v1_6.fisn.dissect(buffer, index, packet, parent)

  -- Issuer Lei: C
  index, issuer_lei = bme_bmefixedincome_replay_bmegate_v1_6.issuer_lei.dissect(buffer, index, packet, parent)

  -- Security Group: C
  index, security_group = bme_bmefixedincome_replay_bmegate_v1_6.security_group.dissect(buffer, index, packet, parent)

  -- Cfi Code: C
  index, cfi_code = bme_bmefixedincome_replay_bmegate_v1_6.cfi_code.dissect(buffer, index, packet, parent)

  -- Security Type: C
  index, security_type = bme_bmefixedincome_replay_bmegate_v1_6.security_type.dissect(buffer, index, packet, parent)

  -- Maturity Date: D
  index, maturity_date = bme_bmefixedincome_replay_bmegate_v1_6.maturity_date.dissect(buffer, index, packet, parent)

  -- Issue Date: D
  index, issue_date = bme_bmefixedincome_replay_bmegate_v1_6.issue_date.dissect(buffer, index, packet, parent)

  -- Contract Multiplier: A
  index, contract_multiplier = bme_bmefixedincome_replay_bmegate_v1_6.contract_multiplier.dissect(buffer, index, packet, parent)

  -- Li Spre: A
  index, li_spre = bme_bmefixedincome_replay_bmegate_v1_6.li_spre.dissect(buffer, index, packet, parent)

  -- Sst Ipre: A
  index, sst_ipre = bme_bmefixedincome_replay_bmegate_v1_6.sst_ipre.dissect(buffer, index, packet, parent)

  -- Li Spost: A
  index, li_spost = bme_bmefixedincome_replay_bmegate_v1_6.li_spost.dissect(buffer, index, packet, parent)

  -- Sst Ipost: A
  index, sst_ipost = bme_bmefixedincome_replay_bmegate_v1_6.sst_ipost.dissect(buffer, index, packet, parent)

  -- Liquid Instrument: F
  index, liquid_instrument = bme_bmefixedincome_replay_bmegate_v1_6.liquid_instrument.dissect(buffer, index, packet, parent)

  -- Admission Requested By Issuer: F
  index, admission_requested_by_issuer = bme_bmefixedincome_replay_bmegate_v1_6.admission_requested_by_issuer.dissect(buffer, index, packet, parent)

  -- Min Trade Vol: Q
  index, min_trade_vol = bme_bmefixedincome_replay_bmegate_v1_6.min_trade_vol.dissect(buffer, index, packet, parent)

  -- Round Lot: Q
  index, round_lot = bme_bmefixedincome_replay_bmegate_v1_6.round_lot.dissect(buffer, index, packet, parent)

  -- Currency: C
  index, currency = bme_bmefixedincome_replay_bmegate_v1_6.currency.dissect(buffer, index, packet, parent)

  -- Modality Mask B 4: B
  index, modality_mask_b_4 = bme_bmefixedincome_replay_bmegate_v1_6.modality_mask_b_4.dissect(buffer, index, packet, parent)

  -- Security Description: C
  index, security_description = bme_bmefixedincome_replay_bmegate_v1_6.security_description.dissect(buffer, index, packet, parent)

  -- Trading Obligation: F
  index, trading_obligation = bme_bmefixedincome_replay_bmegate_v1_6.trading_obligation.dissect(buffer, index, packet, parent)

  -- Security Name: C
  index, security_name = bme_bmefixedincome_replay_bmegate_v1_6.security_name.dissect(buffer, index, packet, parent)

  -- Security Status: C
  index, security_status = bme_bmefixedincome_replay_bmegate_v1_6.security_status.dissect(buffer, index, packet, parent)

  -- Coupon Payment Date: D
  index, coupon_payment_date = bme_bmefixedincome_replay_bmegate_v1_6.coupon_payment_date.dissect(buffer, index, packet, parent)

  -- Min Price Increment: P
  index, min_price_increment = bme_bmefixedincome_replay_bmegate_v1_6.min_price_increment.dissect(buffer, index, packet, parent)

  -- Number Of Decimals: U
  index, number_of_decimals = bme_bmefixedincome_replay_bmegate_v1_6.number_of_decimals.dissect(buffer, index, packet, parent)

  -- Order Number Of Decimals: U
  index, order_number_of_decimals = bme_bmefixedincome_replay_bmegate_v1_6.order_number_of_decimals.dissect(buffer, index, packet, parent)

  -- Coupon Rate: R
  index, coupon_rate = bme_bmefixedincome_replay_bmegate_v1_6.coupon_rate.dissect(buffer, index, packet, parent)

  -- Issuer: C
  index, issuer = bme_bmefixedincome_replay_bmegate_v1_6.issuer.dissect(buffer, index, packet, parent)

  -- Trading Scope B 1: B
  index, trading_scope_b_1 = bme_bmefixedincome_replay_bmegate_v1_6.trading_scope_b_1.dissect(buffer, index, packet, parent)

  -- First Trading Date: D
  index, first_trading_date = bme_bmefixedincome_replay_bmegate_v1_6.first_trading_date.dissect(buffer, index, packet, parent)

  -- Settlement System: C
  index, settlement_system = bme_bmefixedincome_replay_bmegate_v1_6.settlement_system.dissect(buffer, index, packet, parent)

  -- Maturity: P
  index, maturity = bme_bmefixedincome_replay_bmegate_v1_6.maturity.dissect(buffer, index, packet, parent)

  -- Coupon Periodicity: U
  index, coupon_periodicity = bme_bmefixedincome_replay_bmegate_v1_6.coupon_periodicity.dissect(buffer, index, packet, parent)

  -- Benchmark: F
  index, benchmark = bme_bmefixedincome_replay_bmegate_v1_6.benchmark.dissect(buffer, index, packet, parent)

  -- Strippable: F
  index, strippable = bme_bmefixedincome_replay_bmegate_v1_6.strippable.dissect(buffer, index, packet, parent)

  -- Volume Issued: A
  index, volume_issued = bme_bmefixedincome_replay_bmegate_v1_6.volume_issued.dissect(buffer, index, packet, parent)

  -- Alive Volume: A
  index, alive_volume = bme_bmefixedincome_replay_bmegate_v1_6.alive_volume.dissect(buffer, index, packet, parent)

  -- Coupon Type: C
  index, coupon_type = bme_bmefixedincome_replay_bmegate_v1_6.coupon_type.dissect(buffer, index, packet, parent)

  -- Coupon Quotation: F
  index, coupon_quotation = bme_bmefixedincome_replay_bmegate_v1_6.coupon_quotation.dissect(buffer, index, packet, parent)

  -- Accrued Interest Calculation Procedure: C
  index, accrued_interest_calculation_procedure = bme_bmefixedincome_replay_bmegate_v1_6.accrued_interest_calculation_procedure.dissect(buffer, index, packet, parent)

  -- Next Redemption Date: D
  index, next_redemption_date = bme_bmefixedincome_replay_bmegate_v1_6.next_redemption_date.dissect(buffer, index, packet, parent)

  -- Type Of Redemption: C
  index, type_of_redemption = bme_bmefixedincome_replay_bmegate_v1_6.type_of_redemption.dissect(buffer, index, packet, parent)

  -- Facial: R
  index, facial = bme_bmefixedincome_replay_bmegate_v1_6.facial.dissect(buffer, index, packet, parent)

  -- Calculation Method: C
  index, calculation_method = bme_bmefixedincome_replay_bmegate_v1_6.calculation_method.dissect(buffer, index, packet, parent)

  -- Date Last Coupon Was Paid: D
  index, date_last_coupon_was_paid = bme_bmefixedincome_replay_bmegate_v1_6.date_last_coupon_was_paid.dissect(buffer, index, packet, parent)

  -- Bond Seniority: C
  index, bond_seniority = bme_bmefixedincome_replay_bmegate_v1_6.bond_seniority.dissect(buffer, index, packet, parent)

  -- Interest Accrual Date: D
  index, interest_accrual_date = bme_bmefixedincome_replay_bmegate_v1_6.interest_accrual_date.dissect(buffer, index, packet, parent)

  -- Start Date: D
  index, start_date = bme_bmefixedincome_replay_bmegate_v1_6.start_date.dissect(buffer, index, packet, parent)

  -- Price Type: C
  index, price_type = bme_bmefixedincome_replay_bmegate_v1_6.price_type.dissect(buffer, index, packet, parent)

  -- Spread To Index: R
  index, spread_to_index = bme_bmefixedincome_replay_bmegate_v1_6.spread_to_index.dissect(buffer, index, packet, parent)

  -- Benchmark Curve Points Units: C
  index, benchmark_curve_points_units = bme_bmefixedincome_replay_bmegate_v1_6.benchmark_curve_points_units.dissect(buffer, index, packet, parent)

  -- Benchmark Curve Points Value: U
  index, benchmark_curve_points_value = bme_bmefixedincome_replay_bmegate_v1_6.benchmark_curve_points_value.dissect(buffer, index, packet, parent)

  -- Benchmark Security Id: C
  index, benchmark_security_id = bme_bmefixedincome_replay_bmegate_v1_6.benchmark_security_id.dissect(buffer, index, packet, parent)

  -- Accrued Interest Rate R 8: R
  index, accrued_interest_rate_r_8 = bme_bmefixedincome_replay_bmegate_v1_6.accrued_interest_rate_r_8.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Security List Message
bme_bmefixedincome_replay_bmegate_v1_6.security_list_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.security_list_message, buffer(offset, 0))
    local index = bme_bmefixedincome_replay_bmegate_v1_6.security_list_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bme_bmefixedincome_replay_bmegate_v1_6.security_list_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bme_bmefixedincome_replay_bmegate_v1_6.security_list_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Statistics Repeating Group: Repeating group of the Statistics message, one entry per data value,
-- DataCount entries

bme_bmefixedincome_replay_bmegate_v1_6.statistics_repeating_group = {}

-- Size: Statistics Repeating Group
bme_bmefixedincome_replay_bmegate_v1_6.statistics_repeating_group.size =
  bme_bmefixedincome_replay_bmegate_v1_6.data_code.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.data_value.size

-- Display: Statistics Repeating Group
bme_bmefixedincome_replay_bmegate_v1_6.statistics_repeating_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Statistics Repeating Group
bme_bmefixedincome_replay_bmegate_v1_6.statistics_repeating_group.fields = function(buffer, offset, packet, parent, statistics_repeating_group_index)
  local index = offset

  -- Implicit Statistics Repeating Group Index
  if statistics_repeating_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.statistics_repeating_group_index, statistics_repeating_group_index)
    tree.set_generated(iteration)
  end

  -- Data Code: C
  index, data_code = bme_bmefixedincome_replay_bmegate_v1_6.data_code.dissect(buffer, index, packet, parent)

  -- Data Value: 8 Byte Signed Fixed Width Integer
  index, data_value = bme_bmefixedincome_replay_bmegate_v1_6.data_value.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Statistics Repeating Group
bme_bmefixedincome_replay_bmegate_v1_6.statistics_repeating_group.dissect = function(buffer, offset, packet, parent, statistics_repeating_group_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.statistics_repeating_group, buffer(offset, 0))
    local index = bme_bmefixedincome_replay_bmegate_v1_6.statistics_repeating_group.fields(buffer, offset, packet, parent, statistics_repeating_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bme_bmefixedincome_replay_bmegate_v1_6.statistics_repeating_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bme_bmefixedincome_replay_bmegate_v1_6.statistics_repeating_group.fields(buffer, offset, packet, parent, statistics_repeating_group_index)
  end
end

-- ***********************************************************************
-- Statistics Message: Message sent by the server to inform about closing prices and other
-- statistics

bme_bmefixedincome_replay_bmegate_v1_6.statistics_message = {}

-- Calculate size of: Statistics Message
bme_bmefixedincome_replay_bmegate_v1_6.statistics_message.size = function(buffer, offset)
  local index = 0

  index = index + bme_bmefixedincome_replay_bmegate_v1_6.sequence_number.size

  index = index + bme_bmefixedincome_replay_bmegate_v1_6.security_code.size

  index = index + bme_bmefixedincome_replay_bmegate_v1_6.transaction_date_and_time.size

  index = index + bme_bmefixedincome_replay_bmegate_v1_6.data_count.size

  -- Calculate field size from count
  local statistics_repeating_group_count = buffer(offset + index - 1, 1):uint()
  index = index + statistics_repeating_group_count * 9

  return index
end

-- Display: Statistics Message
bme_bmefixedincome_replay_bmegate_v1_6.statistics_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Statistics Message
bme_bmefixedincome_replay_bmegate_v1_6.statistics_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number: U
  index, sequence_number = bme_bmefixedincome_replay_bmegate_v1_6.sequence_number.dissect(buffer, index, packet, parent)

  -- Security Code: U
  index, security_code = bme_bmefixedincome_replay_bmegate_v1_6.security_code.dissect(buffer, index, packet, parent)

  -- Transaction Date And Time: T
  index, transaction_date_and_time = bme_bmefixedincome_replay_bmegate_v1_6.transaction_date_and_time.dissect(buffer, index, packet, parent)

  -- Data Count: U
  index, data_count = bme_bmefixedincome_replay_bmegate_v1_6.data_count.dissect(buffer, index, packet, parent)

  -- Repeating: Statistics Repeating Group
  for statistics_repeating_group_index = 1, data_count do
    index, statistics_repeating_group = bme_bmefixedincome_replay_bmegate_v1_6.statistics_repeating_group.dissect(buffer, index, packet, parent, statistics_repeating_group_index)
  end

  return index
end

-- Dissect: Statistics Message
bme_bmefixedincome_replay_bmegate_v1_6.statistics_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.statistics_message, buffer(offset, 0))
    local index = bme_bmefixedincome_replay_bmegate_v1_6.statistics_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bme_bmefixedincome_replay_bmegate_v1_6.statistics_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bme_bmefixedincome_replay_bmegate_v1_6.statistics_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Security List Cancellation Report Message: Message sent by the server for cancelling previously
-- defined securities

bme_bmefixedincome_replay_bmegate_v1_6.security_list_cancellation_report_message = {}

-- Size: Security List Cancellation Report Message
bme_bmefixedincome_replay_bmegate_v1_6.security_list_cancellation_report_message.size =
  bme_bmefixedincome_replay_bmegate_v1_6.sequence_number.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.market_id.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.market_segment_id.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.security_code.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.symbol.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.symbol_isin.size

-- Display: Security List Cancellation Report Message
bme_bmefixedincome_replay_bmegate_v1_6.security_list_cancellation_report_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security List Cancellation Report Message
bme_bmefixedincome_replay_bmegate_v1_6.security_list_cancellation_report_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number: U
  index, sequence_number = bme_bmefixedincome_replay_bmegate_v1_6.sequence_number.dissect(buffer, index, packet, parent)

  -- Market Id: C
  index, market_id = bme_bmefixedincome_replay_bmegate_v1_6.market_id.dissect(buffer, index, packet, parent)

  -- Market Segment Id: C
  index, market_segment_id = bme_bmefixedincome_replay_bmegate_v1_6.market_segment_id.dissect(buffer, index, packet, parent)

  -- Security Code: U
  index, security_code = bme_bmefixedincome_replay_bmegate_v1_6.security_code.dissect(buffer, index, packet, parent)

  -- Symbol: C
  index, symbol = bme_bmefixedincome_replay_bmegate_v1_6.symbol.dissect(buffer, index, packet, parent)

  -- Symbol Isin: C
  index, symbol_isin = bme_bmefixedincome_replay_bmegate_v1_6.symbol_isin.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Security List Cancellation Report Message
bme_bmefixedincome_replay_bmegate_v1_6.security_list_cancellation_report_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.security_list_cancellation_report_message, buffer(offset, 0))
    local index = bme_bmefixedincome_replay_bmegate_v1_6.security_list_cancellation_report_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bme_bmefixedincome_replay_bmegate_v1_6.security_list_cancellation_report_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bme_bmefixedincome_replay_bmegate_v1_6.security_list_cancellation_report_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- News Message: Used by the Server to communicate a Market Surveillance or system-wide text message

bme_bmefixedincome_replay_bmegate_v1_6.news_message = {}

-- Size: News Message
bme_bmefixedincome_replay_bmegate_v1_6.news_message.size =
  bme_bmefixedincome_replay_bmegate_v1_6.sequence_number.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.news_text.size

-- Display: News Message
bme_bmefixedincome_replay_bmegate_v1_6.news_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: News Message
bme_bmefixedincome_replay_bmegate_v1_6.news_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number: U
  index, sequence_number = bme_bmefixedincome_replay_bmegate_v1_6.sequence_number.dissect(buffer, index, packet, parent)

  -- News Text: C
  index, news_text = bme_bmefixedincome_replay_bmegate_v1_6.news_text.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: News Message
bme_bmefixedincome_replay_bmegate_v1_6.news_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.news_message, buffer(offset, 0))
    local index = bme_bmefixedincome_replay_bmegate_v1_6.news_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bme_bmefixedincome_replay_bmegate_v1_6.news_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bme_bmefixedincome_replay_bmegate_v1_6.news_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trading Session Status Message: Sent by the server to inform about the session status in each
-- Trading Mode

bme_bmefixedincome_replay_bmegate_v1_6.trading_session_status_message = {}

-- Size: Trading Session Status Message
bme_bmefixedincome_replay_bmegate_v1_6.trading_session_status_message.size =
  bme_bmefixedincome_replay_bmegate_v1_6.sequence_number.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.trading_session_id.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.trading_session_sub_id.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.trad_ses_status.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.transaction_date_and_time.size

-- Display: Trading Session Status Message
bme_bmefixedincome_replay_bmegate_v1_6.trading_session_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trading Session Status Message
bme_bmefixedincome_replay_bmegate_v1_6.trading_session_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number: U
  index, sequence_number = bme_bmefixedincome_replay_bmegate_v1_6.sequence_number.dissect(buffer, index, packet, parent)

  -- Trading Session Id: U
  index, trading_session_id = bme_bmefixedincome_replay_bmegate_v1_6.trading_session_id.dissect(buffer, index, packet, parent)

  -- Trading Session Sub Id: U
  index, trading_session_sub_id = bme_bmefixedincome_replay_bmegate_v1_6.trading_session_sub_id.dissect(buffer, index, packet, parent)

  -- Trad Ses Status: U
  index, trad_ses_status = bme_bmefixedincome_replay_bmegate_v1_6.trad_ses_status.dissect(buffer, index, packet, parent)

  -- Transaction Date And Time: T
  index, transaction_date_and_time = bme_bmefixedincome_replay_bmegate_v1_6.transaction_date_and_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trading Session Status Message
bme_bmefixedincome_replay_bmegate_v1_6.trading_session_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.trading_session_status_message, buffer(offset, 0))
    local index = bme_bmefixedincome_replay_bmegate_v1_6.trading_session_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bme_bmefixedincome_replay_bmegate_v1_6.trading_session_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bme_bmefixedincome_replay_bmegate_v1_6.trading_session_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Replay Request Ack Nack Message: Message sent by the Replay Server as an inmediate answer to a
-- Replay Request (Msg Type = 0x09). In this message the sequence number will always be 0

bme_bmefixedincome_replay_bmegate_v1_6.replay_request_ack_nack_message = {}

-- Size: Replay Request Ack Nack Message
bme_bmefixedincome_replay_bmegate_v1_6.replay_request_ack_nack_message.size =
  bme_bmefixedincome_replay_bmegate_v1_6.sequence_number.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.sequence_number_from.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.sequence_number_to.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.request_id.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.status.size

-- Display: Replay Request Ack Nack Message
bme_bmefixedincome_replay_bmegate_v1_6.replay_request_ack_nack_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Replay Request Ack Nack Message
bme_bmefixedincome_replay_bmegate_v1_6.replay_request_ack_nack_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number: U
  index, sequence_number = bme_bmefixedincome_replay_bmegate_v1_6.sequence_number.dissect(buffer, index, packet, parent)

  -- Sequence Number From: U
  index, sequence_number_from = bme_bmefixedincome_replay_bmegate_v1_6.sequence_number_from.dissect(buffer, index, packet, parent)

  -- Sequence Number To: U
  index, sequence_number_to = bme_bmefixedincome_replay_bmegate_v1_6.sequence_number_to.dissect(buffer, index, packet, parent)

  -- Request Id: U
  index, request_id = bme_bmefixedincome_replay_bmegate_v1_6.request_id.dissect(buffer, index, packet, parent)

  -- Status: F
  index, status = bme_bmefixedincome_replay_bmegate_v1_6.status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Replay Request Ack Nack Message
bme_bmefixedincome_replay_bmegate_v1_6.replay_request_ack_nack_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.replay_request_ack_nack_message, buffer(offset, 0))
    local index = bme_bmefixedincome_replay_bmegate_v1_6.replay_request_ack_nack_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bme_bmefixedincome_replay_bmegate_v1_6.replay_request_ack_nack_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bme_bmefixedincome_replay_bmegate_v1_6.replay_request_ack_nack_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Replay Request Message: Message sent by the client application to request the replay of some
-- specific UDP messages through the TCP Replay channel

bme_bmefixedincome_replay_bmegate_v1_6.replay_request_message = {}

-- Size: Replay Request Message
bme_bmefixedincome_replay_bmegate_v1_6.replay_request_message.size =
  bme_bmefixedincome_replay_bmegate_v1_6.sequence_number_from.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.sequence_number_to.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.request_id.size

-- Display: Replay Request Message
bme_bmefixedincome_replay_bmegate_v1_6.replay_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Replay Request Message
bme_bmefixedincome_replay_bmegate_v1_6.replay_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number From: U
  index, sequence_number_from = bme_bmefixedincome_replay_bmegate_v1_6.sequence_number_from.dissect(buffer, index, packet, parent)

  -- Sequence Number To: U
  index, sequence_number_to = bme_bmefixedincome_replay_bmegate_v1_6.sequence_number_to.dissect(buffer, index, packet, parent)

  -- Request Id: U
  index, request_id = bme_bmefixedincome_replay_bmegate_v1_6.request_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Replay Request Message
bme_bmefixedincome_replay_bmegate_v1_6.replay_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.replay_request_message, buffer(offset, 0))
    local index = bme_bmefixedincome_replay_bmegate_v1_6.replay_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bme_bmefixedincome_replay_bmegate_v1_6.replay_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bme_bmefixedincome_replay_bmegate_v1_6.replay_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Reject Message: It may be sent by the server to inform about the rejection of an unsupported or
-- syntactically incorrect message. In the Reject message, the SequenceNumber of the previously
-- received message will be repeated

bme_bmefixedincome_replay_bmegate_v1_6.reject_message = {}

-- Size: Reject Message
bme_bmefixedincome_replay_bmegate_v1_6.reject_message.size =
  bme_bmefixedincome_replay_bmegate_v1_6.sequence_number.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.session_reject_reason.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.text.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.msg_rejected_reference.size

-- Display: Reject Message
bme_bmefixedincome_replay_bmegate_v1_6.reject_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Reject Message
bme_bmefixedincome_replay_bmegate_v1_6.reject_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number: U
  index, sequence_number = bme_bmefixedincome_replay_bmegate_v1_6.sequence_number.dissect(buffer, index, packet, parent)

  -- Session Reject Reason: U
  index, session_reject_reason = bme_bmefixedincome_replay_bmegate_v1_6.session_reject_reason.dissect(buffer, index, packet, parent)

  -- Text: C
  index, text = bme_bmefixedincome_replay_bmegate_v1_6.text.dissect(buffer, index, packet, parent)

  -- Msg Rejected Reference: (raw data)
  index, msg_rejected_reference = bme_bmefixedincome_replay_bmegate_v1_6.msg_rejected_reference.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Reject Message
bme_bmefixedincome_replay_bmegate_v1_6.reject_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.reject_message, buffer(offset, 0))
    local index = bme_bmefixedincome_replay_bmegate_v1_6.reject_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bme_bmefixedincome_replay_bmegate_v1_6.reject_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bme_bmefixedincome_replay_bmegate_v1_6.reject_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Logout Message: The Logout message is used by the client application to request the end of a
-- session

bme_bmefixedincome_replay_bmegate_v1_6.logout_message = {}

-- Display: Logout Message
bme_bmefixedincome_replay_bmegate_v1_6.logout_message.display = function(packet, parent, length)
  return "Logout Message"
end


-- Dissect: Logout Message
bme_bmefixedincome_replay_bmegate_v1_6.logout_message.dissect = function(buffer, offset, packet, parent)
  local display = bme_bmefixedincome_replay_bmegate_v1_6.logout_message.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Logon Message: The Logon message is used to start a session by the client application

bme_bmefixedincome_replay_bmegate_v1_6.logon_message = {}

-- Size: Logon Message
bme_bmefixedincome_replay_bmegate_v1_6.logon_message.size =
  bme_bmefixedincome_replay_bmegate_v1_6.username.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.password.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.software_name.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.expected_sequence_number.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.subscriptions.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.protocol_version.size

-- Display: Logon Message
bme_bmefixedincome_replay_bmegate_v1_6.logon_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Logon Message
bme_bmefixedincome_replay_bmegate_v1_6.logon_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Username: C
  index, username = bme_bmefixedincome_replay_bmegate_v1_6.username.dissect(buffer, index, packet, parent)

  -- Password: C
  index, password = bme_bmefixedincome_replay_bmegate_v1_6.password.dissect(buffer, index, packet, parent)

  -- Software Name: C
  index, software_name = bme_bmefixedincome_replay_bmegate_v1_6.software_name.dissect(buffer, index, packet, parent)

  -- Expected Sequence Number: U
  index, expected_sequence_number = bme_bmefixedincome_replay_bmegate_v1_6.expected_sequence_number.dissect(buffer, index, packet, parent)

  -- Subscriptions: B
  index, subscriptions = bme_bmefixedincome_replay_bmegate_v1_6.subscriptions.dissect(buffer, index, packet, parent)

  -- Protocol Version: C
  index, protocol_version = bme_bmefixedincome_replay_bmegate_v1_6.protocol_version.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Logon Message
bme_bmefixedincome_replay_bmegate_v1_6.logon_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.logon_message, buffer(offset, 0))
    local index = bme_bmefixedincome_replay_bmegate_v1_6.logon_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bme_bmefixedincome_replay_bmegate_v1_6.logon_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bme_bmefixedincome_replay_bmegate_v1_6.logon_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Network Status Message: Message sent by the server with information about the connectivity
-- between the Server and the central systems. In the Network Status message, the SequenceNumber of
-- the previously received message will be repeated

bme_bmefixedincome_replay_bmegate_v1_6.network_status_message = {}

-- Size: Network Status Message
bme_bmefixedincome_replay_bmegate_v1_6.network_status_message.size =
  bme_bmefixedincome_replay_bmegate_v1_6.sequence_number.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.network_status_value.size

-- Display: Network Status Message
bme_bmefixedincome_replay_bmegate_v1_6.network_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Network Status Message
bme_bmefixedincome_replay_bmegate_v1_6.network_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number: U
  index, sequence_number = bme_bmefixedincome_replay_bmegate_v1_6.sequence_number.dissect(buffer, index, packet, parent)

  -- Network Status Value: U
  index, network_status_value = bme_bmefixedincome_replay_bmegate_v1_6.network_status_value.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Network Status Message
bme_bmefixedincome_replay_bmegate_v1_6.network_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.network_status_message, buffer(offset, 0))
    local index = bme_bmefixedincome_replay_bmegate_v1_6.network_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bme_bmefixedincome_replay_bmegate_v1_6.network_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bme_bmefixedincome_replay_bmegate_v1_6.network_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Heartbeat Message: The Heartbeat message is used by the Server to indicate that the communication
-- is active. In the Heartbeat message, the SequenceNumber of the previously received message will
-- be repeated

bme_bmefixedincome_replay_bmegate_v1_6.heartbeat_message = {}

-- Size: Heartbeat Message
bme_bmefixedincome_replay_bmegate_v1_6.heartbeat_message.size =
  bme_bmefixedincome_replay_bmegate_v1_6.sequence_number.size

-- Display: Heartbeat Message
bme_bmefixedincome_replay_bmegate_v1_6.heartbeat_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Heartbeat Message
bme_bmefixedincome_replay_bmegate_v1_6.heartbeat_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number: U
  index, sequence_number = bme_bmefixedincome_replay_bmegate_v1_6.sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Heartbeat Message
bme_bmefixedincome_replay_bmegate_v1_6.heartbeat_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.heartbeat_message, buffer(offset, 0))
    local index = bme_bmefixedincome_replay_bmegate_v1_6.heartbeat_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bme_bmefixedincome_replay_bmegate_v1_6.heartbeat_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bme_bmefixedincome_replay_bmegate_v1_6.heartbeat_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Logout Response Message: The Logout message is used by the Server to notify the end of a session,
-- whether it is solicited or unsolicited. It may also be the answer to a failed logon attempt (see
-- Logon message)

bme_bmefixedincome_replay_bmegate_v1_6.logout_response_message = {}

-- Size: Logout Response Message
bme_bmefixedincome_replay_bmegate_v1_6.logout_response_message.size =
  bme_bmefixedincome_replay_bmegate_v1_6.sequence_number.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.logout_reason.size

-- Display: Logout Response Message
bme_bmefixedincome_replay_bmegate_v1_6.logout_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Logout Response Message
bme_bmefixedincome_replay_bmegate_v1_6.logout_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number: U
  index, sequence_number = bme_bmefixedincome_replay_bmegate_v1_6.sequence_number.dissect(buffer, index, packet, parent)

  -- Logout Reason: U
  index, logout_reason = bme_bmefixedincome_replay_bmegate_v1_6.logout_reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Logout Response Message
bme_bmefixedincome_replay_bmegate_v1_6.logout_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.logout_response_message, buffer(offset, 0))
    local index = bme_bmefixedincome_replay_bmegate_v1_6.logout_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bme_bmefixedincome_replay_bmegate_v1_6.logout_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bme_bmefixedincome_replay_bmegate_v1_6.logout_response_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Logon Response Message: The Logon Response message is used by the Server to accept a new session.
-- In this message the sequence number will always be 0

bme_bmefixedincome_replay_bmegate_v1_6.logon_response_message = {}

-- Size: Logon Response Message
bme_bmefixedincome_replay_bmegate_v1_6.logon_response_message.size =
  bme_bmefixedincome_replay_bmegate_v1_6.sequence_number.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.heart_bt_int.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.protocol_version.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.test_production_ind.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.environment_code.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.session_date.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.expected_sequence_number.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.sequence_number_to.size

-- Display: Logon Response Message
bme_bmefixedincome_replay_bmegate_v1_6.logon_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Logon Response Message
bme_bmefixedincome_replay_bmegate_v1_6.logon_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number: U
  index, sequence_number = bme_bmefixedincome_replay_bmegate_v1_6.sequence_number.dissect(buffer, index, packet, parent)

  -- Heart Bt Int: U
  index, heart_bt_int = bme_bmefixedincome_replay_bmegate_v1_6.heart_bt_int.dissect(buffer, index, packet, parent)

  -- Protocol Version: C
  index, protocol_version = bme_bmefixedincome_replay_bmegate_v1_6.protocol_version.dissect(buffer, index, packet, parent)

  -- Test Production Ind: C
  index, test_production_ind = bme_bmefixedincome_replay_bmegate_v1_6.test_production_ind.dissect(buffer, index, packet, parent)

  -- Environment Code: C
  index, environment_code = bme_bmefixedincome_replay_bmegate_v1_6.environment_code.dissect(buffer, index, packet, parent)

  -- Session Date: D
  index, session_date = bme_bmefixedincome_replay_bmegate_v1_6.session_date.dissect(buffer, index, packet, parent)

  -- Expected Sequence Number: U
  index, expected_sequence_number = bme_bmefixedincome_replay_bmegate_v1_6.expected_sequence_number.dissect(buffer, index, packet, parent)

  -- Sequence Number To: U
  index, sequence_number_to = bme_bmefixedincome_replay_bmegate_v1_6.sequence_number_to.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Logon Response Message
bme_bmefixedincome_replay_bmegate_v1_6.logon_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.logon_response_message, buffer(offset, 0))
    local index = bme_bmefixedincome_replay_bmegate_v1_6.logon_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bme_bmefixedincome_replay_bmegate_v1_6.logon_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bme_bmefixedincome_replay_bmegate_v1_6.logon_response_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

bme_bmefixedincome_replay_bmegate_v1_6.payload = {}

-- Dissect: Payload
bme_bmefixedincome_replay_bmegate_v1_6.payload.dissect = function(buffer, offset, packet, parent, message_type)
  -- Dissect Logon Response Message
  if message_type == 0x08 then
    return bme_bmefixedincome_replay_bmegate_v1_6.logon_response_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Logout Response Message
  if message_type == 0x0B then
    return bme_bmefixedincome_replay_bmegate_v1_6.logout_response_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Heartbeat Message
  if message_type == 0x30 then
    return bme_bmefixedincome_replay_bmegate_v1_6.heartbeat_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Network Status Message
  if message_type == 0x0A then
    return bme_bmefixedincome_replay_bmegate_v1_6.network_status_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Logon Message
  if message_type == 0x41 then
    return bme_bmefixedincome_replay_bmegate_v1_6.logon_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Logout Message
  if message_type == 0x35 then
    return bme_bmefixedincome_replay_bmegate_v1_6.logout_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Reject Message
  if message_type == 0x0D then
    return bme_bmefixedincome_replay_bmegate_v1_6.reject_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Replay Request Message
  if message_type == 0x09 then
    return bme_bmefixedincome_replay_bmegate_v1_6.replay_request_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Replay Request Ack Nack Message
  if message_type == 0x0C then
    return bme_bmefixedincome_replay_bmegate_v1_6.replay_request_ack_nack_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Trading Session Status Message
  if message_type == 0x68 then
    return bme_bmefixedincome_replay_bmegate_v1_6.trading_session_status_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect News Message
  if message_type == 0x42 then
    return bme_bmefixedincome_replay_bmegate_v1_6.news_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Security List Cancellation Report Message
  if message_type == 0x78 then
    return bme_bmefixedincome_replay_bmegate_v1_6.security_list_cancellation_report_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Statistics Message
  if message_type == 0x84 then
    return bme_bmefixedincome_replay_bmegate_v1_6.statistics_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Security List Message
  if message_type == 0x79 then
    return bme_bmefixedincome_replay_bmegate_v1_6.security_list_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Security List Update Report Message
  if message_type == 0x80 then
    return bme_bmefixedincome_replay_bmegate_v1_6.security_list_update_report_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Security Status Message
  if message_type == 0x66 then
    return bme_bmefixedincome_replay_bmegate_v1_6.security_status_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Order Book Clear Message
  if message_type == 0x81 then
    return bme_bmefixedincome_replay_bmegate_v1_6.order_book_clear_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Order Market Pre Transparency Information Message
  if message_type == 0x03 then
    return bme_bmefixedincome_replay_bmegate_v1_6.order_market_pre_transparency_information_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Quote Market Pre Transparency Information Message
  if message_type == 0x07 then
    return bme_bmefixedincome_replay_bmegate_v1_6.quote_market_pre_transparency_information_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Order Cancellation Market Member Message
  if message_type == 0x01 then
    return bme_bmefixedincome_replay_bmegate_v1_6.order_cancellation_market_member_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Quote Cancellation Market Member Message
  if message_type == 0x05 then
    return bme_bmefixedincome_replay_bmegate_v1_6.quote_cancellation_market_member_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Trade Market Post Transparency Information Top Of Book Message
  if message_type == 0x10 then
    return bme_bmefixedincome_replay_bmegate_v1_6.trade_market_post_transparency_information_top_of_book_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Trade Trade Amendment Or Cancellation Message
  if message_type == 0x18 then
    return bme_bmefixedincome_replay_bmegate_v1_6.trade_trade_amendment_or_cancellation_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Trade Market Post Transparency Information Full Depth Message
  if message_type == 0x11 then
    return bme_bmefixedincome_replay_bmegate_v1_6.trade_market_post_transparency_information_full_depth_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Indication Of Interest Message
  if message_type == 0x36 then
    return bme_bmefixedincome_replay_bmegate_v1_6.indication_of_interest_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Rfq Market Pre Transparency Information Message
  if message_type == 0x85 then
    return bme_bmefixedincome_replay_bmegate_v1_6.rfq_market_pre_transparency_information_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Top Of Book Message
  if message_type == 0x82 then
    return bme_bmefixedincome_replay_bmegate_v1_6.top_of_book_message.dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header: What every message carries, in either direction: its length and its type. Section
-- 2.1 gives a published message a third field, the sequence number that lets a listener continue an
-- interrupted session without gaps and without repeated messages, and the message tables state it
-- as the message's own first field - which is where it is declared, since a client's Logon, Replay
-- Request and Logout do not carry one

bme_bmefixedincome_replay_bmegate_v1_6.message_header = {}

-- Size: Message Header
bme_bmefixedincome_replay_bmegate_v1_6.message_header.size =
  bme_bmefixedincome_replay_bmegate_v1_6.message_size.size + 
  bme_bmefixedincome_replay_bmegate_v1_6.message_type.size

-- Display: Message Header
bme_bmefixedincome_replay_bmegate_v1_6.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
bme_bmefixedincome_replay_bmegate_v1_6.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Size: U
  index, message_size = bme_bmefixedincome_replay_bmegate_v1_6.message_size.dissect(buffer, index, packet, parent)

  -- Message Type: U
  index, message_type = bme_bmefixedincome_replay_bmegate_v1_6.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
bme_bmefixedincome_replay_bmegate_v1_6.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.message_header, buffer(offset, 0))
    local index = bme_bmefixedincome_replay_bmegate_v1_6.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bme_bmefixedincome_replay_bmegate_v1_6.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bme_bmefixedincome_replay_bmegate_v1_6.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message: Bme BmeGate Message

bme_bmefixedincome_replay_bmegate_v1_6.message = {}

-- Display: Message
bme_bmefixedincome_replay_bmegate_v1_6.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
bme_bmefixedincome_replay_bmegate_v1_6.message.fields = function(buffer, offset, packet, parent, size_of_message)
  local index = offset

  -- Message Header: Struct of 2 fields
  index, message_header = bme_bmefixedincome_replay_bmegate_v1_6.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 1, 1):uint()

  -- Payload: Runtime Type with 27 branches
  index = bme_bmefixedincome_replay_bmegate_v1_6.payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message
bme_bmefixedincome_replay_bmegate_v1_6.message.dissect = function(buffer, offset, packet, parent, size_of_message)
  local index = offset + size_of_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.fields.message, buffer(offset, 0))
    local decoded, failure = pcall(bme_bmefixedincome_replay_bmegate_v1_6.message.fields, bounded, offset, packet, parent, size_of_message)
    if not decoded then
      undecoded(failure, parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_bme_bmefixedincome_replay_bmegate_v1_6.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end
    tree.set_len(parent, size_of_message)
    local display = bme_bmefixedincome_replay_bmegate_v1_6.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(bme_bmefixedincome_replay_bmegate_v1_6.message.fields, bounded, offset, packet, parent, size_of_message)
    if not decoded then
      undecoded(failure, parent, omi_bme_bmefixedincome_replay_bmegate_v1_6.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_bme_bmefixedincome_replay_bmegate_v1_6.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end

    return index
  end
end

-- ***********************************************************************
-- Packet: A Bme binary feed carries no packet header of its own: section 2.1 states that every feed
-- is a series of sequenced messages, each stating its own length, so a segment holds whole messages
-- to its end

bme_bmefixedincome_replay_bmegate_v1_6.packet = {}

-- Verify required size of Tcp packet
bme_bmefixedincome_replay_bmegate_v1_6.packet.requiredsize = function(buffer)
  return buffer:len() >= bme_bmefixedincome_replay_bmegate_v1_6.message_header.size
end

-- Dissect Packet
bme_bmefixedincome_replay_bmegate_v1_6.packet.dissect = function(buffer, packet, parent)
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
      parent:add_proto_expert_info(omi_bme_bmefixedincome_replay_bmegate_v1_6.experts.undecoded, "Message Size runs past the end of the payload")
      break
    end

    -- Dependency element: Message Size
    local message_size = buffer(index, 2):le_uint()

    -- Stop where the size cannot hold what it is read from
    if message_size < 3 then
      parent:add_proto_expert_info(omi_bme_bmefixedincome_replay_bmegate_v1_6.experts.message_size_too_small, "Message of "..message_size.." bytes ends inside its Message Header")
      break
    end

    -- Runtime Size Of: Message
    index, message = bme_bmefixedincome_replay_bmegate_v1_6.message.dissect(buffer, index, packet, parent, message_size)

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
function omi_bme_bmefixedincome_replay_bmegate_v1_6.init()
end

-- Dissector for Bme BmeFixedIncome Replay BmeGate 1.6
function omi_bme_bmefixedincome_replay_bmegate_v1_6.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_bme_bmefixedincome_replay_bmegate_v1_6.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_bme_bmefixedincome_replay_bmegate_v1_6, buffer(), omi_bme_bmefixedincome_replay_bmegate_v1_6.description, "("..buffer:len().." Bytes)")
  return bme_bmefixedincome_replay_bmegate_v1_6.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Packet: would its message dispatch accept this frame?
bme_bmefixedincome_replay_bmegate_v1_6.packet.fingerprint = function(buffer)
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

  -- Replay Request Message
  if message_type == 0x09 then
    return true
  end

  -- Replay Request Ack Nack Message
  if message_type == 0x0C then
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

  -- Indication Of Interest Message
  if message_type == 0x36 then
    return true
  end

  -- Rfq Market Pre Transparency Information Message
  if message_type == 0x85 then
    return true
  end

  -- Top Of Book Message
  if message_type == 0x82 then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Bme BmeFixedIncome Replay BmeGate 1.6 (Tcp)
local function omi_bme_bmefixedincome_replay_bmegate_v1_6_tcp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not bme_bmefixedincome_replay_bmegate_v1_6.packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp packet message dispatch
  if not bme_bmefixedincome_replay_bmegate_v1_6.packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_bme_bmefixedincome_replay_bmegate_v1_6
  omi_bme_bmefixedincome_replay_bmegate_v1_6.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Bme BmeFixedIncome Replay BmeGate 1.6
omi_bme_bmefixedincome_replay_bmegate_v1_6:register_heuristic("tcp", omi_bme_bmefixedincome_replay_bmegate_v1_6_tcp_heuristic)

-- Register Bme BmeFixedIncome Replay BmeGate 1.6 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_bme_bmefixedincome_replay_bmegate_v1_6)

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
