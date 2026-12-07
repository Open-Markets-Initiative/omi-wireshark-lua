-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Nyse NationalEquities BinaryGateway PillarStream 6.1 Protocol
local omi_nyse_nationalequities_binarygateway_pillarstream_v6_1 = Proto("Omi.Nyse.NationalEquities.BinaryGateway.PillarStream.v6.1", "Nyse NationalEquities BinaryGateway PillarStream 6.1")

-- Protocol table
local nyse_nationalequities_binarygateway_pillarstream_v6_1 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Nyse NationalEquities BinaryGateway PillarStream 6.1 Fields
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.access = ProtoField.new("Access", "nyse.nationalequities.binarygateway.pillarstream.v6.1.access", ftypes.UINT8, nil, nil, nil, "Available access on the stream")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.ack_status = ProtoField.new("Ack Status", "nyse.nationalequities.binarygateway.pillarstream.v6.1.ackstatus", ftypes.UINT8, nil, nil, nil, "Acknowledgement status of the session configuration.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.ack_type = ProtoField.new("Ack Type", "nyse.nationalequities.binarygateway.pillarstream.v6.1.acktype", ftypes.UINT8, nil, nil, nil, "Acknowledgement type indicating the result or status of the order action.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.adv_risk_range_id = ProtoField.new("Adv Risk Range Id", "nyse.nationalequities.binarygateway.pillarstream.v6.1.advriskrangeid", ftypes.UINT8, nil, nil, nil, "ADV risk range identifier used for the Single Order Maximum Quantity as Percentage of Symbol ADV risk control.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.attributed_quote = ProtoField.new("Attributed Quote", "nyse.nationalequities.binarygateway.pillarstream.v6.1.attributedquote", ftypes.UINT64, {[0]="Not Attributed", [1]="Market Data Feeds", [2]="Broker Volume", [3]="Market Data Feeds And Broker Volume"}, base.DEC, 0x0000000000380000, "0 = Not Attributed")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.auction_type = ProtoField.new("Auction Type", "nyse.nationalequities.binarygateway.pillarstream.v6.1.auctiontype", ftypes.UINT8, nil, nil, nil, "AuctionType enum")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.bitfield_execution_details = ProtoField.new("Bitfield Execution Details", "nyse.nationalequities.binarygateway.pillarstream.v6.1.bitfieldexecutiondetails", ftypes.STRING, nil, nil, nil, "BitfieldExecutionDetails is a data structure defining the trading session in which the execution occurred.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.bitfield_flow_indicator = ProtoField.new("Bitfield Flow Indicator", "nyse.nationalequities.binarygateway.pillarstream.v6.1.bitfieldflowindicator", ftypes.STRING, nil, nil, nil, "BitfieldFlowIndicator is a data structure defining whether the inbound message was throttled.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.bitfield_order_instructions = ProtoField.new("Bitfield Order Instructions", "nyse.nationalequities.binarygateway.pillarstream.v6.1.bitfieldorderinstructions", ftypes.STRING, nil, nil, nil, "BitfieldOrderInstructions is a data structure defining a number of order instructions, attributes, and modifiers.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.blocked_by_breach_indicator = ProtoField.new("Blocked By Breach Indicator", "nyse.nationalequities.binarygateway.pillarstream.v6.1.blockedbybreachindicator", ftypes.UINT8, nil, nil, nil, "Indicates whether the entity is blocked due to a breach.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.blocked_by_kill_switch_indicator = ProtoField.new("Blocked By Kill Switch Indicator", "nyse.nationalequities.binarygateway.pillarstream.v6.1.blockedbykillswitchindicator", ftypes.UINT8, nil, nil, nil, "Indicates whether the entity is blocked by a kill switch.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.bold_designation = ProtoField.new("Bold Designation", "nyse.nationalequities.binarygateway.pillarstream.v6.1.bolddesignation", ftypes.UINT8, nil, nil, nil, "NYSE American Options - Session level default for the BOLD setting on all Order and Cancel/Replace requests entered on the session. For all other markets - this field will be treated as filler. Any value specified will not be processed")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.book = ProtoField.new("Book", "nyse.nationalequities.binarygateway.pillarstream.v6.1.book", ftypes.STRING, nil, nil, nil, "Book Name")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.breach_action_request = ProtoField.new("Breach Action Request", "nyse.nationalequities.binarygateway.pillarstream.v6.1.breachactionrequest", ftypes.UINT8, nil, nil, nil, "Breach Action Request enum")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.breach_action_response = ProtoField.new("Breach Action Response", "nyse.nationalequities.binarygateway.pillarstream.v6.1.breachactionresponse", ftypes.UINT8, nil, nil, nil, "Action taken when a risk breach occurs.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.bulk_cancel_type = ProtoField.new("Bulk Cancel Type", "nyse.nationalequities.binarygateway.pillarstream.v6.1.bulkcanceltype", ftypes.UINT8, nil, nil, nil, "Cancellation scope and behavior code")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.buy_dmm_available_qty = ProtoField.new("Buy Dmm Available Qty", "nyse.nationalequities.binarygateway.pillarstream.v6.1.buydmmavailableqty", ftypes.UINT32, nil, nil, nil, "All buy DMM shares priced at and higher than the specified Price.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.cancel_instead_of_reprice = ProtoField.new("Cancel Instead Of Reprice", "nyse.nationalequities.binarygateway.pillarstream.v6.1.cancelinsteadofreprice", ftypes.UINT64, {[0]="Not Applicable", [1]="Cancel Instead Of Repricing Luld Only", [3]="Cancel Instead Of Repricing Any Reason"}, base.DEC, 0x00000F0000000000, "CancelInsteadOfReprice")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.cancel_on_disconnect = ProtoField.new("Cancel On Disconnect", "nyse.nationalequities.binarygateway.pillarstream.v6.1.cancelondisconnect", ftypes.UINT8, nil, nil, nil, "CancelOnDisconnect enum")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.cl_ord_id = ProtoField.new("Cl Ord Id", "nyse.nationalequities.binarygateway.pillarstream.v6.1.clordid", ftypes.UINT64, nil, nil, nil, "Unique ID of the new Order, Cancel/Replace, Cancel, Modify, or Bulk Cancel request as assigned by the firm.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.clearing_number = ProtoField.new("Clearing Number", "nyse.nationalequities.binarygateway.pillarstream.v6.1.clearingnumber", ftypes.STRING, nil, nil, nil, "Reserved for future use. Risk Entity – Clearing Number associated with the specified MPID. Populate if applicable.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.close_on_trade_max_qty = ProtoField.new("Close On Trade Max Qty", "nyse.nationalequities.binarygateway.pillarstream.v6.1.closeontrademaxqty", ftypes.UINT64, nil, nil, nil, "Maximum print quantity for electronic Closing Auction represented in number of shares")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.count_calculation = ProtoField.new("Count Calculation", "nyse.nationalequities.binarygateway.pillarstream.v6.1.countcalculation", ftypes.UINT32, nil, nil, nil, "Current calculated count for applicable risk controls.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.count_limit = ProtoField.new("Count Limit", "nyse.nationalequities.binarygateway.pillarstream.v6.1.countlimit", ftypes.INT32, nil, nil, nil, "Count")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.cum_qty = ProtoField.new("Cum Qty", "nyse.nationalequities.binarygateway.pillarstream.v6.1.cumqty", ftypes.UINT32, nil, nil, nil, "Cumulative quantity executed for the order.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.deal_id = ProtoField.new("Deal Id", "nyse.nationalequities.binarygateway.pillarstream.v6.1.dealid", ftypes.UINT64, nil, nil, nil, "Unique identifier of a transaction assigned by the Exchange.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.deliver_to_comp_id = ProtoField.new("Deliver To Comp Id", "nyse.nationalequities.binarygateway.pillarstream.v6.1.delivertocompid", ftypes.STRING, nil, nil, nil, "Not applicable.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.dmm_allocated_qty = ProtoField.new("Dmm Allocated Qty", "nyse.nationalequities.binarygateway.pillarstream.v6.1.dmmallocatedqty", ftypes.UINT32, nil, nil, nil, "Allocated quantity for the auction trade.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.dmm_available_qty = ProtoField.new("Dmm Available Qty", "nyse.nationalequities.binarygateway.pillarstream.v6.1.dmmavailableqty", ftypes.UINT32, nil, nil, nil, "DMM available quantity for auction-related actions.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.dmm_reject_reason = ProtoField.new("Dmm Reject Reason", "nyse.nationalequities.binarygateway.pillarstream.v6.1.dmmrejectreason", ftypes.STRING, nil, nil, nil, "Optional reject reason displayed on DBK GUI when ManualResponseType=2. Printable ASCII only.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.dmm_requested_qty = ProtoField.new("Dmm Requested Qty", "nyse.nationalequities.binarygateway.pillarstream.v6.1.dmmrequestedqty", ftypes.UINT32, nil, nil, nil, "Requested quantity associated with the manual action.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.dmm_unit_num = ProtoField.new("Dmm Unit Num", "nyse.nationalequities.binarygateway.pillarstream.v6.1.dmmunitnum", ftypes.STRING, nil, nil, nil, "DMM Unit Identification Number")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.effective_time_utc = ProtoField.new("Effective Time", "nyse.nationalequities.binarygateway.pillarstream.v6.1.effectivetime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Reserved for future use")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.effective_time = ProtoField.new("Effective Time", "nyse.nationalequities.binarygateway.pillarstream.v6.1.effectivetime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Reserved for future use")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.end_seq = ProtoField.new("End Seq", "nyse.nationalequities.binarygateway.pillarstream.v6.1.endseq", ftypes.UINT64, nil, nil, nil, "End sequence (ignored for write request)")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.exec_inst = ProtoField.new("Exec Inst", "nyse.nationalequities.binarygateway.pillarstream.v6.1.execinst", ftypes.UINT64, {[0]="None", [1]="Reserved 1", [2]="Reserved 2", [3]="Tracking", [4]="Iso", [5]="Primary Peg", [6]="Market Peg", [7]="Midpoint", [8]="Non Displayed", [9]="Trade At Iso", [10]="Last Sale Peg"}, base.DEC, 0x00F0000000000000, "ExecInst")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.executed_trading_session = ProtoField.new("Executed Trading Session", "nyse.nationalequities.binarygateway.pillarstream.v6.1.executedtradingsession", ftypes.UINT8, {[0]="Not Applicable", [4]="Overnight", [1]="Early Reserved For Future Use", [2]="Core Reserved For Future Use", [3]="Late Reserved For Future Use"}, base.DEC, 0x07, "ExecutedTradingSession")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.extended_exec_inst = ProtoField.new("Extended Exec Inst", "nyse.nationalequities.binarygateway.pillarstream.v6.1.extendedexecinst", ftypes.UINT64, {[0]="None", [1]="Alo", [3]="No Ioi Route", [5]="Retail Type 1", [6]="Retail Type 2", [7]="Retail Provider", [8]="Imbalance Offset", [9]="Discretionary Peg", [10]="Dark Primary Peg", [14]="Ido"}, base.DEC, 0x000F000000000000, "ExtendedExecInst")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.imbalance_side = ProtoField.new("Imbalance Side", "nyse.nationalequities.binarygateway.pillarstream.v6.1.imbalanceside", ftypes.UINT8, nil, nil, nil, "Imbalance side enum")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.imbalance_volume = ProtoField.new("Imbalance Volume", "nyse.nationalequities.binarygateway.pillarstream.v6.1.imbalancevolume", ftypes.UINT32, nil, nil, nil, "Unpaired better-priced shares relative to Price, excluding DMM.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.interest_type = ProtoField.new("Interest Type", "nyse.nationalequities.binarygateway.pillarstream.v6.1.interesttype", ftypes.UINT64, {[0]="No Interest Type", [4]="Q Order", [5]="Cco", [6]="Cco Partial Fill Contra Side", [1]="Reserved For Future Use", [2]="Reserved For Future Use", [3]="Reserved For Future Use"}, base.DEC, 0x000000000E000000, "InterestType")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.intraday_sell_short_qty = ProtoField.new("Intraday Sell Short Qty", "nyse.nationalequities.binarygateway.pillarstream.v6.1.intradaysellshortqty", ftypes.UINT32, nil, nil, nil, "Number of shares to mark as Sell Short for applicable ManualActionTypes. Populate 0 when not applicable.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.introducing_badge_id = ProtoField.new("Introducing Badge Id", "nyse.nationalequities.binarygateway.pillarstream.v6.1.introducingbadgeid", ftypes.STRING, nil, nil, nil, "NYSE Floor DMM supervisor badge when ManualOverride is 1 or 2.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.ioc_attribution = ProtoField.new("Ioc Attribution", "nyse.nationalequities.binarygateway.pillarstream.v6.1.iocattribution", ftypes.UINT8, nil, nil, nil, "IOC Attribution enum")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.last_px = ProtoField.new("Last Px", "nyse.nationalequities.binarygateway.pillarstream.v6.1.lastpx", ftypes.DOUBLE, nil, nil, nil, "Price of current partial fill or fill message.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.last_qty = ProtoField.new("Last Qty", "nyse.nationalequities.binarygateway.pillarstream.v6.1.lastqty", ftypes.UINT32, nil, nil, nil, "Quantity of the current partial fill or fill.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.leaves_qty = ProtoField.new("Leaves Qty", "nyse.nationalequities.binarygateway.pillarstream.v6.1.leavesqty", ftypes.UINT32, nil, nil, nil, "Remaining quantity open on the order.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.liquidity_indicator = ProtoField.new("Liquidity Indicator", "nyse.nationalequities.binarygateway.pillarstream.v6.1.liquidityindicator", ftypes.STRING, nil, nil, nil, "Liquidity indicator for partial fills and fills.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.listed_mic = ProtoField.new("Listed Mic", "nyse.nationalequities.binarygateway.pillarstream.v6.1.listedmic", ftypes.STRING, nil, nil, nil, "Market Identifier Code (MIC) of primary market.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.lmocp = ProtoField.new("Lmocp", "nyse.nationalequities.binarygateway.pillarstream.v6.1.lmocp", ftypes.DOUBLE, nil, nil, nil, "Listing Market Official Closing Price")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.locate_broker = ProtoField.new("Locate Broker", "nyse.nationalequities.binarygateway.pillarstream.v6.1.locatebroker", ftypes.STRING, nil, nil, nil, "For orders with Side of Sell Short, Sell Short Exempt, Cross Short, and Cross Short Exempt, identifies which broker has loaned the stock to settle the short sale.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.locate_reqd_1 = ProtoField.new("Locate Reqd 1", "nyse.nationalequities.binarygateway.pillarstream.v6.1.locatereqd1", ftypes.UINT64, {[0]="No", [1]="Yes"}, base.DEC, 0x0000000000020000, "0 = No LocateReqd")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.locate_reqd_u_81 = ProtoField.new("Locate Reqd U 81", "nyse.nationalequities.binarygateway.pillarstream.v6.1.locatereqdu81", ftypes.UINT8, nil, nil, nil, "0 = No LocateReqd or not applicable. Orders with Side of Sell Short, Sell Short Exempt, Cross Short, or Cross Short Exempt must be entered with LocateReqd = 0 or will be rejected.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.luldmpv = ProtoField.new("Luldmpv", "nyse.nationalequities.binarygateway.pillarstream.v6.1.luldmpv", ftypes.DOUBLE, nil, nil, nil, "Numeric value of the Minimum Price Variation for LULD bands for securities belonging to the MPVClass.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.manual_action_id = ProtoField.new("Manual Action Id", "nyse.nationalequities.binarygateway.pillarstream.v6.1.manualactionid", ftypes.STRING, nil, nil, nil, "ManualActionID")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.manual_action_type = ProtoField.new("Manual Action Type", "nyse.nationalequities.binarygateway.pillarstream.v6.1.manualactiontype", ftypes.UINT8, nil, nil, nil, "Type of manual action performed by the DMM.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.manual_override = ProtoField.new("Manual Override", "nyse.nationalequities.binarygateway.pillarstream.v6.1.manualoverride", ftypes.UINT8, nil, nil, nil, "Indicates whether a DBK GUI manual override occurred.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.manual_override_reason = ProtoField.new("Manual Override Reason", "nyse.nationalequities.binarygateway.pillarstream.v6.1.manualoverridereason", ftypes.STRING, nil, nil, nil, "Optional reason provided for a manual override.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.manual_response_type = ProtoField.new("Manual Response Type", "nyse.nationalequities.binarygateway.pillarstream.v6.1.manualresponsetype", ftypes.UINT8, nil, nil, nil, "Response type: 1=Approve Manual Action Request, 2=Reject Manual Action Request.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.market_maker = ProtoField.new("Market Maker", "nyse.nationalequities.binarygateway.pillarstream.v6.1.marketmaker", ftypes.STRING, nil, nil, nil, "Character representation of the market maker.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.market_maker_nul = ProtoField.new("Market Maker NUL", "nyse.nationalequities.binarygateway.pillarstream.v6.1.marketmakernul", ftypes.STRING, nil, nil, nil, "Risk Entity. Options Market Maker identifier – alphanumeric MMID associated with the specified MPID. Populate if applicable.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.max_floor = ProtoField.new("Max Floor", "nyse.nationalequities.binarygateway.pillarstream.v6.1.maxfloor", ftypes.UINT32, nil, nil, nil, "0 = No MaxFloor")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.max_order_quantity = ProtoField.new("Max Order Quantity", "nyse.nationalequities.binarygateway.pillarstream.v6.1.maxorderquantity", ftypes.UINT32, nil, nil, nil, "Maximum allowable order quantity for the session.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.median_volume = ProtoField.new("Median Volume", "nyse.nationalequities.binarygateway.pillarstream.v6.1.medianvolume", ftypes.UINT64, nil, nil, nil, "Depth Guidelines - the symbol’s median adjusted volume for Trailing Period; minimum is 1 round lot")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.mic = ProtoField.new("Mic", "nyse.nationalequities.binarygateway.pillarstream.v6.1.mic", ftypes.STRING, nil, nil, nil, "Market Identifier Code of the connected market.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.min_qty = ProtoField.new("Min Qty", "nyse.nationalequities.binarygateway.pillarstream.v6.1.minqty", ftypes.UINT32, nil, nil, nil, "0 = no MinQty Otherwise, Must be ≥ Round Lot and ≤ OrderQty")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.mmid = ProtoField.new("Mmid", "nyse.nationalequities.binarygateway.pillarstream.v6.1.mmid", ftypes.UINT32, nil, nil, nil, "This value represents the integer representation of a Market Maker, LMM, SLP, SLMM or DMM, agreed upon between the firm and the Exchange")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.mode = ProtoField.new("Mode", "nyse.nationalequities.binarygateway.pillarstream.v6.1.mode", ftypes.UINT8, nil, nil, nil, "Mode requested")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.mpid = ProtoField.new("Mpid", "nyse.nationalequities.binarygateway.pillarstream.v6.1.mpid", ftypes.STRING, nil, nil, nil, "Firm Identifier – MPID.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.mpid_status = ProtoField.new("Mpid Status", "nyse.nationalequities.binarygateway.pillarstream.v6.1.mpidstatus", ftypes.UINT8, nil, nil, nil, "Indicates the status of the MPID")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.mpsubid_1 = ProtoField.new("MPSubID 1", "nyse.nationalequities.binarygateway.pillarstream.v6.1.mpsubid1", ftypes.STRING, nil, nil, nil, "Customer defined – identifies specific entity/trading desk of customer firm.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.mpsubid_4 = ProtoField.new("MPSubID 4", "nyse.nationalequities.binarygateway.pillarstream.v6.1.mpsubid4", ftypes.STRING, nil, nil, nil, "Risk Entity – SubID associated with the specified MPID. Populate if applicable.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.mpv_class_id = ProtoField.new("Mpv Class Id", "nyse.nationalequities.binarygateway.pillarstream.v6.1.mpvclassid", ftypes.UINT16, nil, nil, nil, "Identification number assigned to the MPV class.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.mpv_class_name = ProtoField.new("Mpv Class Name", "nyse.nationalequities.binarygateway.pillarstream.v6.1.mpvclassname", ftypes.STRING, nil, nil, nil, "Name of the Minimum Price Variant (MPV) Class.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.mpv_level_definition = ProtoField.new("Mpv Level Definition", "nyse.nationalequities.binarygateway.pillarstream.v6.1.mpvleveldefinition", ftypes.STRING, nil, nil, nil, "MPVLevelDefinition")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.mpv_level_name = ProtoField.new("Mpv Level Name", "nyse.nationalequities.binarygateway.pillarstream.v6.1.mpvlevelname", ftypes.STRING, nil, nil, nil, "Name of the Minimum Price Variant (MPV) Level. Naming convention includes the MPVClassName")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.msg_length = ProtoField.new("Msg Length", "nyse.nationalequities.binarygateway.pillarstream.v6.1.msglength", ftypes.UINT16, nil, nil, nil, "Total message length, including this header")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.msg_type = ProtoField.new("Msg Type", "nyse.nationalequities.binarygateway.pillarstream.v6.1.msgtype", ftypes.UINT16, nil, nil, nil, "Pillar stream message type")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.next_seq = ProtoField.new("Next Seq", "nyse.nationalequities.binarygateway.pillarstream.v6.1.nextseq", ftypes.UINT64, nil, nil, nil, "Next sequence number")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.nyse_symbol = ProtoField.new("Nyse Symbol", "nyse.nationalequities.binarygateway.pillarstream.v6.1.nysesymbol", ftypes.STRING, nil, nil, nil, "NYSE/XDP Market Data symbology.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.offset_price = ProtoField.new("Offset Price", "nyse.nationalequities.binarygateway.pillarstream.v6.1.offsetprice", ftypes.DOUBLE, nil, nil, nil, "0 = No OffsetPrice. Otherwise, value must be: - For Market Peg order - equal to or multiple of 0.01 - For Retail Price Improvement order (optional modifier on NYSE only) - equal to or multiple of 0.001")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.open_on_trade_max_qty = ProtoField.new("Open On Trade Max Qty", "nyse.nationalequities.binarygateway.pillarstream.v6.1.openontrademaxqty", ftypes.UINT64, nil, nil, nil, "Maximum print quantity for electronic Opening/Re-opening Auction represented in number of shares")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.optional_order_add_on = ProtoField.new("Optional Order Add On", "nyse.nationalequities.binarygateway.pillarstream.v6.1.optionalorderaddon", ftypes.STRING, nil, nil, nil, "OptionalOrderAddOn")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.optional_routing_strategy_add_on = ProtoField.new("Optional Routing Strategy Add On", "nyse.nationalequities.binarygateway.pillarstream.v6.1.optionalroutingstrategyaddon", ftypes.STRING, nil, nil, nil, "OptionalRoutingStrategyAddOn")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.optional_settlement_type_add_on = ProtoField.new("Optional Settlement Type Add On", "nyse.nationalequities.binarygateway.pillarstream.v6.1.optionalsettlementtypeaddon", ftypes.STRING, nil, nil, nil, "OptionalSettlementTypeAddOn")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.ord_type = ProtoField.new("Ord Type", "nyse.nationalequities.binarygateway.pillarstream.v6.1.ordtype", ftypes.UINT64, {[1]="Market", [2]="Limit", [3]="Inside Limit", [4]="Pegged"}, base.DEC, 0x0F00000000000000, "OrdType")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.order_capacity = ProtoField.new("Order Capacity", "nyse.nationalequities.binarygateway.pillarstream.v6.1.ordercapacity", ftypes.UINT64, {[1]="Agency", [2]="Principal", [3]="Riskless Principal", [4]="Error Account"}, base.DEC, 0x0000000001C00000, "OrderCapacity")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.order_id = ProtoField.new("Order Id", "nyse.nationalequities.binarygateway.pillarstream.v6.1.orderid", ftypes.UINT64, nil, nil, nil, "Unique order identifier assigned by the Exchange.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.order_priority_update_ack_subscription = ProtoField.new("Order Priority Update Ack Subscription", "nyse.nationalequities.binarygateway.pillarstream.v6.1.orderpriorityupdateacksubscription", ftypes.UINT8, nil, nil, nil, "OrderPriorityUpdateAckSubscription enum")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.order_qty = ProtoField.new("Order Qty", "nyse.nationalequities.binarygateway.pillarstream.v6.1.orderqty", ftypes.UINT32, nil, nil, nil, "1 - 999,999,999")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.orig_cl_ord_id = ProtoField.new("Orig Cl Ord Id", "nyse.nationalequities.binarygateway.pillarstream.v6.1.origclordid", ftypes.UINT64, nil, nil, nil, "Refers to the ClOrdID of a previously entered order.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.paired_qty = ProtoField.new("Paired Qty", "nyse.nationalequities.binarygateway.pillarstream.v6.1.pairedqty", ftypes.UINT32, nil, nil, nil, "Paired shares at the specified Price, excluding DMM.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.participant_type = ProtoField.new("Participant Type", "nyse.nationalequities.binarygateway.pillarstream.v6.1.participanttype", ftypes.UINT8, nil, nil, nil, "Identifies the participant type.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.password = ProtoField.new("Password", "nyse.nationalequities.binarygateway.pillarstream.v6.1.password", ftypes.STRING, nil, nil, nil, "User password in plain text")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.percentage_limit = ProtoField.new("Percentage Limit", "nyse.nationalequities.binarygateway.pillarstream.v6.1.percentagelimit", ftypes.INT32, nil, nil, nil, "Percentage (%). Must be specified for RiskControlTypes: Activity-based – Percentage; Limit Order Price Protection – Custom Limits; Single Order Maximum Quantity as Percentage of Symbol ADV. For other RiskControlTypes set to 0.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.post = ProtoField.new("Post", "nyse.nationalequities.binarygateway.pillarstream.v6.1.post", ftypes.STRING, nil, nil, nil, "NYSE Trading Floor Location")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.ppp_1 = ProtoField.new("Ppp 1", "nyse.nationalequities.binarygateway.pillarstream.v6.1.ppp1", ftypes.DOUBLE, nil, nil, nil, "Depth Guidelines - the symbol’s Price Participation Point 1 for the trade date")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.ppp_2 = ProtoField.new("Ppp 2", "nyse.nationalequities.binarygateway.pillarstream.v6.1.ppp2", ftypes.DOUBLE, nil, nil, nil, "Depth Guidelines - the symbol’s Price Participation Point 2 for the trade date")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.ppp_3 = ProtoField.new("Ppp 3", "nyse.nationalequities.binarygateway.pillarstream.v6.1.ppp3", ftypes.DOUBLE, nil, nil, nil, "Depth Guidelines - the symbol’s Price Participation Point 3 for the trade date")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.pre_liquidity_indicator = ProtoField.new("Pre Liquidity Indicator", "nyse.nationalequities.binarygateway.pillarstream.v6.1.preliquidityindicator", ftypes.STRING, nil, nil, nil, "Indicator describing the order’s potential to establish or join a displayed market.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.price = ProtoField.new("Price", "nyse.nationalequities.binarygateway.pillarstream.v6.1.price", ftypes.DOUBLE, nil, nil, nil, "0.000001-999999.999999")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.price_scale = ProtoField.new("Price Scale", "nyse.nationalequities.binarygateway.pillarstream.v6.1.pricescale", ftypes.UINT8, nil, nil, nil, "0=no decimals; interpret as integer. 2=two decimals; interpret with two decimals (e.g., USDLimit=25 with PriceScale=2 represents $0.25). Must be specified for Limit Order Price Protection - Custom Limits and applied to USDLimit; otherwise set to 0.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.proactive_if_locked = ProtoField.new("Proactive If Locked", "nyse.nationalequities.binarygateway.pillarstream.v6.1.proactiveiflocked", ftypes.UINT64, {[0]="No Proactive If Locked", [1]="Proactive Route", [2]="Proactive Trade Non Display"}, base.DEC, 0x0000001C00000000, "ProactiveIfLocked")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.quoting_mpv = ProtoField.new("Quoting Mpv", "nyse.nationalequities.binarygateway.pillarstream.v6.1.quotingmpv", ftypes.DOUBLE, nil, nil, nil, "Numeric value of the Quoting Minimum Price Variation for the MPVLevel and Price defined in this message.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.rd_seq = ProtoField.new("Rd Seq", "nyse.nationalequities.binarygateway.pillarstream.v6.1.rdseq", ftypes.UINT64, nil, nil, nil, "Depth Guidelines - the symbol’s Relevant Depth Sequence size for the trade date")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.reason_code = ProtoField.new("Reason Code", "nyse.nationalequities.binarygateway.pillarstream.v6.1.reasoncode", ftypes.UINT16, nil, nil, nil, "Matching engine reason code qualifying the event that produced the message.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.ref_cl_ord_id = ProtoField.new("Ref Cl Ord Id", "nyse.nationalequities.binarygateway.pillarstream.v6.1.refclordid", ftypes.UINT64, nil, nil, nil, "Refers to the ClOrdID of the incoming Modify, Cancel, or Bulk Cancel Request, or context-specific value for UROUTs.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.ref_seq_msg_id = ProtoField.new("Ref Seq Msg Id", "nyse.nationalequities.binarygateway.pillarstream.v6.1.refseqmsgid", ftypes.STRING, nil, nil, nil, "Pillar reference sequenced message identifier")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.reinstatement_required_by_other = ProtoField.new("Reinstatement Required By Other", "nyse.nationalequities.binarygateway.pillarstream.v6.1.reinstatementrequiredbyother", ftypes.UINT8, nil, nil, nil, "Indicates whether reinstatement approval is required from other risk users.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.reinstatement_required_by_self = ProtoField.new("Reinstatement Required By Self", "nyse.nationalequities.binarygateway.pillarstream.v6.1.reinstatementrequiredbyself", ftypes.UINT8, nil, nil, nil, "Indicates whether reinstatement approval is required from the receiving risk user.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.reject_type = ProtoField.new("Reject Type", "nyse.nationalequities.binarygateway.pillarstream.v6.1.rejecttype", ftypes.UINT8, nil, nil, nil, "Reject type indicating which request was rejected.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.reserved_100 = ProtoField.new("Reserved 100", "nyse.nationalequities.binarygateway.pillarstream.v6.1.reserved100", ftypes.BYTES, nil, nil, nil, "Bytes reserved for future use.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.reserved_190 = ProtoField.new("Reserved 190", "nyse.nationalequities.binarygateway.pillarstream.v6.1.reserved190", ftypes.BYTES, nil, nil, nil, "Bytes reserved for future use.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.reserved_199 = ProtoField.new("Reserved 199", "nyse.nationalequities.binarygateway.pillarstream.v6.1.reserved199", ftypes.BYTES, nil, nil, nil, "Reserved for future use.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.reserved_200 = ProtoField.new("Reserved 200", "nyse.nationalequities.binarygateway.pillarstream.v6.1.reserved200", ftypes.BYTES, nil, nil, nil, "Reserved for future use.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.reserved_27 = ProtoField.new("Reserved 27", "nyse.nationalequities.binarygateway.pillarstream.v6.1.reserved27", ftypes.BYTES, nil, nil, nil, "Reserved for future use")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.reserved_3 = ProtoField.new("Reserved 3", "nyse.nationalequities.binarygateway.pillarstream.v6.1.reserved3", ftypes.BYTES, nil, nil, nil, "Bytes reserved for future use")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.reserved_4 = ProtoField.new("Reserved 4", "nyse.nationalequities.binarygateway.pillarstream.v6.1.reserved4", ftypes.BYTES, nil, nil, nil, "Bytes reserved for future use.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.reserved_49 = ProtoField.new("Reserved 49", "nyse.nationalequities.binarygateway.pillarstream.v6.1.reserved49", ftypes.BYTES, nil, nil, nil, "Bytes reserved for future use")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.reserved_50 = ProtoField.new("Reserved 50", "nyse.nationalequities.binarygateway.pillarstream.v6.1.reserved50", ftypes.BYTES, nil, nil, nil, "Bytes reserved for future use.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.reserved_7 = ProtoField.new("Reserved 7", "nyse.nationalequities.binarygateway.pillarstream.v6.1.reserved7", ftypes.BYTES, nil, nil, nil, "Bytes reserved for future use.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.reserved_8 = ProtoField.new("Reserved 8", "nyse.nationalequities.binarygateway.pillarstream.v6.1.reserved8", ftypes.BYTES, nil, nil, nil, "Reserved for future use")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.retail_indicator = ProtoField.new("Retail Indicator", "nyse.nationalequities.binarygateway.pillarstream.v6.1.retailindicator", ftypes.UINT64, {[0]="Not Retail", [1]="Retail Order"}, base.DEC, 0x0000000000040000, "RetailIndicator")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.ridge_price = ProtoField.new("Ridge Price", "nyse.nationalequities.binarygateway.pillarstream.v6.1.ridgeprice", ftypes.DOUBLE, nil, nil, nil, "Depth Guidelines - the symbol’s Relevant Individual Depth Guideline for the trade date")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.risk_ack_type = ProtoField.new("Risk Ack Type", "nyse.nationalequities.binarygateway.pillarstream.v6.1.riskacktype", ftypes.UINT8, nil, nil, nil, "Indicates whether the acknowledgement is solicited or unsolicited.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.risk_action_type = ProtoField.new("Risk Action Type", "nyse.nationalequities.binarygateway.pillarstream.v6.1.riskactiontype", ftypes.UINT8, nil, nil, nil, "Risk action to perform, including query, kill switch actions, reinstatement, and symbol-level entity management.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.risk_control_activation = ProtoField.new("Risk Control Activation", "nyse.nationalequities.binarygateway.pillarstream.v6.1.riskcontrolactivation", ftypes.UINT8, nil, nil, nil, "Risk Control Activation enum")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.risk_control_type = ProtoField.new("Risk Control Type", "nyse.nationalequities.binarygateway.pillarstream.v6.1.riskcontroltype", ftypes.UINT8, nil, nil, nil, "Risk Control Type enum")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.risk_minimum_value = ProtoField.new("Risk Minimum Value", "nyse.nationalequities.binarygateway.pillarstream.v6.1.riskminimumvalue", ftypes.INT64, nil, nil, nil, "Minimum value for which to apply the risk control. For RiskControlType 22 may specify minimum Symbol ADV threshold; for other RiskControlTypes set to 0.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.risk_range_id = ProtoField.new("Risk Range Id", "nyse.nationalequities.binarygateway.pillarstream.v6.1.riskrangeid", ftypes.UINT8, nil, nil, nil, "Quantity or price range to which the risk limit is applied. 0=Not Applicable/Optional per RiskControlType, 1..10=[see below]. Range meanings depend on RiskControlType (e.g., ADV buckets for RiskControlType 22; price buckets for RiskControlType 23).")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.risk_user_crd = ProtoField.new("Risk User Crd", "nyse.nationalequities.binarygateway.pillarstream.v6.1.riskusercrd", ftypes.UINT32, nil, nil, nil, "Risk User – CRD of the firm that owns the risk control represented by this message.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.risk_user_type = ProtoField.new("Risk User Type", "nyse.nationalequities.binarygateway.pillarstream.v6.1.riskusertype", ftypes.STRING, nil, nil, nil, "Risk User – type of firm that owns the risk control represented by this message. E = Entering Firm, C = Clearing Firm, O = Options Market Maker Firm.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.round_lot_size = ProtoField.new("Round Lot Size", "nyse.nationalequities.binarygateway.pillarstream.v6.1.roundlotsize", ftypes.UINT8, nil, nil, nil, "Round lot size.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.routing_inst = ProtoField.new("Routing Inst", "nyse.nationalequities.binarygateway.pillarstream.v6.1.routinginst", ftypes.UINT64, {[0]="None", [1]="Non Routable", [2]="Routable", [3]="Directed Primary", [4]="Directed Routable", [5]="Primary Until 0945", [6]="Primary After 1555", [7]="Primary Time Windows", [8]="Minimum Fill", [10]="Route To Ats"}, base.DEC, 0x0000F00000000000, "RoutingInst")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.routing_strategy = ProtoField.new("Routing Strategy", "nyse.nationalequities.binarygateway.pillarstream.v6.1.routingstrategy", ftypes.UINT8)
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.rpimpv = ProtoField.new("Rpimpv", "nyse.nationalequities.binarygateway.pillarstream.v6.1.rpimpv", ftypes.DOUBLE, nil, nil, nil, "Numeric value of the Minimum Price Variation for Retail Price Improvement (RPI) orders for securities belonging to the MPVClass.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.self_trade_prevention = ProtoField.new("Self Trade Prevention", "nyse.nationalequities.binarygateway.pillarstream.v6.1.selftradeprevention", ftypes.UINT8, nil, nil, nil, "SelfTradePrevention enum")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.self_trade_type_3 = ProtoField.new("Self Trade Type 3", "nyse.nationalequities.binarygateway.pillarstream.v6.1.selftradetype3", ftypes.UINT64, nil, base.DEC, 0x000000E000000000, "SelfTradeType")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.self_trade_type_bits = ProtoField.new("Self Trade Type Bits", "nyse.nationalequities.binarygateway.pillarstream.v6.1.selftradetypebits", ftypes.UINT8, nil, nil, nil, "Self-trade prevention setting: 0=Use default/Cancel Newest, 1=No STP, 2=Cancel Newest, 3=Cancel Oldest, 4=Cancel Both, 5=Cancel Decrement.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.sell_dmm_available_qty = ProtoField.new("Sell Dmm Available Qty", "nyse.nationalequities.binarygateway.pillarstream.v6.1.selldmmavailableqty", ftypes.UINT32, nil, nil, nil, "All sell DMM shares priced at and lower than the specified Price.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.sell_indicator = ProtoField.new("Sell Indicator", "nyse.nationalequities.binarygateway.pillarstream.v6.1.sellindicator", ftypes.UINT8, nil, nil, nil, "Sets the side for DMM requested quantity: 0=Not applicable, 2=Sell, 3=Sell Short, 4=Sell Short Exempt. Applicability depends on ManualActionType and request side.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.seq = ProtoField.new("Seq", "nyse.nationalequities.binarygateway.pillarstream.v6.1.seq", ftypes.UINT64, nil, nil, nil, "Message sequence number")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.seq_msg_id = ProtoField.new("Seq Msg Id", "nyse.nationalequities.binarygateway.pillarstream.v6.1.seqmsgid", ftypes.STRING, nil, nil, nil, "Pillar Stream Sequenced Message Identifier")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.seq_msg_length = ProtoField.new("Seq Msg Length", "nyse.nationalequities.binarygateway.pillarstream.v6.1.seqmsglength", ftypes.UINT16, nil, nil, nil, "Length of sequenced data message including this field")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.seq_msg_type = ProtoField.new("Seq Msg Type", "nyse.nationalequities.binarygateway.pillarstream.v6.1.seqmsgtype", ftypes.UINT16, nil, nil, nil, "Code identifying this message type")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.sess = ProtoField.new("Sess", "nyse.nationalequities.binarygateway.pillarstream.v6.1.sess", ftypes.UINT32, nil, nil, nil, "32 bit session id (env_id[31:24], sess_num[23:0])")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.settlement_type = ProtoField.new("Settlement Type", "nyse.nationalequities.binarygateway.pillarstream.v6.1.settlementtype", ftypes.STRING)
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.side = ProtoField.new("Side", "nyse.nationalequities.binarygateway.pillarstream.v6.1.side", ftypes.UINT8)
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.side_bits = ProtoField.new("Side Bits", "nyse.nationalequities.binarygateway.pillarstream.v6.1.sidebits", ftypes.UINT64, {[1]="Buy", [2]="Sell", [3]="Sell Short", [4]="Sell Short Exempt", [5]="Cross", [6]="Cross Short", [7]="Cross Short Exempt"}, base.DEC, UInt64(0x00000000, 0xF0000000), "Side")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.side_of_unpaired_qty = ProtoField.new("Side Of Unpaired Qty", "nyse.nationalequities.binarygateway.pillarstream.v6.1.sideofunpairedqty", ftypes.UINT8, nil, nil, nil, "SideOfUnpairedQty enum")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.special_ord_type = ProtoField.new("Special Ord Type", "nyse.nationalequities.binarygateway.pillarstream.v6.1.specialordtype", ftypes.UINT64, {[0]="No Special Ord Type", [1]="Dmm Auction Aoc", [2]="Dmm Pre Auction", [3]="Dmm After Auction", [4]="Qct", [8]="Reserved"}, base.DEC, 0x000000000001E000, "SpecialOrdType")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.ssr_filing_price = ProtoField.new("Ssr Filing Price", "nyse.nationalequities.binarygateway.pillarstream.v6.1.ssrfilingprice", ftypes.DOUBLE, nil, nil, nil, "Sell Short Restriction Filing Price used for the auction; set to 0 if not available.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.start_seq = ProtoField.new("Start Seq", "nyse.nationalequities.binarygateway.pillarstream.v6.1.startseq", ftypes.UINT64, nil, nil, nil, "Start sequence number")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.status = ProtoField.new("Status", "nyse.nationalequities.binarygateway.pillarstream.v6.1.status", ftypes.UINT8, nil, nil, nil, "Pillar Status Code")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.stream_id = ProtoField.new("Stream Id", "nyse.nationalequities.binarygateway.pillarstream.v6.1.streamid", ftypes.STRING, nil, nil, nil, "Pillar Stream Protocol Stream Identifier")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.sub_id_indicator = ProtoField.new("Sub Id Indicator", "nyse.nationalequities.binarygateway.pillarstream.v6.1.subidindicator", ftypes.UINT64, {[0]="Use Mp Sub Id", [1]="Ignore On Behalf Of Sub Id"}, base.DEC, 0x0000000000001000, "When populating both MPSubID and SelfTradeType on an order, allows the firm to specify whether the MPSubID should be used or ignored for Self-Trade Prevention (STP) evaluation. See “Self-Trade Prevention” section of this spec for more details.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.sub_msg_length = ProtoField.new("Sub Msg Length", "nyse.nationalequities.binarygateway.pillarstream.v6.1.submsglength", ftypes.UINT16, nil, nil, nil, "Length of sub message including this field")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.sub_msg_type = ProtoField.new("Sub Msg Type", "nyse.nationalequities.binarygateway.pillarstream.v6.1.submsgtype", ftypes.UINT16, nil, nil, nil, "Code identifying sub message type")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.subscription_status = ProtoField.new("Subscription Status", "nyse.nationalequities.binarygateway.pillarstream.v6.1.subscriptionstatus", ftypes.UINT8, nil, nil, nil, "Subscription status enum")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.symbol_eligibility = ProtoField.new("Symbol Eligibility", "nyse.nationalequities.binarygateway.pillarstream.v6.1.symboleligibility", ftypes.UINT8, nil, nil, nil, "Session-level permission controlling eligible symbol types.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.symbol_id = ProtoField.new("Symbol Id", "nyse.nationalequities.binarygateway.pillarstream.v6.1.symbolid", ftypes.UINT32, nil, nil, nil, "Identification number assigned to the security")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.test_symbol_indicator = ProtoField.new("Test Symbol Indicator", "nyse.nationalequities.binarygateway.pillarstream.v6.1.testsymbolindicator", ftypes.UINT8, nil, nil, nil, "Test Symbol Indicator enum")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.threshold_breach_level = ProtoField.new("Threshold Breach Level", "nyse.nationalequities.binarygateway.pillarstream.v6.1.thresholdbreachlevel", ftypes.UINT8, nil, nil, nil, "Percentage level at which the threshold breach occurred.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.throttle_preference = ProtoField.new("Throttle Preference", "nyse.nationalequities.binarygateway.pillarstream.v6.1.throttlepreference", ftypes.UINT8, nil, nil, nil, "ThrottlePreference enum")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.throttle_threshold = ProtoField.new("Throttle Threshold", "nyse.nationalequities.binarygateway.pillarstream.v6.1.throttlethreshold", ftypes.UINT16, nil, nil, nil, "Maximum number of inbound messages allowed in the throttle window.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.throttle_window = ProtoField.new("Throttle Window", "nyse.nationalequities.binarygateway.pillarstream.v6.1.throttlewindow", ftypes.UINT16, nil, nil, nil, "Time period over which the throttle threshold is enforced.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.throttled = ProtoField.new("Throttled", "nyse.nationalequities.binarygateway.pillarstream.v6.1.throttled", ftypes.UINT8, {[0]="Not Throttled", [1]="Throttled"}, base.DEC, 0x01)
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.time_in_force = ProtoField.new("Time In Force", "nyse.nationalequities.binarygateway.pillarstream.v6.1.timeinforce", ftypes.UINT64, {[1]="Day", [2]="Ioc", [3]="At The Opening", [4]="On Close"}, base.DEC, 0x0000000380000000, "TimeInForce")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.time_limit = ProtoField.new("Time Limit", "nyse.nationalequities.binarygateway.pillarstream.v6.1.timelimit", ftypes.INT32, nil, nil, nil, "Microsecond time period. Must be specified for RiskControlTypes: Activity-based Rolling Transaction/Volume/Percentage; Activity-based Global Risk Mitigation Protection; Max Duplicative Orders; Order Rate Threshold – Max Orders across All Symbols. For other RiskControlTypes set to 0.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.timestamp_utc = ProtoField.new("Timestamp", "nyse.nationalequities.binarygateway.pillarstream.v6.1.timestamp.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Message timestamp")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.timestamp = ProtoField.new("Timestamp", "nyse.nationalequities.binarygateway.pillarstream.v6.1.timestamp", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Message timestamp")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.trading_mpv = ProtoField.new("Trading Mpv", "nyse.nationalequities.binarygateway.pillarstream.v6.1.tradingmpv", ftypes.DOUBLE, nil, nil, nil, "Numeric value of the Trading Minimum Price Variation for the MPVLevel and Price defined in this message.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.trading_session_id = ProtoField.new("Trading Session Id", "nyse.nationalequities.binarygateway.pillarstream.v6.1.tradingsessionid", ftypes.UINT64, {[0]="Overnight Trading Session", [1]="Early Trading Session", [2]="Core Trading Session", [3]="Late Trading Session", [4]="Early And Core Trading Sessions", [5]="Core And Late Trading Sessions", [6]="Early Core And Late Trading Sessions", [7]="Overnight Early Core And Late Trading Sessions"}, base.DEC, 0x0000000070000000, "TradingSessionID")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.transact_time_utc = ProtoField.new("Transact Time", "nyse.nationalequities.binarygateway.pillarstream.v6.1.transacttime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Exchange application time.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.transact_time = ProtoField.new("Transact Time", "nyse.nationalequities.binarygateway.pillarstream.v6.1.transacttime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Exchange application time.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.unpaired_qty = ProtoField.new("Unpaired Qty", "nyse.nationalequities.binarygateway.pillarstream.v6.1.unpairedqty", ftypes.UINT32, nil, nil, nil, "Unpaired at- and better-priced shares relative to Price, excluding DMM.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.unused_12 = ProtoField.new("Unused 12", "nyse.nationalequities.binarygateway.pillarstream.v6.1.unused12", ftypes.UINT64, nil, base.DEC, 0x0000000000000FFF, "Bits reserved for future use")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.unused_5 = ProtoField.new("Unused 5", "nyse.nationalequities.binarygateway.pillarstream.v6.1.unused5", ftypes.UINT8, nil, base.DEC, 0xF8, "Bits reserved for future use")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.unused_7 = ProtoField.new("Unused 7", "nyse.nationalequities.binarygateway.pillarstream.v6.1.unused7", ftypes.UINT8, nil, base.DEC, 0xFE, "Bits reserved for future use")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.usd_calculation_1 = ProtoField.new("Usd Calculation 1", "nyse.nationalequities.binarygateway.pillarstream.v6.1.usdcalculation1", ftypes.INT64, nil, nil, nil, "Gross Credit calculation for open orders.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.usd_calculation_2 = ProtoField.new("Usd Calculation 2", "nyse.nationalequities.binarygateway.pillarstream.v6.1.usdcalculation2", ftypes.INT64, nil, nil, nil, "Gross Credit calculation for auction orders.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.usd_calculation_3 = ProtoField.new("Usd Calculation 3", "nyse.nationalequities.binarygateway.pillarstream.v6.1.usdcalculation3", ftypes.INT64, nil, nil, nil, "Gross Credit calculation for executed orders.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.usd_calculation_4 = ProtoField.new("Usd Calculation 4", "nyse.nationalequities.binarygateway.pillarstream.v6.1.usdcalculation4", ftypes.INT64, nil, nil, nil, "Gross Credit calculation for executed auction orders.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.usd_limit = ProtoField.new("Usd Limit", "nyse.nationalequities.binarygateway.pillarstream.v6.1.usdlimit", ftypes.INT64, nil, nil, nil, "US Dollar limit. Must be specified for RiskControlTypes: Single Order Max Notional Value; Gross Credit – Executed/Open/Open+Executed; Limit Order Price Protection – Custom Limits. For other RiskControlTypes set to 0.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.user_data = ProtoField.new("User Data", "nyse.nationalequities.binarygateway.pillarstream.v6.1.userdata", ftypes.STRING, nil, nil, nil, "Customer defined up to 8 characters; only printable ASCII characters allowed, excluding comma, semicolon, pipe delimiter, “at” symbol, greater than/less than, ampersand (&) and single/double quotation mark..")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.user_session_status = ProtoField.new("User Session Status", "nyse.nationalequities.binarygateway.pillarstream.v6.1.usersessionstatus", ftypes.UINT8, nil, nil, nil, "Indicates the status of the gateway session.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.user_session_type = ProtoField.new("User Session Type", "nyse.nationalequities.binarygateway.pillarstream.v6.1.usersessiontype", ftypes.UINT8, nil, nil, nil, "Defines the permission type assigned to the gateway session.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.username = ProtoField.new("Username", "nyse.nationalequities.binarygateway.pillarstream.v6.1.username", ftypes.STRING, nil, nil, nil, "Unique identifier of the gateway session – SenderCompID.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.value = ProtoField.new("Value", "nyse.nationalequities.binarygateway.pillarstream.v6.1.value", ftypes.UINT32, nil, nil, nil, "Stream identifier value (stream_type[31:24], user_id[23:8], sub_id[7:0])")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.version = ProtoField.new("Version", "nyse.nationalequities.binarygateway.pillarstream.v6.1.version", ftypes.STRING, nil, nil, nil, "Protocol version, should be 1.1")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.working_away_from_display = ProtoField.new("Working Away From Display", "nyse.nationalequities.binarygateway.pillarstream.v6.1.workingawayfromdisplay", ftypes.UINT8, nil, nil, nil, "Indicates whether the working price differs from the display price.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.working_price = ProtoField.new("Working Price", "nyse.nationalequities.binarygateway.pillarstream.v6.1.workingprice", ftypes.DOUBLE, nil, nil, nil, "Working price in the range 0.000001 to 999999.999999.")

-- Nyse NationalEquities BinaryGateway PillarStream 6.1 Framing
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.client_pillar_message = ProtoField.new("Client Pillar Message", "nyse.nationalequities.binarygateway.pillarstream.v6.1.clientpillarmessage", ftypes.STRING, nil, nil, nil, "Pillar Stream message sent by the member firm")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.msg_header = ProtoField.new("Msg Header", "nyse.nationalequities.binarygateway.pillarstream.v6.1.msgheader", ftypes.STRING, nil, nil, nil, "Pillar Stream Message Header")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.seq_msg_header = ProtoField.new("Seq Msg Header", "nyse.nationalequities.binarygateway.pillarstream.v6.1.seqmsgheader", ftypes.STRING, nil, nil, nil, "Pillar Stream Sequenced Message Header")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.server_pillar_message = ProtoField.new("Server Pillar Message", "nyse.nationalequities.binarygateway.pillarstream.v6.1.serverpillarmessage", ftypes.STRING, nil, nil, nil, "Pillar Stream message sent by Pillar")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.sub_msg_header = ProtoField.new("Sub Msg Header", "nyse.nationalequities.binarygateway.pillarstream.v6.1.submsgheader", ftypes.STRING, nil, nil, nil, "Pillar Stream Sub Message Item Header")

-- Nyse NationalEquities BinaryGateway 6.1 Application Messages
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.application_layer_reject_message = ProtoField.new("Application Layer Reject Message", "nyse.nationalequities.binarygateway.pillarstream.v6.1.applicationlayerrejectmessage", ftypes.STRING, nil, nil, nil, "This message informs the firm that a New Order, Cancel, Cancel/Replace, or Modify request has been rejected. For NYSE DMM sessions it is also used to reject TG Action and Manual Action Response.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.auction_price_data_message = ProtoField.new("Auction Price Data Message", "nyse.nationalequities.binarygateway.pillarstream.v6.1.auctionpricedatamessage", ftypes.STRING, nil, nil, nil, "Provides opening, re-opening, and closing auction imbalance and DMM interest information at each eligible auction price point. Sent as part of a multi-message between GT Begin and GT End.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.auction_request_message = ProtoField.new("Auction Request Message", "nyse.nationalequities.binarygateway.pillarstream.v6.1.auctionrequestmessage", ftypes.STRING, nil, nil, nil, "Request from Pillar to open, re-open, or close a symbol with an auction trade.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.bulk_cancel_request_message = ProtoField.new("Bulk Cancel Request Message", "nyse.nationalequities.binarygateway.pillarstream.v6.1.bulkcancelrequestmessage", ftypes.STRING, nil, nil, nil, "This message is used to bulk cancel multiple orders based on the specified combination of criteria. MPID must be valid for the session. Depending on BulkCancelType, cancellation may apply at the session or MPID level. Certain order types are always excluded from bulk cancellation.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.dmm_symbol_reference_data_message = ProtoField.new("Dmm Symbol Reference Data Message", "nyse.nationalequities.binarygateway.pillarstream.v6.1.dmmsymbolreferencedatamessage", ftypes.STRING, nil, nil, nil, "DMM Symbol Reference Data")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.equities_symbol_reference_data_message = ProtoField.new("Equities Symbol Reference Data Message", "nyse.nationalequities.binarygateway.pillarstream.v6.1.equitiessymbolreferencedatamessage", ftypes.STRING, nil, nil, nil, "This message is published for each security traded on the market for which a gateway session is configured to trade and provides the information needed to enter orders for those securities.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.execution_report_message = ProtoField.new("Execution Report Message", "nyse.nationalequities.binarygateway.pillarstream.v6.1.executionreportmessage", ftypes.STRING, nil, nil, nil, "Returned on executions for Orders and indicates whether an order has been partially or entirely filled.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.gt_begin_message = ProtoField.new("Gt Begin Message", "nyse.nationalequities.binarygateway.pillarstream.v6.1.gtbeginmessage", ftypes.STRING, nil, nil, nil, "Defines the beginning boundary of a multi-message sequence originating from Pillar that must be processed atomically by the firm.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.gt_end_message = ProtoField.new("Gt End Message", "nyse.nationalequities.binarygateway.pillarstream.v6.1.gtendmessage", ftypes.STRING, nil, nil, nil, "Defines the ending boundary of a multi-message sequence originating from Pillar that must be processed atomically by the firm.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.manual_action_request_message = ProtoField.new("Manual Action Request Message", "nyse.nationalequities.binarygateway.pillarstream.v6.1.manualactionrequestmessage", ftypes.STRING, nil, nil, nil, "Manual action details initiated by a DMM on the NYSE Trading Floor via DBK GUI.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.manual_action_response_message = ProtoField.new("Manual Action Response Message", "nyse.nationalequities.binarygateway.pillarstream.v6.1.manualactionresponsemessage", ftypes.STRING, nil, nil, nil, "Response message used by a DMM to approve or reject a Manual Action Request. Depending on the ManualResponseType, this message may result in order creation or rejection with an optional reject reason.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.minimum_price_variant_class_reference_data_message = ProtoField.new("Minimum Price Variant Class Reference Data Message", "nyse.nationalequities.binarygateway.pillarstream.v6.1.minimumpricevariantclassreferencedatamessage", ftypes.STRING, nil, nil, nil, "Defines a single Minimum Price Variant (MPV) Class by name and identification number and provides attributes belonging to that class.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.minimum_price_variant_level_reference_data_message = ProtoField.new("Minimum Price Variant Level Reference Data Message", "nyse.nationalequities.binarygateway.pillarstream.v6.1.minimumpricevariantlevelreferencedatamessage", ftypes.STRING, nil, nil, nil, "Defines one or more Minimum Price Variant (MPV) Levels within a single MPV Class. Each embedded MPVLevelDefinition structure defines a single MPV Level.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.mmid_configuration_message = ProtoField.new("Mmid Configuration Message", "nyse.nationalequities.binarygateway.pillarstream.v6.1.mmidconfigurationmessage", ftypes.STRING, nil, nil, nil, "This message is published for each MMID configured on a gateway session and provides the character representation of a Market Maker and the integer MMID value assigned to it.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.mpid_configuration_message = ProtoField.new("Mpid Configuration Message", "nyse.nationalequities.binarygateway.pillarstream.v6.1.mpidconfigurationmessage", ftypes.STRING, nil, nil, nil, "This message is published for each MPID configured on a gateway session and indicates the current status of the MPID.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.new_order_single_and_cancel_replace_request_message = ProtoField.new("New Order Single And Cancel Replace Request Message", "nyse.nationalequities.binarygateway.pillarstream.v6.1.newordersingleandcancelreplacerequestmessage", ftypes.STRING, nil, nil, nil, "This message type is used as both a New Order message or a Cancel/Replacement message")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.order_and_cancel_replace_acknowledgement_message = ProtoField.new("Order And Cancel Replace Acknowledgement Message", "nyse.nationalequities.binarygateway.pillarstream.v6.1.orderandcancelreplaceacknowledgementmessage", ftypes.STRING, nil, nil, nil, "Exchange acknowledgement in response to an Order or Cancel/Replace request.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.order_cancel_request_message = ProtoField.new("Order Cancel Request Message", "nyse.nationalequities.binarygateway.pillarstream.v6.1.ordercancelrequestmessage", ftypes.STRING, nil, nil, nil, "This message is used to cancel a single targeted order. Populate the field OrigClOrdID with the ClOrdID of the order intended for cancellation.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.order_modify_cancel_request_acknowledgment_and_urout_message = ProtoField.new("Order Modify Cancel Request Acknowledgment And Urout Message", "nyse.nationalequities.binarygateway.pillarstream.v6.1.ordermodifycancelrequestacknowledgmentanduroutmessage", ftypes.STRING, nil, nil, nil, "Used as a Modify Request Acknowledgement, Cancel Request Acknowledgement, UROUT, and Billable Cancel, distinguished by AckType.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.order_modify_request_message = ProtoField.new("Order Modify Request Message", "nyse.nationalequities.binarygateway.pillarstream.v6.1.ordermodifyrequestmessage", ftypes.STRING, nil, nil, nil, "This message is used to reduce the total order quantity or change the side of an existing order between Sell, Sell Short, and Sell Short Exempt while preserving the order’s ranking and original OrderID. The modified order receives a new ClOrdID equal to the ClOrdID of the Modify Request. Reducing the total quantity to 0 will cancel the order.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.order_priority_update_acknowledgment_message = ProtoField.new("Order Priority Update Acknowledgment Message", "nyse.nationalequities.binarygateway.pillarstream.v6.1.orderpriorityupdateacknowledgmentmessage", ftypes.STRING, nil, nil, nil, "Unsolicited message sent by the Exchange to notify the firm of a Reserve Order replenishment event. The displayed portion of a Reserve Order has been replenished according to MaxFloor and assigned a new OrderID.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.risk_action_request_message = ProtoField.new("Risk Action Request Message", "nyse.nationalequities.binarygateway.pillarstream.v6.1.riskactionrequestmessage", ftypes.STRING)
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.risk_control_acknowledgement_message = ProtoField.new("Risk Control Acknowledgement Message", "nyse.nationalequities.binarygateway.pillarstream.v6.1.riskcontrolacknowledgementmessage", ftypes.STRING, nil, nil, nil, "Provides current configurations and calculations of a Risk Entity for Pillar Risk Controls.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.risk_control_alert_message = ProtoField.new("Risk Control Alert Message", "nyse.nationalequities.binarygateway.pillarstream.v6.1.riskcontrolalertmessage", ftypes.STRING, nil, nil, nil, "Provides notification of threshold or breach events, reinstatement events, and kill switch actions for firms using Pillar Risk Controls.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.risk_limit_update_request_message = ProtoField.new("Risk Limit Update Request Message", "nyse.nationalequities.binarygateway.pillarstream.v6.1.risklimitupdaterequestmessage", ftypes.STRING, nil, nil, nil, "Risk limit update request used by Risk Admin to configure or update risk controls for a specified risk entity. Field applicability depends on RiskControlType; non-applicable fields should be set to 0 or ignored as documented.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.sequenced_filler_message = ProtoField.new("Sequenced Filler Message", "nyse.nationalequities.binarygateway.pillarstream.v6.1.sequencedfillermessage", ftypes.BYTES, nil, nil, nil, "This message type is used to increase the next expected sequence number of a TG stream by 1 on a given gateway session.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.session_configuration_acknowledgement_message = ProtoField.new("Session Configuration Acknowledgement Message", "nyse.nationalequities.binarygateway.pillarstream.v6.1.sessionconfigurationacknowledgementmessage", ftypes.STRING, nil, nil, nil, "Indicates the current configured settings for the gateway session.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.session_configuration_request_message = ProtoField.new("Session Configuration Request Message", "nyse.nationalequities.binarygateway.pillarstream.v6.1.sessionconfigurationrequestmessage", ftypes.STRING, nil, nil, nil, "This message may be sent by the firm to change their configuration settings for a given gateway session, as defined by its Username). If accepted by the gateway, the updated settings will be applied on a go forward basis only.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.symbol_subscription_acknowledgement_message = ProtoField.new("Symbol Subscription Acknowledgement Message", "nyse.nationalequities.binarygateway.pillarstream.v6.1.symbolsubscriptionacknowledgementmessage", ftypes.STRING, nil, nil, nil, "Response to a Symbol Subscription Request indicating whether the DMM session is subscribed to the symbol.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.symbol_subscription_request_message = ProtoField.new("Symbol Subscription Request Message", "nyse.nationalequities.binarygateway.pillarstream.v6.1.symbolsubscriptionrequestmessage", ftypes.STRING, nil, nil, nil, "This message is sent by a NYSE Designated Market Maker to designate a gateway session to receive auction price data, auction requests, manual action requests, and echo messages of DMM manual order activity for a specified symbol.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.tg_begin_message = ProtoField.new("Tg Begin Message", "nyse.nationalequities.binarygateway.pillarstream.v6.1.tgbeginmessage", ftypes.BYTES, nil, nil, nil, "This is used to define the beginning boundary of a multi-message originating from the firm, which is a sequence of messages that is intended to be read and processed atomically by Pillar.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.tg_end_message = ProtoField.new("Tg End Message", "nyse.nationalequities.binarygateway.pillarstream.v6.1.tgendmessage", ftypes.BYTES, nil, nil, nil, "This is used to define the ending boundary of a multi-message, which is a set of messages originating from the firm that is intended to be read and processed atomically by Pillar.")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.trade_bust_correct_message = ProtoField.new("Trade Bust Correct Message", "nyse.nationalequities.binarygateway.pillarstream.v6.1.tradebustcorrectmessage", ftypes.STRING, nil, nil, nil, "This message is sent as a result of a report bust or correction (NYSE Texas only).")

-- Nyse NationalEquities BinaryGateway 6.1 Session Messages
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.client_seq_msg = ProtoField.new("Client Seq Msg", "nyse.nationalequities.binarygateway.pillarstream.v6.1.clientseqmsg", ftypes.STRING, nil, nil, nil, "Used to transmit a stream message")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.close = ProtoField.new("Close", "nyse.nationalequities.binarygateway.pillarstream.v6.1.close", ftypes.STRING, nil, nil, nil, "Request close stream")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.close_response = ProtoField.new("Close Response", "nyse.nationalequities.binarygateway.pillarstream.v6.1.closeresponse", ftypes.STRING, nil, nil, nil, "Response to Close Message")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.heartbeat = ProtoField.new("Heartbeat", "nyse.nationalequities.binarygateway.pillarstream.v6.1.heartbeat", ftypes.STRING, nil, nil, nil, "Heartbeat must be sent once a second")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.login_message = ProtoField.new("Login Message", "nyse.nationalequities.binarygateway.pillarstream.v6.1.loginmessage", ftypes.STRING, nil, nil, nil, "Client must send Login before any other message")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.login_response = ProtoField.new("Login Response", "nyse.nationalequities.binarygateway.pillarstream.v6.1.loginresponse", ftypes.STRING, nil, nil, nil, "Pillar Stream Login Response Message Branch")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.open = ProtoField.new("Open", "nyse.nationalequities.binarygateway.pillarstream.v6.1.open", ftypes.STRING, nil, nil, nil, "Request open a stream for reading or writing")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.open_response = ProtoField.new("Open Response", "nyse.nationalequities.binarygateway.pillarstream.v6.1.openresponse", ftypes.STRING, nil, nil, nil, "Response to Open")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.server_seq_msg = ProtoField.new("Server Seq Msg", "nyse.nationalequities.binarygateway.pillarstream.v6.1.serverseqmsg", ftypes.STRING, nil, nil, nil, "Used to transmit a stream message")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.stream_avail = ProtoField.new("Stream Avail", "nyse.nationalequities.binarygateway.pillarstream.v6.1.streamavail", ftypes.STRING, nil, nil, nil, "The message contains stream ID and sequence of next message on stream")

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.experts.msg_length_too_small = ProtoExpert.new("nyse.nationalequities.binarygateway.pillarstream.v6.1.msglengthtoosmall", "Msg Length too small to reach the end of its Msg Header", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Nyse NationalEquities BinaryGateway PillarStream 6.1 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
nyse_nationalequities_binarygateway_pillarstream_v6_1.timestamp_format = 3

-- assumed connection role
local role_enum = {
  { 1, "Resolve from the conversation", 0 },
  { 2, "Initiator", 1 },
  { 3, "Acceptor", 2 }
}


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Nyse NationalEquities BinaryGateway PillarStream 6.1 Element Dissection Options
show.application_messages = true
show.structs = true
show.session_messages = true
show.headers = true
show.padding = false

-- Register Nyse NationalEquities BinaryGateway PillarStream 6.1 Show Options
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.prefs.acceptor_port = Pref.uint("Acceptor Port", 0, "Port the acceptor listens on; 0 resolves each frame's role from its conversation")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.prefs.assume_role = Pref.enum("Assume Role", 0, "Connection role assumed for every frame, for captures that start mid conversation", role_enum, false)
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.prefs.swap_sides = Pref.bool("Swap Sides", false, "The first frame seen of each conversation was the acceptor's, not the initiator's; for captures that start mid conversation")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.prefs.show_session_messages = Pref.bool("Show Session Messages", show.session_messages, "Parse and add Session Messages to protocol tree")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")

omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.prefs.show_application_messages then
    show.application_messages = omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.prefs.show_application_messages
  end
  if show.headers ~= omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.prefs.show_headers then
    show.headers = omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.prefs.show_headers
  end
  if show.padding ~= omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.prefs.show_padding then
    show.padding = omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.prefs.show_padding
  end
  if show.session_messages ~= omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.prefs.show_session_messages then
    show.session_messages = omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.prefs.show_session_messages
  end
  if show.structs ~= omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.prefs.show_structs then
    show.structs = omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.prefs.show_structs
  end
  if nyse_nationalequities_binarygateway_pillarstream_v6_1.timestamp_format ~= omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.prefs.timestamp_format then
    nyse_nationalequities_binarygateway_pillarstream_v6_1.timestamp_format = omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.prefs.timestamp_format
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

-- trim trailing spaces
trim_right_spaces = function(str)
  local finish = str:len()

  while finish > 0 and str:byte(finish) == 0x20 do
    finish = finish - 1
  end

  return str:sub(1, finish)
end


-----------------------------------------------------------------------
-- Nyse NationalEquities BinaryGateway PillarStream 6.1 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Access: Available access on the stream

nyse_nationalequities_binarygateway_pillarstream_v6_1.access = {}

-- Size: Access
nyse_nationalequities_binarygateway_pillarstream_v6_1.access.size = 1

-- Parse: Access
nyse_nationalequities_binarygateway_pillarstream_v6_1.access.parse = TvbRange.uint

-- Display: Access
nyse_nationalequities_binarygateway_pillarstream_v6_1.access.display = function(value)
  return "Access: "..value
end

-- Dissect: Access
nyse_nationalequities_binarygateway_pillarstream_v6_1.access.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.access.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.access.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.access.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.access, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ack Status: Acknowledgement status of the session configuration.

nyse_nationalequities_binarygateway_pillarstream_v6_1.ack_status = {}

-- Size: Ack Status
nyse_nationalequities_binarygateway_pillarstream_v6_1.ack_status.size = 1

-- Parse: Ack Status
nyse_nationalequities_binarygateway_pillarstream_v6_1.ack_status.parse = TvbRange.uint

-- Display: Ack Status
nyse_nationalequities_binarygateway_pillarstream_v6_1.ack_status.labels = {
  [0] = "Ack Status: Unsolicited (0)",
  [1] = "Ack Status: User Request Valid (1)",
  [2] = "Ack Status: User Request Invalid (2)",
}

nyse_nationalequities_binarygateway_pillarstream_v6_1.ack_status.display = function(value)
  return nyse_nationalequities_binarygateway_pillarstream_v6_1.ack_status.labels[value] or "Ack Status: Unknown("..value..")"
end

-- Dissect: Ack Status
nyse_nationalequities_binarygateway_pillarstream_v6_1.ack_status.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.ack_status.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.ack_status.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.ack_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.ack_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ack Type: Acknowledgement type indicating the result or status of the order action.

nyse_nationalequities_binarygateway_pillarstream_v6_1.ack_type = {}

-- Size: Ack Type
nyse_nationalequities_binarygateway_pillarstream_v6_1.ack_type.size = 1

-- Parse: Ack Type
nyse_nationalequities_binarygateway_pillarstream_v6_1.ack_type.parse = TvbRange.uint

-- Display: Ack Type
nyse_nationalequities_binarygateway_pillarstream_v6_1.ack_type.labels = {
  [1] = "Ack Type: New Interest (1)",
  [2] = "Ack Type: Order Priority Update New Id (2)",
  [3] = "Ack Type: Order Priority Update Same Id (3)",
  [4] = "Ack Type: Bulk Cancel Ack (4)",
  [5] = "Ack Type: Pending Cancel (5)",
  [6] = "Ack Type: Pending Replace (6)",
  [7] = "Ack Type: Pending Modify (7)",
  [8] = "Ack Type: Replaced (8)",
  [9] = "Ack Type: Modified (9)",
  [10] = "Ack Type: Eligible For Cross (10)",
  [11] = "Ack Type: Canceled (11)",
  [12] = "Ack Type: Done For Day (12)",
  [13] = "Ack Type: Billable Cancel Add Liquidity (13)",
  [14] = "Ack Type: Billable Cancel Remove Liquidity (14)",
  [15] = "Ack Type: Billable Cancel Sub Dollar Add (15)",
  [16] = "Ack Type: Billable Cancel Sub Dollar Remove (16)",
}

nyse_nationalequities_binarygateway_pillarstream_v6_1.ack_type.display = function(value)
  return nyse_nationalequities_binarygateway_pillarstream_v6_1.ack_type.labels[value] or "Ack Type: Unknown("..value..")"
end

-- Dissect: Ack Type
nyse_nationalequities_binarygateway_pillarstream_v6_1.ack_type.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.ack_type.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.ack_type.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.ack_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.ack_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Adv Risk Range Id: ADV risk range identifier used for the Single Order Maximum Quantity as
-- Percentage of Symbol ADV risk control.

nyse_nationalequities_binarygateway_pillarstream_v6_1.adv_risk_range_id = {}

-- Size: Adv Risk Range Id
nyse_nationalequities_binarygateway_pillarstream_v6_1.adv_risk_range_id.size = 1

-- Parse: Adv Risk Range Id
nyse_nationalequities_binarygateway_pillarstream_v6_1.adv_risk_range_id.parse = TvbRange.uint

-- Display: Adv Risk Range Id
nyse_nationalequities_binarygateway_pillarstream_v6_1.adv_risk_range_id.display = function(value)
  return "Adv Risk Range Id: "..value
end

-- Dissect: Adv Risk Range Id
nyse_nationalequities_binarygateway_pillarstream_v6_1.adv_risk_range_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.adv_risk_range_id.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.adv_risk_range_id.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.adv_risk_range_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.adv_risk_range_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Type: AuctionType enum

nyse_nationalequities_binarygateway_pillarstream_v6_1.auction_type = {}

-- Size: Auction Type
nyse_nationalequities_binarygateway_pillarstream_v6_1.auction_type.size = 1

-- Parse: Auction Type
nyse_nationalequities_binarygateway_pillarstream_v6_1.auction_type.parse = TvbRange.uint

-- Display: Auction Type
nyse_nationalequities_binarygateway_pillarstream_v6_1.auction_type.labels = {
  [0] = "Auction Type: Opening Auction (0)",
  [1] = "Auction Type: Reopening Auction (1)",
  [2] = "Auction Type: Closing Auction (2)",
}

nyse_nationalequities_binarygateway_pillarstream_v6_1.auction_type.display = function(value)
  return nyse_nationalequities_binarygateway_pillarstream_v6_1.auction_type.labels[value] or "Auction Type: Unknown("..value..")"
end

-- Dissect: Auction Type
nyse_nationalequities_binarygateway_pillarstream_v6_1.auction_type.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.auction_type.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.auction_type.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.auction_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.auction_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Blocked By Breach Indicator: Indicates whether the entity is blocked due to a breach.

nyse_nationalequities_binarygateway_pillarstream_v6_1.blocked_by_breach_indicator = {}

-- Size: Blocked By Breach Indicator
nyse_nationalequities_binarygateway_pillarstream_v6_1.blocked_by_breach_indicator.size = 1

-- Parse: Blocked By Breach Indicator
nyse_nationalequities_binarygateway_pillarstream_v6_1.blocked_by_breach_indicator.parse = TvbRange.uint

-- Display: Blocked By Breach Indicator
nyse_nationalequities_binarygateway_pillarstream_v6_1.blocked_by_breach_indicator.labels = {
  [0] = "Blocked By Breach Indicator: Not Blocked (0)",
  [1] = "Blocked By Breach Indicator: Blocked By Breach (1)",
  [2] = "Blocked By Breach Indicator: Blocked By Arb Check (2)",
  [3] = "Blocked By Breach Indicator: Blocked By Intrinsic (3)",
}

nyse_nationalequities_binarygateway_pillarstream_v6_1.blocked_by_breach_indicator.display = function(value)
  return nyse_nationalequities_binarygateway_pillarstream_v6_1.blocked_by_breach_indicator.labels[value] or "Blocked By Breach Indicator: Unknown("..value..")"
end

-- Dissect: Blocked By Breach Indicator
nyse_nationalequities_binarygateway_pillarstream_v6_1.blocked_by_breach_indicator.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.blocked_by_breach_indicator.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.blocked_by_breach_indicator.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.blocked_by_breach_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.blocked_by_breach_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Blocked By Kill Switch Indicator: Indicates whether the entity is blocked by a kill switch.

nyse_nationalequities_binarygateway_pillarstream_v6_1.blocked_by_kill_switch_indicator = {}

-- Size: Blocked By Kill Switch Indicator
nyse_nationalequities_binarygateway_pillarstream_v6_1.blocked_by_kill_switch_indicator.size = 1

-- Parse: Blocked By Kill Switch Indicator
nyse_nationalequities_binarygateway_pillarstream_v6_1.blocked_by_kill_switch_indicator.parse = TvbRange.uint

-- Display: Blocked By Kill Switch Indicator
nyse_nationalequities_binarygateway_pillarstream_v6_1.blocked_by_kill_switch_indicator.labels = {
  [0] = "Blocked By Kill Switch Indicator: Not Blocked (0)",
  [1] = "Blocked By Kill Switch Indicator: Blocked (1)",
}

nyse_nationalequities_binarygateway_pillarstream_v6_1.blocked_by_kill_switch_indicator.display = function(value)
  return nyse_nationalequities_binarygateway_pillarstream_v6_1.blocked_by_kill_switch_indicator.labels[value] or "Blocked By Kill Switch Indicator: Unknown("..value..")"
end

-- Dissect: Blocked By Kill Switch Indicator
nyse_nationalequities_binarygateway_pillarstream_v6_1.blocked_by_kill_switch_indicator.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.blocked_by_kill_switch_indicator.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.blocked_by_kill_switch_indicator.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.blocked_by_kill_switch_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.blocked_by_kill_switch_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bold Designation: NYSE American Options - Session level default for the BOLD setting on all Order
-- and Cancel/Replace requests entered on the session. For all other markets - this field will be
-- treated as filler. Any value specified will not be processed

nyse_nationalequities_binarygateway_pillarstream_v6_1.bold_designation = {}

-- Size: Bold Designation
nyse_nationalequities_binarygateway_pillarstream_v6_1.bold_designation.size = 1

-- Parse: Bold Designation
nyse_nationalequities_binarygateway_pillarstream_v6_1.bold_designation.parse = TvbRange.uint

-- Display: Bold Designation
nyse_nationalequities_binarygateway_pillarstream_v6_1.bold_designation.display = function(value)
  return "Bold Designation: "..value
end

-- Dissect: Bold Designation
nyse_nationalequities_binarygateway_pillarstream_v6_1.bold_designation.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.bold_designation.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.bold_designation.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.bold_designation.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.bold_designation, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Book: Book Name

nyse_nationalequities_binarygateway_pillarstream_v6_1.book = {}

-- Size: Book
nyse_nationalequities_binarygateway_pillarstream_v6_1.book.size = 8

-- Display: Book
nyse_nationalequities_binarygateway_pillarstream_v6_1.book.display = function(value)
  return "Book: "..value
end

-- Dissect: Book
nyse_nationalequities_binarygateway_pillarstream_v6_1.book.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.book.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.book.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.book, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Breach Action Request: Breach Action Request enum

nyse_nationalequities_binarygateway_pillarstream_v6_1.breach_action_request = {}

-- Size: Breach Action Request
nyse_nationalequities_binarygateway_pillarstream_v6_1.breach_action_request.size = 1

-- Parse: Breach Action Request
nyse_nationalequities_binarygateway_pillarstream_v6_1.breach_action_request.parse = TvbRange.uint

-- Display: Breach Action Request
nyse_nationalequities_binarygateway_pillarstream_v6_1.breach_action_request.labels = {
  [0] = "Breach Action Request: Not Applicable (0)",
  [1] = "Breach Action Request: Notifications Only (1)",
  [2] = "Breach Action Request: Cancel Non Auction Orders And Block (2)",
  [3] = "Breach Action Request: Block Only (3)",
}

nyse_nationalequities_binarygateway_pillarstream_v6_1.breach_action_request.display = function(value)
  return nyse_nationalequities_binarygateway_pillarstream_v6_1.breach_action_request.labels[value] or "Breach Action Request: Unknown("..value..")"
end

-- Dissect: Breach Action Request
nyse_nationalequities_binarygateway_pillarstream_v6_1.breach_action_request.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.breach_action_request.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.breach_action_request.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.breach_action_request.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.breach_action_request, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Breach Action Response: Action taken when a risk breach occurs.

nyse_nationalequities_binarygateway_pillarstream_v6_1.breach_action_response = {}

-- Size: Breach Action Response
nyse_nationalequities_binarygateway_pillarstream_v6_1.breach_action_response.size = 1

-- Parse: Breach Action Response
nyse_nationalequities_binarygateway_pillarstream_v6_1.breach_action_response.parse = TvbRange.uint

-- Display: Breach Action Response
nyse_nationalequities_binarygateway_pillarstream_v6_1.breach_action_response.labels = {
  [0] = "Breach Action Response: Not Applicable (0)",
  [1] = "Breach Action Response: Notify Only (1)",
  [2] = "Breach Action Response: Cancel And Block (2)",
  [3] = "Breach Action Response: Block (3)",
}

nyse_nationalequities_binarygateway_pillarstream_v6_1.breach_action_response.display = function(value)
  return nyse_nationalequities_binarygateway_pillarstream_v6_1.breach_action_response.labels[value] or "Breach Action Response: Unknown("..value..")"
end

-- Dissect: Breach Action Response
nyse_nationalequities_binarygateway_pillarstream_v6_1.breach_action_response.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.breach_action_response.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.breach_action_response.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.breach_action_response.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.breach_action_response, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bulk Cancel Type: Cancellation scope and behavior code

nyse_nationalequities_binarygateway_pillarstream_v6_1.bulk_cancel_type = {}

-- Size: Bulk Cancel Type
nyse_nationalequities_binarygateway_pillarstream_v6_1.bulk_cancel_type.size = 1

-- Parse: Bulk Cancel Type
nyse_nationalequities_binarygateway_pillarstream_v6_1.bulk_cancel_type.parse = TvbRange.uint

-- Display: Bulk Cancel Type
nyse_nationalequities_binarygateway_pillarstream_v6_1.bulk_cancel_type.labels = {
  [1] = "Bulk Cancel Type: Session Day Directed (1)",
  [2] = "Bulk Cancel Type: Session All Orders (2)",
  [3] = "Bulk Cancel Type: Session Opening Day Directed (3)",
  [4] = "Bulk Cancel Type: Mpid Opening Day Directed (4)",
  [5] = "Bulk Cancel Type: Mpid Day Directed (5)",
  [6] = "Bulk Cancel Type: Mpid Gtc (6)",
  [7] = "Bulk Cancel Type: Mpid Opening Close (7)",
  [8] = "Bulk Cancel Type: Mpid Day Orders (8)",
  [9] = "Bulk Cancel Type: Mpid Cancel Block New (9)",
  [10] = "Bulk Cancel Type: Mpid Block New (10)",
  [11] = "Bulk Cancel Type: Mpid Unblock New (11)",
  [12] = "Bulk Cancel Type: Mpid Directed Orders (12)",
  [13] = "Bulk Cancel Type: Mpid Capital Commitment (13)",
}

nyse_nationalequities_binarygateway_pillarstream_v6_1.bulk_cancel_type.display = function(value)
  return nyse_nationalequities_binarygateway_pillarstream_v6_1.bulk_cancel_type.labels[value] or "Bulk Cancel Type: Unknown("..value..")"
end

-- Dissect: Bulk Cancel Type
nyse_nationalequities_binarygateway_pillarstream_v6_1.bulk_cancel_type.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.bulk_cancel_type.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.bulk_cancel_type.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.bulk_cancel_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.bulk_cancel_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Buy Dmm Available Qty: All buy DMM shares priced at and higher than the specified Price.

nyse_nationalequities_binarygateway_pillarstream_v6_1.buy_dmm_available_qty = {}

-- Size: Buy Dmm Available Qty
nyse_nationalequities_binarygateway_pillarstream_v6_1.buy_dmm_available_qty.size = 4

-- Parse: Buy Dmm Available Qty
nyse_nationalequities_binarygateway_pillarstream_v6_1.buy_dmm_available_qty.parse = TvbRange.le_uint

-- Display: Buy Dmm Available Qty
nyse_nationalequities_binarygateway_pillarstream_v6_1.buy_dmm_available_qty.display = function(value)
  return "Buy Dmm Available Qty: "..value
end

-- Dissect: Buy Dmm Available Qty
nyse_nationalequities_binarygateway_pillarstream_v6_1.buy_dmm_available_qty.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.buy_dmm_available_qty.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.buy_dmm_available_qty.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.buy_dmm_available_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.buy_dmm_available_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cancel On Disconnect: CancelOnDisconnect enum

nyse_nationalequities_binarygateway_pillarstream_v6_1.cancel_on_disconnect = {}

-- Size: Cancel On Disconnect
nyse_nationalequities_binarygateway_pillarstream_v6_1.cancel_on_disconnect.size = 1

-- Parse: Cancel On Disconnect
nyse_nationalequities_binarygateway_pillarstream_v6_1.cancel_on_disconnect.parse = TvbRange.uint

-- Display: Cancel On Disconnect
nyse_nationalequities_binarygateway_pillarstream_v6_1.cancel_on_disconnect.labels = {
  [0] = "Cancel On Disconnect: Disabled (0)",
  [1] = "Cancel On Disconnect: Enable Day (1)",
  [2] = "Cancel On Disconnect: Enable All (2)",
}

nyse_nationalequities_binarygateway_pillarstream_v6_1.cancel_on_disconnect.display = function(value)
  return nyse_nationalequities_binarygateway_pillarstream_v6_1.cancel_on_disconnect.labels[value] or "Cancel On Disconnect: Unknown("..value..")"
end

-- Dissect: Cancel On Disconnect
nyse_nationalequities_binarygateway_pillarstream_v6_1.cancel_on_disconnect.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.cancel_on_disconnect.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.cancel_on_disconnect.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.cancel_on_disconnect.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.cancel_on_disconnect, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cl Ord Id: Unique ID of the new Order, Cancel/Replace, Cancel, Modify, or Bulk Cancel request as
-- assigned by the firm.

nyse_nationalequities_binarygateway_pillarstream_v6_1.cl_ord_id = {}

-- Size: Cl Ord Id
nyse_nationalequities_binarygateway_pillarstream_v6_1.cl_ord_id.size = 8

-- Parse: Cl Ord Id
nyse_nationalequities_binarygateway_pillarstream_v6_1.cl_ord_id.parse = TvbRange.le_uint64

-- Display: Cl Ord Id
nyse_nationalequities_binarygateway_pillarstream_v6_1.cl_ord_id.display = function(value)
  return "Cl Ord Id: "..value
end

-- Dissect: Cl Ord Id
nyse_nationalequities_binarygateway_pillarstream_v6_1.cl_ord_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.cl_ord_id.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.cl_ord_id.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.cl_ord_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.cl_ord_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Clearing Number: Reserved for future use. Risk Entity – Clearing Number associated with the
-- specified MPID. Populate if applicable.

nyse_nationalequities_binarygateway_pillarstream_v6_1.clearing_number = {}

-- Size: Clearing Number
nyse_nationalequities_binarygateway_pillarstream_v6_1.clearing_number.size = 5

-- Display: Clearing Number
nyse_nationalequities_binarygateway_pillarstream_v6_1.clearing_number.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Clearing Number: No Value"
  end

  return "Clearing Number: "..value
end

-- Dissect: Clearing Number
nyse_nationalequities_binarygateway_pillarstream_v6_1.clearing_number.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.clearing_number.size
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

  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.clearing_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.clearing_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Close On Trade Max Qty: Maximum print quantity for electronic Closing Auction represented in
-- number of shares

nyse_nationalequities_binarygateway_pillarstream_v6_1.close_on_trade_max_qty = {}

-- Size: Close On Trade Max Qty
nyse_nationalequities_binarygateway_pillarstream_v6_1.close_on_trade_max_qty.size = 8

-- Parse: Close On Trade Max Qty
nyse_nationalequities_binarygateway_pillarstream_v6_1.close_on_trade_max_qty.parse = TvbRange.le_uint64

-- Display: Close On Trade Max Qty
nyse_nationalequities_binarygateway_pillarstream_v6_1.close_on_trade_max_qty.display = function(value)
  return "Close On Trade Max Qty: "..value
end

-- Dissect: Close On Trade Max Qty
nyse_nationalequities_binarygateway_pillarstream_v6_1.close_on_trade_max_qty.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.close_on_trade_max_qty.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.close_on_trade_max_qty.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.close_on_trade_max_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.close_on_trade_max_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Count Calculation: Current calculated count for applicable risk controls.

nyse_nationalequities_binarygateway_pillarstream_v6_1.count_calculation = {}

-- Size: Count Calculation
nyse_nationalequities_binarygateway_pillarstream_v6_1.count_calculation.size = 4

-- Parse: Count Calculation
nyse_nationalequities_binarygateway_pillarstream_v6_1.count_calculation.parse = TvbRange.le_uint

-- Display: Count Calculation
nyse_nationalequities_binarygateway_pillarstream_v6_1.count_calculation.display = function(value)
  return "Count Calculation: "..value
end

-- Dissect: Count Calculation
nyse_nationalequities_binarygateway_pillarstream_v6_1.count_calculation.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.count_calculation.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.count_calculation.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.count_calculation.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.count_calculation, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Count Limit: Count

nyse_nationalequities_binarygateway_pillarstream_v6_1.count_limit = {}

-- Size: Count Limit
nyse_nationalequities_binarygateway_pillarstream_v6_1.count_limit.size = 4

-- Parse: Count Limit
nyse_nationalequities_binarygateway_pillarstream_v6_1.count_limit.parse = TvbRange.le_int

-- Display: Count Limit
nyse_nationalequities_binarygateway_pillarstream_v6_1.count_limit.display = function(value)
  return "Count Limit: "..value
end

-- Dissect: Count Limit
nyse_nationalequities_binarygateway_pillarstream_v6_1.count_limit.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.count_limit.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.count_limit.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.count_limit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.count_limit, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cum Qty: Cumulative quantity executed for the order.

nyse_nationalequities_binarygateway_pillarstream_v6_1.cum_qty = {}

-- Size: Cum Qty
nyse_nationalequities_binarygateway_pillarstream_v6_1.cum_qty.size = 4

-- Parse: Cum Qty
nyse_nationalequities_binarygateway_pillarstream_v6_1.cum_qty.parse = TvbRange.le_uint

-- Display: Cum Qty
nyse_nationalequities_binarygateway_pillarstream_v6_1.cum_qty.display = function(value)
  return "Cum Qty: "..value
end

-- Dissect: Cum Qty
nyse_nationalequities_binarygateway_pillarstream_v6_1.cum_qty.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.cum_qty.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.cum_qty.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.cum_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.cum_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Deal Id: Unique identifier of a transaction assigned by the Exchange.

nyse_nationalequities_binarygateway_pillarstream_v6_1.deal_id = {}

-- Size: Deal Id
nyse_nationalequities_binarygateway_pillarstream_v6_1.deal_id.size = 8

-- Parse: Deal Id
nyse_nationalequities_binarygateway_pillarstream_v6_1.deal_id.parse = TvbRange.le_uint64

-- Display: Deal Id
nyse_nationalequities_binarygateway_pillarstream_v6_1.deal_id.display = function(value)
  return "Deal Id: "..value
end

-- Dissect: Deal Id
nyse_nationalequities_binarygateway_pillarstream_v6_1.deal_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.deal_id.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.deal_id.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.deal_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.deal_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Deliver To Comp Id: Not applicable.

nyse_nationalequities_binarygateway_pillarstream_v6_1.deliver_to_comp_id = {}

-- Size: Deliver To Comp Id
nyse_nationalequities_binarygateway_pillarstream_v6_1.deliver_to_comp_id.size = 5

-- Display: Deliver To Comp Id
nyse_nationalequities_binarygateway_pillarstream_v6_1.deliver_to_comp_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Deliver To Comp Id: No Value"
  end

  return "Deliver To Comp Id: "..value
end

-- Dissect: Deliver To Comp Id
nyse_nationalequities_binarygateway_pillarstream_v6_1.deliver_to_comp_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.deliver_to_comp_id.size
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

  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.deliver_to_comp_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.deliver_to_comp_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Dmm Allocated Qty: Allocated quantity for the auction trade.

nyse_nationalequities_binarygateway_pillarstream_v6_1.dmm_allocated_qty = {}

-- Size: Dmm Allocated Qty
nyse_nationalequities_binarygateway_pillarstream_v6_1.dmm_allocated_qty.size = 4

-- Parse: Dmm Allocated Qty
nyse_nationalequities_binarygateway_pillarstream_v6_1.dmm_allocated_qty.parse = TvbRange.le_uint

-- Display: Dmm Allocated Qty
nyse_nationalequities_binarygateway_pillarstream_v6_1.dmm_allocated_qty.display = function(value)
  return "Dmm Allocated Qty: "..value
end

-- Dissect: Dmm Allocated Qty
nyse_nationalequities_binarygateway_pillarstream_v6_1.dmm_allocated_qty.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.dmm_allocated_qty.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.dmm_allocated_qty.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.dmm_allocated_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.dmm_allocated_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Dmm Available Qty: DMM available quantity for auction-related actions.

nyse_nationalequities_binarygateway_pillarstream_v6_1.dmm_available_qty = {}

-- Size: Dmm Available Qty
nyse_nationalequities_binarygateway_pillarstream_v6_1.dmm_available_qty.size = 4

-- Parse: Dmm Available Qty
nyse_nationalequities_binarygateway_pillarstream_v6_1.dmm_available_qty.parse = TvbRange.le_uint

-- Display: Dmm Available Qty
nyse_nationalequities_binarygateway_pillarstream_v6_1.dmm_available_qty.display = function(value)
  return "Dmm Available Qty: "..value
end

-- Dissect: Dmm Available Qty
nyse_nationalequities_binarygateway_pillarstream_v6_1.dmm_available_qty.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.dmm_available_qty.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.dmm_available_qty.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.dmm_available_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.dmm_available_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Dmm Reject Reason: Optional reject reason displayed on DBK GUI when ManualResponseType=2.
-- Printable ASCII only.

nyse_nationalequities_binarygateway_pillarstream_v6_1.dmm_reject_reason = {}

-- Size: Dmm Reject Reason
nyse_nationalequities_binarygateway_pillarstream_v6_1.dmm_reject_reason.size = 20

-- Display: Dmm Reject Reason
nyse_nationalequities_binarygateway_pillarstream_v6_1.dmm_reject_reason.display = function(value)
  return "Dmm Reject Reason: "..value
end

-- Dissect: Dmm Reject Reason
nyse_nationalequities_binarygateway_pillarstream_v6_1.dmm_reject_reason.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.dmm_reject_reason.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.dmm_reject_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.dmm_reject_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Dmm Requested Qty: Requested quantity associated with the manual action.

nyse_nationalequities_binarygateway_pillarstream_v6_1.dmm_requested_qty = {}

-- Size: Dmm Requested Qty
nyse_nationalequities_binarygateway_pillarstream_v6_1.dmm_requested_qty.size = 4

-- Parse: Dmm Requested Qty
nyse_nationalequities_binarygateway_pillarstream_v6_1.dmm_requested_qty.parse = TvbRange.le_uint

-- Display: Dmm Requested Qty
nyse_nationalequities_binarygateway_pillarstream_v6_1.dmm_requested_qty.display = function(value)
  return "Dmm Requested Qty: "..value
end

-- Dissect: Dmm Requested Qty
nyse_nationalequities_binarygateway_pillarstream_v6_1.dmm_requested_qty.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.dmm_requested_qty.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.dmm_requested_qty.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.dmm_requested_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.dmm_requested_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Dmm Unit Num: DMM Unit Identification Number

nyse_nationalequities_binarygateway_pillarstream_v6_1.dmm_unit_num = {}

-- Size: Dmm Unit Num
nyse_nationalequities_binarygateway_pillarstream_v6_1.dmm_unit_num.size = 3

-- Display: Dmm Unit Num
nyse_nationalequities_binarygateway_pillarstream_v6_1.dmm_unit_num.display = function(value)
  return "Dmm Unit Num: "..value
end

-- Dissect: Dmm Unit Num
nyse_nationalequities_binarygateway_pillarstream_v6_1.dmm_unit_num.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.dmm_unit_num.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.dmm_unit_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.dmm_unit_num, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Effective Time: Reserved for future use

nyse_nationalequities_binarygateway_pillarstream_v6_1.effective_time = {}

-- Size: Effective Time
nyse_nationalequities_binarygateway_pillarstream_v6_1.effective_time.size = 8

-- Parse: Effective Time
nyse_nationalequities_binarygateway_pillarstream_v6_1.effective_time.parse = TvbRange.le_uint64

-- Dissect: Effective Time
nyse_nationalequities_binarygateway_pillarstream_v6_1.effective_time.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.effective_time.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.effective_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.effective_time
  if nyse_nationalequities_binarygateway_pillarstream_v6_1.timestamp_format == 3 then field = omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.effective_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- End Seq: End sequence (ignored for write request)

nyse_nationalequities_binarygateway_pillarstream_v6_1.end_seq = {}

-- Size: End Seq
nyse_nationalequities_binarygateway_pillarstream_v6_1.end_seq.size = 8

-- Parse: End Seq
nyse_nationalequities_binarygateway_pillarstream_v6_1.end_seq.parse = TvbRange.le_uint64

-- Display: End Seq
nyse_nationalequities_binarygateway_pillarstream_v6_1.end_seq.display = function(value)
  return "End Seq: "..value
end

-- Dissect: End Seq
nyse_nationalequities_binarygateway_pillarstream_v6_1.end_seq.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.end_seq.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.end_seq.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.end_seq.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.end_seq, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Imbalance Side: Imbalance side enum

nyse_nationalequities_binarygateway_pillarstream_v6_1.imbalance_side = {}

-- Size: Imbalance Side
nyse_nationalequities_binarygateway_pillarstream_v6_1.imbalance_side.size = 1

-- Parse: Imbalance Side
nyse_nationalequities_binarygateway_pillarstream_v6_1.imbalance_side.parse = TvbRange.uint

-- Display: Imbalance Side
nyse_nationalequities_binarygateway_pillarstream_v6_1.imbalance_side.labels = {
  [0] = "Imbalance Side: No Imbalance (0)",
  [1] = "Imbalance Side: Buy Imbalance (1)",
  [2] = "Imbalance Side: Sell Imbalance (2)",
}

nyse_nationalequities_binarygateway_pillarstream_v6_1.imbalance_side.display = function(value)
  return nyse_nationalequities_binarygateway_pillarstream_v6_1.imbalance_side.labels[value] or "Imbalance Side: Unknown("..value..")"
end

-- Dissect: Imbalance Side
nyse_nationalequities_binarygateway_pillarstream_v6_1.imbalance_side.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.imbalance_side.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.imbalance_side.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.imbalance_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.imbalance_side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Imbalance Volume: Unpaired better-priced shares relative to Price, excluding DMM.

nyse_nationalequities_binarygateway_pillarstream_v6_1.imbalance_volume = {}

-- Size: Imbalance Volume
nyse_nationalequities_binarygateway_pillarstream_v6_1.imbalance_volume.size = 4

-- Parse: Imbalance Volume
nyse_nationalequities_binarygateway_pillarstream_v6_1.imbalance_volume.parse = TvbRange.le_uint

-- Display: Imbalance Volume
nyse_nationalequities_binarygateway_pillarstream_v6_1.imbalance_volume.display = function(value)
  return "Imbalance Volume: "..value
end

-- Dissect: Imbalance Volume
nyse_nationalequities_binarygateway_pillarstream_v6_1.imbalance_volume.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.imbalance_volume.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.imbalance_volume.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.imbalance_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.imbalance_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Intraday Sell Short Qty: Number of shares to mark as Sell Short for applicable ManualActionTypes.
-- Populate 0 when not applicable.

nyse_nationalequities_binarygateway_pillarstream_v6_1.intraday_sell_short_qty = {}

-- Size: Intraday Sell Short Qty
nyse_nationalequities_binarygateway_pillarstream_v6_1.intraday_sell_short_qty.size = 4

-- Parse: Intraday Sell Short Qty
nyse_nationalequities_binarygateway_pillarstream_v6_1.intraday_sell_short_qty.parse = TvbRange.le_uint

-- Display: Intraday Sell Short Qty
nyse_nationalequities_binarygateway_pillarstream_v6_1.intraday_sell_short_qty.display = function(value)
  return "Intraday Sell Short Qty: "..value
end

-- Dissect: Intraday Sell Short Qty
nyse_nationalequities_binarygateway_pillarstream_v6_1.intraday_sell_short_qty.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.intraday_sell_short_qty.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.intraday_sell_short_qty.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.intraday_sell_short_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.intraday_sell_short_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Introducing Badge Id: NYSE Floor DMM supervisor badge when ManualOverride is 1 or 2.

nyse_nationalequities_binarygateway_pillarstream_v6_1.introducing_badge_id = {}

-- Size: Introducing Badge Id
nyse_nationalequities_binarygateway_pillarstream_v6_1.introducing_badge_id.size = 4

-- Display: Introducing Badge Id
nyse_nationalequities_binarygateway_pillarstream_v6_1.introducing_badge_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Introducing Badge Id: No Value"
  end

  return "Introducing Badge Id: "..value
end

-- Dissect: Introducing Badge Id
nyse_nationalequities_binarygateway_pillarstream_v6_1.introducing_badge_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.introducing_badge_id.size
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

  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.introducing_badge_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.introducing_badge_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ioc Attribution: IOC Attribution enum

nyse_nationalequities_binarygateway_pillarstream_v6_1.ioc_attribution = {}

-- Size: Ioc Attribution
nyse_nationalequities_binarygateway_pillarstream_v6_1.ioc_attribution.size = 1

-- Parse: Ioc Attribution
nyse_nationalequities_binarygateway_pillarstream_v6_1.ioc_attribution.parse = TvbRange.uint

-- Display: Ioc Attribution
nyse_nationalequities_binarygateway_pillarstream_v6_1.ioc_attribution.labels = {
  [0] = "Ioc Attribution: Not Applicable (0)",
  [1] = "Ioc Attribution: Include Ioc Orders (1)",
  [2] = "Ioc Attribution: Exclude Ioc Orders (2)",
}

nyse_nationalequities_binarygateway_pillarstream_v6_1.ioc_attribution.display = function(value)
  return nyse_nationalequities_binarygateway_pillarstream_v6_1.ioc_attribution.labels[value] or "Ioc Attribution: Unknown("..value..")"
end

-- Dissect: Ioc Attribution
nyse_nationalequities_binarygateway_pillarstream_v6_1.ioc_attribution.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.ioc_attribution.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.ioc_attribution.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.ioc_attribution.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.ioc_attribution, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Px: Price of current partial fill or fill message.

nyse_nationalequities_binarygateway_pillarstream_v6_1.last_px = {}

-- Size: Last Px
nyse_nationalequities_binarygateway_pillarstream_v6_1.last_px.size = 8

-- Parse: Last Px
nyse_nationalequities_binarygateway_pillarstream_v6_1.last_px.parse = TvbRange.le_int64

-- Display: Last Px
nyse_nationalequities_binarygateway_pillarstream_v6_1.last_px.display = function(value)
  return "Last Px: "..value
end

-- Translate: Last Px
nyse_nationalequities_binarygateway_pillarstream_v6_1.last_px.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Last Px
nyse_nationalequities_binarygateway_pillarstream_v6_1.last_px.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.last_px.size
  local range = buffer(offset, length)
  local raw = nyse_nationalequities_binarygateway_pillarstream_v6_1.last_px.parse(range)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.last_px.translate(raw)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.last_px.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.last_px, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Qty: Quantity of the current partial fill or fill.

nyse_nationalequities_binarygateway_pillarstream_v6_1.last_qty = {}

-- Size: Last Qty
nyse_nationalequities_binarygateway_pillarstream_v6_1.last_qty.size = 4

-- Parse: Last Qty
nyse_nationalequities_binarygateway_pillarstream_v6_1.last_qty.parse = TvbRange.le_uint

-- Display: Last Qty
nyse_nationalequities_binarygateway_pillarstream_v6_1.last_qty.display = function(value)
  return "Last Qty: "..value
end

-- Dissect: Last Qty
nyse_nationalequities_binarygateway_pillarstream_v6_1.last_qty.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.last_qty.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.last_qty.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.last_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.last_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leaves Qty: Remaining quantity open on the order.

nyse_nationalequities_binarygateway_pillarstream_v6_1.leaves_qty = {}

-- Size: Leaves Qty
nyse_nationalequities_binarygateway_pillarstream_v6_1.leaves_qty.size = 4

-- Parse: Leaves Qty
nyse_nationalequities_binarygateway_pillarstream_v6_1.leaves_qty.parse = TvbRange.le_uint

-- Display: Leaves Qty
nyse_nationalequities_binarygateway_pillarstream_v6_1.leaves_qty.display = function(value)
  return "Leaves Qty: "..value
end

-- Dissect: Leaves Qty
nyse_nationalequities_binarygateway_pillarstream_v6_1.leaves_qty.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.leaves_qty.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.leaves_qty.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.leaves_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.leaves_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Liquidity Indicator: Liquidity indicator for partial fills and fills.

nyse_nationalequities_binarygateway_pillarstream_v6_1.liquidity_indicator = {}

-- Size: Liquidity Indicator
nyse_nationalequities_binarygateway_pillarstream_v6_1.liquidity_indicator.size = 4

-- Display: Liquidity Indicator
nyse_nationalequities_binarygateway_pillarstream_v6_1.liquidity_indicator.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Liquidity Indicator: No Value"
  end

  return "Liquidity Indicator: "..value
end

-- Dissect: Liquidity Indicator
nyse_nationalequities_binarygateway_pillarstream_v6_1.liquidity_indicator.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.liquidity_indicator.size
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

  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.liquidity_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.liquidity_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Listed Mic: Market Identifier Code (MIC) of primary market.

nyse_nationalequities_binarygateway_pillarstream_v6_1.listed_mic = {}

-- Size: Listed Mic
nyse_nationalequities_binarygateway_pillarstream_v6_1.listed_mic.size = 4

-- Display: Listed Mic
nyse_nationalequities_binarygateway_pillarstream_v6_1.listed_mic.display = function(value)
  return "Listed Mic: "..value
end

-- Dissect: Listed Mic
nyse_nationalequities_binarygateway_pillarstream_v6_1.listed_mic.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.listed_mic.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.listed_mic.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.listed_mic, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Lmocp: Listing Market Official Closing Price

nyse_nationalequities_binarygateway_pillarstream_v6_1.lmocp = {}

-- Size: Lmocp
nyse_nationalequities_binarygateway_pillarstream_v6_1.lmocp.size = 8

-- Parse: Lmocp
nyse_nationalequities_binarygateway_pillarstream_v6_1.lmocp.parse = TvbRange.le_int64

-- Display: Lmocp
nyse_nationalequities_binarygateway_pillarstream_v6_1.lmocp.display = function(value)
  return "Lmocp: "..value
end

-- Translate: Lmocp
nyse_nationalequities_binarygateway_pillarstream_v6_1.lmocp.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Lmocp
nyse_nationalequities_binarygateway_pillarstream_v6_1.lmocp.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.lmocp.size
  local range = buffer(offset, length)
  local raw = nyse_nationalequities_binarygateway_pillarstream_v6_1.lmocp.parse(range)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.lmocp.translate(raw)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.lmocp.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.lmocp, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Locate Broker: For orders with Side of Sell Short, Sell Short Exempt, Cross Short, and Cross
-- Short Exempt, identifies which broker has loaned the stock to settle the short sale.

nyse_nationalequities_binarygateway_pillarstream_v6_1.locate_broker = {}

-- Size: Locate Broker
nyse_nationalequities_binarygateway_pillarstream_v6_1.locate_broker.size = 4

-- Display: Locate Broker
nyse_nationalequities_binarygateway_pillarstream_v6_1.locate_broker.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Locate Broker: No Value"
  end

  return "Locate Broker: "..value
end

-- Dissect: Locate Broker
nyse_nationalequities_binarygateway_pillarstream_v6_1.locate_broker.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.locate_broker.size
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

  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.locate_broker.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.locate_broker, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Locate Reqd U 81: 0 = No LocateReqd or not applicable. Orders with Side of Sell Short, Sell Short
-- Exempt, Cross Short, or Cross Short Exempt must be entered with LocateReqd = 0 or will be
-- rejected.

nyse_nationalequities_binarygateway_pillarstream_v6_1.locate_reqd_u_81 = {}

-- Size: Locate Reqd U 81
nyse_nationalequities_binarygateway_pillarstream_v6_1.locate_reqd_u_81.size = 1

-- Parse: Locate Reqd U 81
nyse_nationalequities_binarygateway_pillarstream_v6_1.locate_reqd_u_81.parse = TvbRange.uint

-- Display: Locate Reqd U 81
nyse_nationalequities_binarygateway_pillarstream_v6_1.locate_reqd_u_81.labels = {
  [0] = "Locate Reqd U 81: No Locate Reqd (0)",
  [1] = "Locate Reqd U 81: Locate Reqd For Ssh Orders (1)",
}

nyse_nationalequities_binarygateway_pillarstream_v6_1.locate_reqd_u_81.display = function(value)
  return nyse_nationalequities_binarygateway_pillarstream_v6_1.locate_reqd_u_81.labels[value] or "Locate Reqd U 81: Unknown("..value..")"
end

-- Dissect: Locate Reqd U 81
nyse_nationalequities_binarygateway_pillarstream_v6_1.locate_reqd_u_81.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.locate_reqd_u_81.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.locate_reqd_u_81.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.locate_reqd_u_81.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.locate_reqd_u_81, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Luldmpv: Numeric value of the Minimum Price Variation for LULD bands for securities belonging to
-- the MPVClass.

nyse_nationalequities_binarygateway_pillarstream_v6_1.luldmpv = {}

-- Size: Luldmpv
nyse_nationalequities_binarygateway_pillarstream_v6_1.luldmpv.size = 8

-- Parse: Luldmpv
nyse_nationalequities_binarygateway_pillarstream_v6_1.luldmpv.parse = TvbRange.le_int64

-- Display: Luldmpv
nyse_nationalequities_binarygateway_pillarstream_v6_1.luldmpv.display = function(value)
  return "Luldmpv: "..value
end

-- Translate: Luldmpv
nyse_nationalequities_binarygateway_pillarstream_v6_1.luldmpv.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Luldmpv
nyse_nationalequities_binarygateway_pillarstream_v6_1.luldmpv.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.luldmpv.size
  local range = buffer(offset, length)
  local raw = nyse_nationalequities_binarygateway_pillarstream_v6_1.luldmpv.parse(range)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.luldmpv.translate(raw)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.luldmpv.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.luldmpv, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Manual Action Type: Type of manual action performed by the DMM.

nyse_nationalequities_binarygateway_pillarstream_v6_1.manual_action_type = {}

-- Size: Manual Action Type
nyse_nationalequities_binarygateway_pillarstream_v6_1.manual_action_type.size = 1

-- Parse: Manual Action Type
nyse_nationalequities_binarygateway_pillarstream_v6_1.manual_action_type.parse = TvbRange.uint

-- Display: Manual Action Type
nyse_nationalequities_binarygateway_pillarstream_v6_1.manual_action_type.labels = {
  [1] = "Manual Action Type: New Manual Dmm Order (1)",
  [2] = "Manual Action Type: Reduce Manual Dmm Qty (2)",
  [3] = "Manual Action Type: Opening Auction (3)",
  [4] = "Manual Action Type: Reopening Auction (4)",
  [5] = "Manual Action Type: Closing Auction (5)",
  [6] = "Manual Action Type: Manual Cross (6)",
  [7] = "Manual Action Type: Cancel All Manual Orders (7)",
}

nyse_nationalequities_binarygateway_pillarstream_v6_1.manual_action_type.display = function(value)
  return nyse_nationalequities_binarygateway_pillarstream_v6_1.manual_action_type.labels[value] or "Manual Action Type: Unknown("..value..")"
end

-- Dissect: Manual Action Type
nyse_nationalequities_binarygateway_pillarstream_v6_1.manual_action_type.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.manual_action_type.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.manual_action_type.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.manual_action_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.manual_action_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Manual Override: Indicates whether a DBK GUI manual override occurred.

nyse_nationalequities_binarygateway_pillarstream_v6_1.manual_override = {}

-- Size: Manual Override
nyse_nationalequities_binarygateway_pillarstream_v6_1.manual_override.size = 1

-- Parse: Manual Override
nyse_nationalequities_binarygateway_pillarstream_v6_1.manual_override.parse = TvbRange.uint

-- Display: Manual Override
nyse_nationalequities_binarygateway_pillarstream_v6_1.manual_override.labels = {
  [0] = "Manual Override: Not Applicable (0)",
  [1] = "Manual Override: Alert (1)",
  [2] = "Manual Override: Position Marking (2)",
}

nyse_nationalequities_binarygateway_pillarstream_v6_1.manual_override.display = function(value)
  return nyse_nationalequities_binarygateway_pillarstream_v6_1.manual_override.labels[value] or "Manual Override: Unknown("..value..")"
end

-- Dissect: Manual Override
nyse_nationalequities_binarygateway_pillarstream_v6_1.manual_override.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.manual_override.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.manual_override.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.manual_override.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.manual_override, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Manual Override Reason: Optional reason provided for a manual override.

nyse_nationalequities_binarygateway_pillarstream_v6_1.manual_override_reason = {}

-- Size: Manual Override Reason
nyse_nationalequities_binarygateway_pillarstream_v6_1.manual_override_reason.size = 20

-- Display: Manual Override Reason
nyse_nationalequities_binarygateway_pillarstream_v6_1.manual_override_reason.display = function(value)
  return "Manual Override Reason: "..value
end

-- Dissect: Manual Override Reason
nyse_nationalequities_binarygateway_pillarstream_v6_1.manual_override_reason.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.manual_override_reason.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.manual_override_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.manual_override_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Manual Response Type: Response type: 1=Approve Manual Action Request, 2=Reject Manual Action
-- Request.

nyse_nationalequities_binarygateway_pillarstream_v6_1.manual_response_type = {}

-- Size: Manual Response Type
nyse_nationalequities_binarygateway_pillarstream_v6_1.manual_response_type.size = 1

-- Parse: Manual Response Type
nyse_nationalequities_binarygateway_pillarstream_v6_1.manual_response_type.parse = TvbRange.uint

-- Display: Manual Response Type
nyse_nationalequities_binarygateway_pillarstream_v6_1.manual_response_type.labels = {
  [1] = "Manual Response Type: Approve Manual Action Request (1)",
  [2] = "Manual Response Type: Reject Manual Action Request (2)",
}

nyse_nationalequities_binarygateway_pillarstream_v6_1.manual_response_type.display = function(value)
  return nyse_nationalequities_binarygateway_pillarstream_v6_1.manual_response_type.labels[value] or "Manual Response Type: Unknown("..value..")"
end

-- Dissect: Manual Response Type
nyse_nationalequities_binarygateway_pillarstream_v6_1.manual_response_type.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.manual_response_type.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.manual_response_type.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.manual_response_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.manual_response_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Maker: Character representation of the market maker.

nyse_nationalequities_binarygateway_pillarstream_v6_1.market_maker = {}

-- Size: Market Maker
nyse_nationalequities_binarygateway_pillarstream_v6_1.market_maker.size = 10

-- Display: Market Maker
nyse_nationalequities_binarygateway_pillarstream_v6_1.market_maker.display = function(value)
  return "Market Maker: "..value
end

-- Dissect: Market Maker
nyse_nationalequities_binarygateway_pillarstream_v6_1.market_maker.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.market_maker.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.market_maker.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.market_maker, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Maker NUL: Risk Entity. Options Market Maker identifier – alphanumeric MMID associated
-- with the specified MPID. Populate if applicable.

nyse_nationalequities_binarygateway_pillarstream_v6_1.market_maker_nul = {}

-- Size: Market Maker NUL
nyse_nationalequities_binarygateway_pillarstream_v6_1.market_maker_nul.size = 10

-- Display: Market Maker NUL
nyse_nationalequities_binarygateway_pillarstream_v6_1.market_maker_nul.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Market Maker NUL: No Value"
  end

  return "Market Maker NUL: "..value
end

-- Dissect: Market Maker NUL
nyse_nationalequities_binarygateway_pillarstream_v6_1.market_maker_nul.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.market_maker_nul.size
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

  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.market_maker_nul.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.market_maker_nul, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Max Floor: 0 = No MaxFloor

nyse_nationalequities_binarygateway_pillarstream_v6_1.max_floor = {}

-- Size: Max Floor
nyse_nationalequities_binarygateway_pillarstream_v6_1.max_floor.size = 4

-- Parse: Max Floor
nyse_nationalequities_binarygateway_pillarstream_v6_1.max_floor.parse = TvbRange.le_uint

-- Display: Max Floor
nyse_nationalequities_binarygateway_pillarstream_v6_1.max_floor.display = function(value)
  return "Max Floor: "..value
end

-- Dissect: Max Floor
nyse_nationalequities_binarygateway_pillarstream_v6_1.max_floor.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.max_floor.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.max_floor.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.max_floor.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.max_floor, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Max Order Quantity: Maximum allowable order quantity for the session.

nyse_nationalequities_binarygateway_pillarstream_v6_1.max_order_quantity = {}

-- Size: Max Order Quantity
nyse_nationalequities_binarygateway_pillarstream_v6_1.max_order_quantity.size = 4

-- Parse: Max Order Quantity
nyse_nationalequities_binarygateway_pillarstream_v6_1.max_order_quantity.parse = TvbRange.le_uint

-- Display: Max Order Quantity
nyse_nationalequities_binarygateway_pillarstream_v6_1.max_order_quantity.display = function(value)
  return "Max Order Quantity: "..value
end

-- Dissect: Max Order Quantity
nyse_nationalequities_binarygateway_pillarstream_v6_1.max_order_quantity.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.max_order_quantity.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.max_order_quantity.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.max_order_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.max_order_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Median Volume: Depth Guidelines - the symbol’s median adjusted volume for Trailing Period;
-- minimum is 1 round lot

nyse_nationalequities_binarygateway_pillarstream_v6_1.median_volume = {}

-- Size: Median Volume
nyse_nationalequities_binarygateway_pillarstream_v6_1.median_volume.size = 8

-- Parse: Median Volume
nyse_nationalequities_binarygateway_pillarstream_v6_1.median_volume.parse = TvbRange.le_uint64

-- Display: Median Volume
nyse_nationalequities_binarygateway_pillarstream_v6_1.median_volume.display = function(value)
  return "Median Volume: "..value
end

-- Dissect: Median Volume
nyse_nationalequities_binarygateway_pillarstream_v6_1.median_volume.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.median_volume.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.median_volume.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.median_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.median_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mic: Market Identifier Code of the connected market.

nyse_nationalequities_binarygateway_pillarstream_v6_1.mic = {}

-- Size: Mic
nyse_nationalequities_binarygateway_pillarstream_v6_1.mic.size = 4

-- Display: Mic
nyse_nationalequities_binarygateway_pillarstream_v6_1.mic.labels = {
  ["ARCX"] = "Mic: Nyse Arca Equities (ARCX)",
  ["XASE"] = "Mic: Nyse American Equities (XASE)",
  ["XCHI"] = "Mic: Nyse Texas Equities (XCHI)",
  ["XCIS"] = "Mic: Nyse National Equities (XCIS)",
  ["XNYS"] = "Mic: Nyse Equities (XNYS)",
}

nyse_nationalequities_binarygateway_pillarstream_v6_1.mic.display = function(value)
  return nyse_nationalequities_binarygateway_pillarstream_v6_1.mic.labels[value] or "Mic: Unknown("..value..")"
end

-- Dissect: Mic
nyse_nationalequities_binarygateway_pillarstream_v6_1.mic.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.mic.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.mic.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.mic, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Min Qty: 0 = no MinQty Otherwise, Must be ≥ Round Lot and ≤ OrderQty

nyse_nationalequities_binarygateway_pillarstream_v6_1.min_qty = {}

-- Size: Min Qty
nyse_nationalequities_binarygateway_pillarstream_v6_1.min_qty.size = 4

-- Parse: Min Qty
nyse_nationalequities_binarygateway_pillarstream_v6_1.min_qty.parse = TvbRange.le_uint

-- Display: Min Qty
nyse_nationalequities_binarygateway_pillarstream_v6_1.min_qty.display = function(value)
  return "Min Qty: "..value
end

-- Dissect: Min Qty
nyse_nationalequities_binarygateway_pillarstream_v6_1.min_qty.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.min_qty.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.min_qty.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.min_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.min_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mmid: This value represents the integer representation of a Market Maker, LMM, SLP, SLMM or DMM,
-- agreed upon between the firm and the Exchange

nyse_nationalequities_binarygateway_pillarstream_v6_1.mmid = {}

-- Size: Mmid
nyse_nationalequities_binarygateway_pillarstream_v6_1.mmid.size = 4

-- Parse: Mmid
nyse_nationalequities_binarygateway_pillarstream_v6_1.mmid.parse = TvbRange.le_uint

-- Display: Mmid
nyse_nationalequities_binarygateway_pillarstream_v6_1.mmid.display = function(value)
  return "Mmid: "..value
end

-- Dissect: Mmid
nyse_nationalequities_binarygateway_pillarstream_v6_1.mmid.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.mmid.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.mmid.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.mmid.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.mmid, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mode: Mode requested

nyse_nationalequities_binarygateway_pillarstream_v6_1.mode = {}

-- Size: Mode
nyse_nationalequities_binarygateway_pillarstream_v6_1.mode.size = 1

-- Parse: Mode
nyse_nationalequities_binarygateway_pillarstream_v6_1.mode.parse = TvbRange.uint

-- Display: Mode
nyse_nationalequities_binarygateway_pillarstream_v6_1.mode.display = function(value)
  return "Mode: "..value
end

-- Dissect: Mode
nyse_nationalequities_binarygateway_pillarstream_v6_1.mode.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.mode.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.mode.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.mode.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.mode, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mpid: Firm Identifier – MPID.

nyse_nationalequities_binarygateway_pillarstream_v6_1.mpid = {}

-- Size: Mpid
nyse_nationalequities_binarygateway_pillarstream_v6_1.mpid.size = 4

-- Display: Mpid
nyse_nationalequities_binarygateway_pillarstream_v6_1.mpid.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Mpid: No Value"
  end

  return "Mpid: "..value
end

-- Dissect: Mpid
nyse_nationalequities_binarygateway_pillarstream_v6_1.mpid.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.mpid.size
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

  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.mpid.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.mpid, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mpid Status: Indicates the status of the MPID

nyse_nationalequities_binarygateway_pillarstream_v6_1.mpid_status = {}

-- Size: Mpid Status
nyse_nationalequities_binarygateway_pillarstream_v6_1.mpid_status.size = 1

-- Parse: Mpid Status
nyse_nationalequities_binarygateway_pillarstream_v6_1.mpid_status.parse = TvbRange.uint

-- Display: Mpid Status
nyse_nationalequities_binarygateway_pillarstream_v6_1.mpid_status.labels = {
  [1] = "Mpid Status: Active (1)",
  [2] = "Mpid Status: Inactive (2)",
  [3] = "Mpid Status: Prospect (3)",
}

nyse_nationalequities_binarygateway_pillarstream_v6_1.mpid_status.display = function(value)
  return nyse_nationalequities_binarygateway_pillarstream_v6_1.mpid_status.labels[value] or "Mpid Status: Unknown("..value..")"
end

-- Dissect: Mpid Status
nyse_nationalequities_binarygateway_pillarstream_v6_1.mpid_status.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.mpid_status.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.mpid_status.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.mpid_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.mpid_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- MPSubID 1: Customer defined – identifies specific entity/trading desk of customer firm.

nyse_nationalequities_binarygateway_pillarstream_v6_1.mpsubid_1 = {}

-- Size: MPSubID 1
nyse_nationalequities_binarygateway_pillarstream_v6_1.mpsubid_1.size = 1

-- Parse: MPSubID 1
nyse_nationalequities_binarygateway_pillarstream_v6_1.mpsubid_1.parse = TvbRange.string

-- Display: MPSubID 1
nyse_nationalequities_binarygateway_pillarstream_v6_1.mpsubid_1.display = function(value)
  return "MPSubID 1: "..value
end

-- Dissect: MPSubID 1
nyse_nationalequities_binarygateway_pillarstream_v6_1.mpsubid_1.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.mpsubid_1.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.mpsubid_1.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.mpsubid_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.mpsubid_1, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- MPSubID 4: Risk Entity – SubID associated with the specified MPID. Populate if applicable.

nyse_nationalequities_binarygateway_pillarstream_v6_1.mpsubid_4 = {}

-- Size: MPSubID 4
nyse_nationalequities_binarygateway_pillarstream_v6_1.mpsubid_4.size = 4

-- Display: MPSubID 4
nyse_nationalequities_binarygateway_pillarstream_v6_1.mpsubid_4.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "MPSubID 4: No Value"
  end

  return "MPSubID 4: "..value
end

-- Dissect: MPSubID 4
nyse_nationalequities_binarygateway_pillarstream_v6_1.mpsubid_4.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.mpsubid_4.size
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

  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.mpsubid_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.mpsubid_4, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mpv Class Id: Identification number assigned to the MPV class.

nyse_nationalequities_binarygateway_pillarstream_v6_1.mpv_class_id = {}

-- Size: Mpv Class Id
nyse_nationalequities_binarygateway_pillarstream_v6_1.mpv_class_id.size = 2

-- Parse: Mpv Class Id
nyse_nationalequities_binarygateway_pillarstream_v6_1.mpv_class_id.parse = TvbRange.le_uint

-- Display: Mpv Class Id
nyse_nationalequities_binarygateway_pillarstream_v6_1.mpv_class_id.display = function(value)
  return "Mpv Class Id: "..value
end

-- Dissect: Mpv Class Id
nyse_nationalequities_binarygateway_pillarstream_v6_1.mpv_class_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.mpv_class_id.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.mpv_class_id.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.mpv_class_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.mpv_class_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mpv Class Name: Name of the Minimum Price Variant (MPV) Class.

nyse_nationalequities_binarygateway_pillarstream_v6_1.mpv_class_name = {}

-- Size: Mpv Class Name
nyse_nationalequities_binarygateway_pillarstream_v6_1.mpv_class_name.size = 20

-- Display: Mpv Class Name
nyse_nationalequities_binarygateway_pillarstream_v6_1.mpv_class_name.display = function(value)
  return "Mpv Class Name: "..value
end

-- Dissect: Mpv Class Name
nyse_nationalequities_binarygateway_pillarstream_v6_1.mpv_class_name.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.mpv_class_name.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.mpv_class_name.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.mpv_class_name, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mpv Level Name: Name of the Minimum Price Variant (MPV) Level. Naming convention includes the
-- MPVClassName

nyse_nationalequities_binarygateway_pillarstream_v6_1.mpv_level_name = {}

-- Size: Mpv Level Name
nyse_nationalequities_binarygateway_pillarstream_v6_1.mpv_level_name.size = 24

-- Display: Mpv Level Name
nyse_nationalequities_binarygateway_pillarstream_v6_1.mpv_level_name.display = function(value)
  return "Mpv Level Name: "..value
end

-- Dissect: Mpv Level Name
nyse_nationalequities_binarygateway_pillarstream_v6_1.mpv_level_name.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.mpv_level_name.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.mpv_level_name.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.mpv_level_name, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Msg Length: Total message length, including this header

nyse_nationalequities_binarygateway_pillarstream_v6_1.msg_length = {}

-- Size: Msg Length
nyse_nationalequities_binarygateway_pillarstream_v6_1.msg_length.size = 2

-- Parse: Msg Length
nyse_nationalequities_binarygateway_pillarstream_v6_1.msg_length.parse = TvbRange.le_uint

-- Display: Msg Length
nyse_nationalequities_binarygateway_pillarstream_v6_1.msg_length.display = function(value)
  return "Msg Length: "..value
end

-- Dissect: Msg Length
nyse_nationalequities_binarygateway_pillarstream_v6_1.msg_length.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.msg_length.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.msg_length.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.msg_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.msg_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Msg Type: Pillar stream message type

nyse_nationalequities_binarygateway_pillarstream_v6_1.msg_type = {}

-- Size: Msg Type
nyse_nationalequities_binarygateway_pillarstream_v6_1.msg_type.size = 2

-- Parse: Msg Type
nyse_nationalequities_binarygateway_pillarstream_v6_1.msg_type.parse = TvbRange.le_uint

-- Display: Msg Type
nyse_nationalequities_binarygateway_pillarstream_v6_1.msg_type.display = function(value)
  if value == 0x0201 then
    return "Msg Type: Login (0x0201)"
  end
  if value == 0x0202 then
    return "Msg Type: Login Response (0x0202)"
  end
  if value == 0x0203 then
    return "Msg Type: Stream Avail (0x0203)"
  end
  if value == 0x0204 then
    return "Msg Type: Heartbeat (0x0204)"
  end
  if value == 0x0205 then
    return "Msg Type: Open (0x0205)"
  end
  if value == 0x0206 then
    return "Msg Type: Open Response (0x0206)"
  end
  if value == 0x0207 then
    return "Msg Type: Close (0x0207)"
  end
  if value == 0x0208 then
    return "Msg Type: Close Response (0x0208)"
  end
  if value == 0x0905 then
    return "Msg Type: Seq Msg (0x0905)"
  end

  return "Msg Type: Unknown("..string.format("0x%04X", value)..")"
end

-- Dissect: Msg Type
nyse_nationalequities_binarygateway_pillarstream_v6_1.msg_type.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.msg_type.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.msg_type.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.msg_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.msg_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Next Seq: Next sequence number

nyse_nationalequities_binarygateway_pillarstream_v6_1.next_seq = {}

-- Size: Next Seq
nyse_nationalequities_binarygateway_pillarstream_v6_1.next_seq.size = 8

-- Parse: Next Seq
nyse_nationalequities_binarygateway_pillarstream_v6_1.next_seq.parse = TvbRange.le_uint64

-- Display: Next Seq
nyse_nationalequities_binarygateway_pillarstream_v6_1.next_seq.display = function(value)
  return "Next Seq: "..value
end

-- Dissect: Next Seq
nyse_nationalequities_binarygateway_pillarstream_v6_1.next_seq.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.next_seq.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.next_seq.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.next_seq.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.next_seq, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Nyse Symbol: NYSE/XDP Market Data symbology.

nyse_nationalequities_binarygateway_pillarstream_v6_1.nyse_symbol = {}

-- Size: Nyse Symbol
nyse_nationalequities_binarygateway_pillarstream_v6_1.nyse_symbol.size = 24

-- Display: Nyse Symbol
nyse_nationalequities_binarygateway_pillarstream_v6_1.nyse_symbol.display = function(value)
  return "Nyse Symbol: "..value
end

-- Dissect: Nyse Symbol
nyse_nationalequities_binarygateway_pillarstream_v6_1.nyse_symbol.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.nyse_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.nyse_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.nyse_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Offset Price: 0 = No OffsetPrice. Otherwise, value must be: - For Market Peg order - equal to or
-- multiple of 0.01 - For Retail Price Improvement order (optional modifier on NYSE only) - equal to
-- or multiple of 0.001

nyse_nationalequities_binarygateway_pillarstream_v6_1.offset_price = {}

-- Size: Offset Price
nyse_nationalequities_binarygateway_pillarstream_v6_1.offset_price.size = 8

-- Parse: Offset Price
nyse_nationalequities_binarygateway_pillarstream_v6_1.offset_price.parse = TvbRange.le_int64

-- Display: Offset Price
nyse_nationalequities_binarygateway_pillarstream_v6_1.offset_price.display = function(value)
  return "Offset Price: "..value
end

-- Translate: Offset Price
nyse_nationalequities_binarygateway_pillarstream_v6_1.offset_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Offset Price
nyse_nationalequities_binarygateway_pillarstream_v6_1.offset_price.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.offset_price.size
  local range = buffer(offset, length)
  local raw = nyse_nationalequities_binarygateway_pillarstream_v6_1.offset_price.parse(range)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.offset_price.translate(raw)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.offset_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.offset_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Open On Trade Max Qty: Maximum print quantity for electronic Opening/Re-opening Auction
-- represented in number of shares

nyse_nationalequities_binarygateway_pillarstream_v6_1.open_on_trade_max_qty = {}

-- Size: Open On Trade Max Qty
nyse_nationalequities_binarygateway_pillarstream_v6_1.open_on_trade_max_qty.size = 8

-- Parse: Open On Trade Max Qty
nyse_nationalequities_binarygateway_pillarstream_v6_1.open_on_trade_max_qty.parse = TvbRange.le_uint64

-- Display: Open On Trade Max Qty
nyse_nationalequities_binarygateway_pillarstream_v6_1.open_on_trade_max_qty.display = function(value)
  return "Open On Trade Max Qty: "..value
end

-- Dissect: Open On Trade Max Qty
nyse_nationalequities_binarygateway_pillarstream_v6_1.open_on_trade_max_qty.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.open_on_trade_max_qty.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.open_on_trade_max_qty.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.open_on_trade_max_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.open_on_trade_max_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Id: Unique order identifier assigned by the Exchange.

nyse_nationalequities_binarygateway_pillarstream_v6_1.order_id = {}

-- Size: Order Id
nyse_nationalequities_binarygateway_pillarstream_v6_1.order_id.size = 8

-- Parse: Order Id
nyse_nationalequities_binarygateway_pillarstream_v6_1.order_id.parse = TvbRange.le_uint64

-- Display: Order Id
nyse_nationalequities_binarygateway_pillarstream_v6_1.order_id.display = function(value)
  return "Order Id: "..value
end

-- Dissect: Order Id
nyse_nationalequities_binarygateway_pillarstream_v6_1.order_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.order_id.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.order_id.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.order_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Priority Update Ack Subscription: OrderPriorityUpdateAckSubscription enum

nyse_nationalequities_binarygateway_pillarstream_v6_1.order_priority_update_ack_subscription = {}

-- Size: Order Priority Update Ack Subscription
nyse_nationalequities_binarygateway_pillarstream_v6_1.order_priority_update_ack_subscription.size = 1

-- Parse: Order Priority Update Ack Subscription
nyse_nationalequities_binarygateway_pillarstream_v6_1.order_priority_update_ack_subscription.parse = TvbRange.uint

-- Display: Order Priority Update Ack Subscription
nyse_nationalequities_binarygateway_pillarstream_v6_1.order_priority_update_ack_subscription.labels = {
  [0] = "Order Priority Update Ack Subscription: Not Subscribed (0)",
  [1] = "Order Priority Update Ack Subscription: Receive Unsolicited Ack (1)",
}

nyse_nationalequities_binarygateway_pillarstream_v6_1.order_priority_update_ack_subscription.display = function(value)
  return nyse_nationalequities_binarygateway_pillarstream_v6_1.order_priority_update_ack_subscription.labels[value] or "Order Priority Update Ack Subscription: Unknown("..value..")"
end

-- Dissect: Order Priority Update Ack Subscription
nyse_nationalequities_binarygateway_pillarstream_v6_1.order_priority_update_ack_subscription.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.order_priority_update_ack_subscription.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.order_priority_update_ack_subscription.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.order_priority_update_ack_subscription.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.order_priority_update_ack_subscription, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Qty: 1 - 999,999,999

nyse_nationalequities_binarygateway_pillarstream_v6_1.order_qty = {}

-- Size: Order Qty
nyse_nationalequities_binarygateway_pillarstream_v6_1.order_qty.size = 4

-- Parse: Order Qty
nyse_nationalequities_binarygateway_pillarstream_v6_1.order_qty.parse = TvbRange.le_uint

-- Display: Order Qty
nyse_nationalequities_binarygateway_pillarstream_v6_1.order_qty.display = function(value)
  return "Order Qty: "..value
end

-- Dissect: Order Qty
nyse_nationalequities_binarygateway_pillarstream_v6_1.order_qty.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.order_qty.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.order_qty.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.order_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.order_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Orig Cl Ord Id: Refers to the ClOrdID of a previously entered order.

nyse_nationalequities_binarygateway_pillarstream_v6_1.orig_cl_ord_id = {}

-- Size: Orig Cl Ord Id
nyse_nationalequities_binarygateway_pillarstream_v6_1.orig_cl_ord_id.size = 8

-- Parse: Orig Cl Ord Id
nyse_nationalequities_binarygateway_pillarstream_v6_1.orig_cl_ord_id.parse = TvbRange.le_uint64

-- Display: Orig Cl Ord Id
nyse_nationalequities_binarygateway_pillarstream_v6_1.orig_cl_ord_id.display = function(value)
  return "Orig Cl Ord Id: "..value
end

-- Dissect: Orig Cl Ord Id
nyse_nationalequities_binarygateway_pillarstream_v6_1.orig_cl_ord_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.orig_cl_ord_id.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.orig_cl_ord_id.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.orig_cl_ord_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.orig_cl_ord_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Paired Qty: Paired shares at the specified Price, excluding DMM.

nyse_nationalequities_binarygateway_pillarstream_v6_1.paired_qty = {}

-- Size: Paired Qty
nyse_nationalequities_binarygateway_pillarstream_v6_1.paired_qty.size = 4

-- Parse: Paired Qty
nyse_nationalequities_binarygateway_pillarstream_v6_1.paired_qty.parse = TvbRange.le_uint

-- Display: Paired Qty
nyse_nationalequities_binarygateway_pillarstream_v6_1.paired_qty.display = function(value)
  return "Paired Qty: "..value
end

-- Dissect: Paired Qty
nyse_nationalequities_binarygateway_pillarstream_v6_1.paired_qty.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.paired_qty.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.paired_qty.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.paired_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.paired_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Participant Type: Identifies the participant type.

nyse_nationalequities_binarygateway_pillarstream_v6_1.participant_type = {}

-- Size: Participant Type
nyse_nationalequities_binarygateway_pillarstream_v6_1.participant_type.size = 1

-- Parse: Participant Type
nyse_nationalequities_binarygateway_pillarstream_v6_1.participant_type.parse = TvbRange.uint

-- Display: Participant Type
nyse_nationalequities_binarygateway_pillarstream_v6_1.participant_type.labels = {
  [1] = "Participant Type: Customer (1)",
  [2] = "Participant Type: Market Maker (2)",
  [3] = "Participant Type: Dmm (3)",
  [4] = "Participant Type: Slp (4)",
  [5] = "Participant Type: Floor Broker (5)",
}

nyse_nationalequities_binarygateway_pillarstream_v6_1.participant_type.display = function(value)
  return nyse_nationalequities_binarygateway_pillarstream_v6_1.participant_type.labels[value] or "Participant Type: Unknown("..value..")"
end

-- Dissect: Participant Type
nyse_nationalequities_binarygateway_pillarstream_v6_1.participant_type.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.participant_type.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.participant_type.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.participant_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.participant_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Password: User password in plain text

nyse_nationalequities_binarygateway_pillarstream_v6_1.password = {}

-- Size: Password
nyse_nationalequities_binarygateway_pillarstream_v6_1.password.size = 32

-- Display: Password
nyse_nationalequities_binarygateway_pillarstream_v6_1.password.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Password: No Value"
  end

  return "Password: "..value
end

-- Dissect: Password
nyse_nationalequities_binarygateway_pillarstream_v6_1.password.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.password.size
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

  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.password.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.password, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Percentage Limit: Percentage (%). Must be specified for RiskControlTypes: Activity-based –
-- Percentage; Limit Order Price Protection – Custom Limits; Single Order Maximum Quantity as
-- Percentage of Symbol ADV. For other RiskControlTypes set to 0.

nyse_nationalequities_binarygateway_pillarstream_v6_1.percentage_limit = {}

-- Size: Percentage Limit
nyse_nationalequities_binarygateway_pillarstream_v6_1.percentage_limit.size = 4

-- Parse: Percentage Limit
nyse_nationalequities_binarygateway_pillarstream_v6_1.percentage_limit.parse = TvbRange.le_int

-- Display: Percentage Limit
nyse_nationalequities_binarygateway_pillarstream_v6_1.percentage_limit.display = function(value)
  return "Percentage Limit: "..value
end

-- Dissect: Percentage Limit
nyse_nationalequities_binarygateway_pillarstream_v6_1.percentage_limit.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.percentage_limit.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.percentage_limit.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.percentage_limit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.percentage_limit, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Post: NYSE Trading Floor Location

nyse_nationalequities_binarygateway_pillarstream_v6_1.post = {}

-- Size: Post
nyse_nationalequities_binarygateway_pillarstream_v6_1.post.size = 2

-- Display: Post
nyse_nationalequities_binarygateway_pillarstream_v6_1.post.display = function(value)
  return "Post: "..value
end

-- Dissect: Post
nyse_nationalequities_binarygateway_pillarstream_v6_1.post.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.post.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.post.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.post, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ppp 1: Depth Guidelines - the symbol’s Price Participation Point 1 for the trade date

nyse_nationalequities_binarygateway_pillarstream_v6_1.ppp_1 = {}

-- Size: Ppp 1
nyse_nationalequities_binarygateway_pillarstream_v6_1.ppp_1.size = 8

-- Parse: Ppp 1
nyse_nationalequities_binarygateway_pillarstream_v6_1.ppp_1.parse = TvbRange.le_int64

-- Display: Ppp 1
nyse_nationalequities_binarygateway_pillarstream_v6_1.ppp_1.display = function(value)
  return "Ppp 1: "..value
end

-- Translate: Ppp 1
nyse_nationalequities_binarygateway_pillarstream_v6_1.ppp_1.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Ppp 1
nyse_nationalequities_binarygateway_pillarstream_v6_1.ppp_1.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.ppp_1.size
  local range = buffer(offset, length)
  local raw = nyse_nationalequities_binarygateway_pillarstream_v6_1.ppp_1.parse(range)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.ppp_1.translate(raw)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.ppp_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.ppp_1, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ppp 2: Depth Guidelines - the symbol’s Price Participation Point 2 for the trade date

nyse_nationalequities_binarygateway_pillarstream_v6_1.ppp_2 = {}

-- Size: Ppp 2
nyse_nationalequities_binarygateway_pillarstream_v6_1.ppp_2.size = 8

-- Parse: Ppp 2
nyse_nationalequities_binarygateway_pillarstream_v6_1.ppp_2.parse = TvbRange.le_int64

-- Display: Ppp 2
nyse_nationalequities_binarygateway_pillarstream_v6_1.ppp_2.display = function(value)
  return "Ppp 2: "..value
end

-- Translate: Ppp 2
nyse_nationalequities_binarygateway_pillarstream_v6_1.ppp_2.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Ppp 2
nyse_nationalequities_binarygateway_pillarstream_v6_1.ppp_2.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.ppp_2.size
  local range = buffer(offset, length)
  local raw = nyse_nationalequities_binarygateway_pillarstream_v6_1.ppp_2.parse(range)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.ppp_2.translate(raw)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.ppp_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.ppp_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ppp 3: Depth Guidelines - the symbol’s Price Participation Point 3 for the trade date

nyse_nationalequities_binarygateway_pillarstream_v6_1.ppp_3 = {}

-- Size: Ppp 3
nyse_nationalequities_binarygateway_pillarstream_v6_1.ppp_3.size = 8

-- Parse: Ppp 3
nyse_nationalequities_binarygateway_pillarstream_v6_1.ppp_3.parse = TvbRange.le_int64

-- Display: Ppp 3
nyse_nationalequities_binarygateway_pillarstream_v6_1.ppp_3.display = function(value)
  return "Ppp 3: "..value
end

-- Translate: Ppp 3
nyse_nationalequities_binarygateway_pillarstream_v6_1.ppp_3.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Ppp 3
nyse_nationalequities_binarygateway_pillarstream_v6_1.ppp_3.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.ppp_3.size
  local range = buffer(offset, length)
  local raw = nyse_nationalequities_binarygateway_pillarstream_v6_1.ppp_3.parse(range)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.ppp_3.translate(raw)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.ppp_3.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.ppp_3, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Pre Liquidity Indicator: Indicator describing the order’s potential to establish or join a
-- displayed market.

nyse_nationalequities_binarygateway_pillarstream_v6_1.pre_liquidity_indicator = {}

-- Size: Pre Liquidity Indicator
nyse_nationalequities_binarygateway_pillarstream_v6_1.pre_liquidity_indicator.size = 4

-- Display: Pre Liquidity Indicator
nyse_nationalequities_binarygateway_pillarstream_v6_1.pre_liquidity_indicator.labels = {
  ["0"] = "Pre Liquidity Indicator: None (0)",
  ["1"] = "Pre Liquidity Indicator: Candidate For Display (1)",
  ["4"] = "Pre Liquidity Indicator: Join Nbbo Candidate (4)",
  ["5"] = "Pre Liquidity Indicator: Set Nbbo Candidate (5)",
}

nyse_nationalequities_binarygateway_pillarstream_v6_1.pre_liquidity_indicator.display = function(value)
  return nyse_nationalequities_binarygateway_pillarstream_v6_1.pre_liquidity_indicator.labels[value] or "Pre Liquidity Indicator: Unknown("..value..")"
end

-- Dissect: Pre Liquidity Indicator
nyse_nationalequities_binarygateway_pillarstream_v6_1.pre_liquidity_indicator.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.pre_liquidity_indicator.size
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

  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.pre_liquidity_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.pre_liquidity_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price: 0.000001-999999.999999

nyse_nationalequities_binarygateway_pillarstream_v6_1.price = {}

-- Size: Price
nyse_nationalequities_binarygateway_pillarstream_v6_1.price.size = 8

-- Parse: Price
nyse_nationalequities_binarygateway_pillarstream_v6_1.price.parse = TvbRange.le_int64

-- Display: Price
nyse_nationalequities_binarygateway_pillarstream_v6_1.price.display = function(value)
  return "Price: "..value
end

-- Translate: Price
nyse_nationalequities_binarygateway_pillarstream_v6_1.price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Price
nyse_nationalequities_binarygateway_pillarstream_v6_1.price.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.price.size
  local range = buffer(offset, length)
  local raw = nyse_nationalequities_binarygateway_pillarstream_v6_1.price.parse(range)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.price.translate(raw)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Scale: 0=no decimals; interpret as integer. 2=two decimals; interpret with two decimals
-- (e.g., USDLimit=25 with PriceScale=2 represents $0.25). Must be specified for Limit Order Price
-- Protection - Custom Limits and applied to USDLimit; otherwise set to 0.

nyse_nationalequities_binarygateway_pillarstream_v6_1.price_scale = {}

-- Size: Price Scale
nyse_nationalequities_binarygateway_pillarstream_v6_1.price_scale.size = 1

-- Parse: Price Scale
nyse_nationalequities_binarygateway_pillarstream_v6_1.price_scale.parse = TvbRange.uint

-- Display: Price Scale
nyse_nationalequities_binarygateway_pillarstream_v6_1.price_scale.labels = {
  [0] = "Price Scale: No Decimals (0)",
  [2] = "Price Scale: Two Decimals (2)",
}

nyse_nationalequities_binarygateway_pillarstream_v6_1.price_scale.display = function(value)
  return nyse_nationalequities_binarygateway_pillarstream_v6_1.price_scale.labels[value] or "Price Scale: Unknown("..value..")"
end

-- Dissect: Price Scale
nyse_nationalequities_binarygateway_pillarstream_v6_1.price_scale.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.price_scale.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.price_scale.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.price_scale.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.price_scale, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quoting Mpv: Numeric value of the Quoting Minimum Price Variation for the MPVLevel and Price
-- defined in this message.

nyse_nationalequities_binarygateway_pillarstream_v6_1.quoting_mpv = {}

-- Size: Quoting Mpv
nyse_nationalequities_binarygateway_pillarstream_v6_1.quoting_mpv.size = 8

-- Parse: Quoting Mpv
nyse_nationalequities_binarygateway_pillarstream_v6_1.quoting_mpv.parse = TvbRange.le_int64

-- Display: Quoting Mpv
nyse_nationalequities_binarygateway_pillarstream_v6_1.quoting_mpv.display = function(value)
  return "Quoting Mpv: "..value
end

-- Translate: Quoting Mpv
nyse_nationalequities_binarygateway_pillarstream_v6_1.quoting_mpv.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Quoting Mpv
nyse_nationalequities_binarygateway_pillarstream_v6_1.quoting_mpv.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.quoting_mpv.size
  local range = buffer(offset, length)
  local raw = nyse_nationalequities_binarygateway_pillarstream_v6_1.quoting_mpv.parse(range)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.quoting_mpv.translate(raw)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.quoting_mpv.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.quoting_mpv, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Rd Seq: Depth Guidelines - the symbol’s Relevant Depth Sequence size for the trade date

nyse_nationalequities_binarygateway_pillarstream_v6_1.rd_seq = {}

-- Size: Rd Seq
nyse_nationalequities_binarygateway_pillarstream_v6_1.rd_seq.size = 8

-- Parse: Rd Seq
nyse_nationalequities_binarygateway_pillarstream_v6_1.rd_seq.parse = TvbRange.le_uint64

-- Display: Rd Seq
nyse_nationalequities_binarygateway_pillarstream_v6_1.rd_seq.display = function(value)
  return "Rd Seq: "..value
end

-- Dissect: Rd Seq
nyse_nationalequities_binarygateway_pillarstream_v6_1.rd_seq.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.rd_seq.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.rd_seq.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.rd_seq.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.rd_seq, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reason Code: Matching engine reason code qualifying the event that produced the message.

nyse_nationalequities_binarygateway_pillarstream_v6_1.reason_code = {}

-- Size: Reason Code
nyse_nationalequities_binarygateway_pillarstream_v6_1.reason_code.size = 2

-- Parse: Reason Code
nyse_nationalequities_binarygateway_pillarstream_v6_1.reason_code.parse = TvbRange.le_uint

-- Display: Reason Code
nyse_nationalequities_binarygateway_pillarstream_v6_1.reason_code.labels = {
  [0] = "Reason Code: Ok (0)",
  [1] = "Reason Code: Invalid Sender Comp Id (1)",
  [2] = "Reason Code: Invalid Sender Sub Id (2)",
  [3] = "Reason Code: Invalid Sending Time (3)",
  [4] = "Reason Code: Invalid Target Comp Id (4)",
  [5] = "Reason Code: Invalid Target Sub Id (5)",
  [6] = "Reason Code: Invalid On Behalf Of Comp Id (6)",
  [7] = "Reason Code: Invalid On Behalf Of Sub Id (7)",
  [8] = "Reason Code: Invalid Deliver To Comp Id (8)",
  [9] = "Reason Code: Invalid Deliver To Sub Id (9)",
  [10] = "Reason Code: Invalid Account (10)",
  [11] = "Reason Code: Invalid Cl Ord Id (11)",
  [12] = "Reason Code: Invalid Exec Inst (12)",
  [13] = "Reason Code: Invalid Id Source (13)",
  [14] = "Reason Code: Invalid Order Qty (14)",
  [15] = "Reason Code: Invalid Ord Type (15)",
  [16] = "Reason Code: Invalid Price (16)",
  [17] = "Reason Code: Invalid Order Capacity (17)",
  [18] = "Reason Code: Invalid Security Id (18)",
  [19] = "Reason Code: Invalid Side (19)",
  [20] = "Reason Code: Invalid Symbol Series (20)",
  [21] = "Reason Code: Invalid Text (21)",
  [22] = "Reason Code: Invalid Time In Force (22)",
  [23] = "Reason Code: Invalid Settlement Type (23)",
  [24] = "Reason Code: Invalid Fut Sett Date (24)",
  [25] = "Reason Code: Invalid Symbol Sfx (25)",
  [26] = "Reason Code: Invalid Open Close (26)",
  [27] = "Reason Code: Invalid Stop Px (27)",
  [28] = "Reason Code: Invalid Client Id (28)",
  [29] = "Reason Code: Invalid Min Qty (29)",
  [30] = "Reason Code: Invalid Max Floor (30)",
  [31] = "Reason Code: Invalid Locate Reqd (31)",
  [32] = "Reason Code: Invalid Expire Time (32)",
  [33] = "Reason Code: Invalid Security Type (33)",
  [34] = "Reason Code: Invalid Maturity Month Year (34)",
  [35] = "Reason Code: Invalid Put Or Call (35)",
  [36] = "Reason Code: Invalid Strike Price (36)",
  [37] = "Reason Code: Invalid Covered Or Uncovered (37)",
  [38] = "Reason Code: Invalid Customer Or Firm (38)",
  [39] = "Reason Code: Invalid Maturity Day (39)",
  [40] = "Reason Code: Invalid Peg Difference (40)",
  [41] = "Reason Code: Invalid Sellers Days (41)",
  [42] = "Reason Code: Invalid Trading Session Id (42)",
  [43] = "Reason Code: Invalid No Trading Sessions (43)",
  [44] = "Reason Code: Invalid Discretion Inst (44)",
  [45] = "Reason Code: Invalid Discretion Offset (45)",
  [46] = "Reason Code: Invalid Price Type (46)",
  [47] = "Reason Code: Invalid Clearing Firm (47)",
  [48] = "Reason Code: Invalid Clearing Account (48)",
  [49] = "Reason Code: Invalid Party Id (49)",
  [50] = "Reason Code: Invalid Optional Data (50)",
  [51] = "Reason Code: Invalid Cross Id (51)",
  [52] = "Reason Code: Invalid Strategy Indicator (52)",
  [53] = "Reason Code: Invalid Trade Id (53)",
  [54] = "Reason Code: Invalid No Self Trade (54)",
  [55] = "Reason Code: Invalid Cap Strategy (55)",
  [56] = "Reason Code: Invalid Special Ord Type (56)",
  [57] = "Reason Code: Invalid Routing Inst (57)",
  [58] = "Reason Code: Invalid Offset Price (58)",
  [59] = "Reason Code: Invalid Extended Exec Inst (59)",
  [60] = "Reason Code: Invalid Introducing Badge Id (60)",
  [61] = "Reason Code: Invalid Bill To (61)",
  [62] = "Reason Code: Invalid Parent Firm Cl Ord Id (62)",
  [63] = "Reason Code: Invalid Parent Firm Exchange Ord Id (63)",
  [64] = "Reason Code: Invalid Parent Firm (64)",
  [65] = "Reason Code: Invalid Interest Type (65)",
  [66] = "Reason Code: Invalid Display Ind (66)",
  [67] = "Reason Code: Invalid Peg Ind (67)",
  [68] = "Reason Code: Invalid Ceiling Floor Price (68)",
  [69] = "Reason Code: Invalid Min Peg Qty (69)",
  [70] = "Reason Code: Invalid D Order Auction Price (70)",
  [71] = "Reason Code: Invalid Disc Max Vol (71)",
  [72] = "Reason Code: Invalid Dics Route Ind (72)",
  [73] = "Reason Code: Invalid Minimum Trigger Vol Mtv (73)",
  [74] = "Reason Code: Invalid Attributed Quote (74)",
  [75] = "Reason Code: Invalid Proactive If Locked (75)",
  [76] = "Reason Code: System Not Available (76)",
  [77] = "Reason Code: System Full Meng Rate Exceeded (77)",
  [78] = "Reason Code: Throttle Reject (78)",
  [79] = "Reason Code: Symbol Series Halted (79)",
  [80] = "Reason Code: No Symbolseries Permission (80)",
  [81] = "Reason Code: Price Too Far Outside (81)",
  [82] = "Reason Code: Mwcb Halt (82)",
  [83] = "Reason Code: Market Closed (83)",
  [84] = "Reason Code: Symbolseries Closed (84)",
  [85] = "Reason Code: Luld Cancel Instruction (85)",
  [86] = "Reason Code: No Price Slide Inst During Ssr (86)",
  [87] = "Reason Code: Invalid Stock Leg Give Up (87)",
  [88] = "Reason Code: Invalid No Legs (88)",
  [89] = "Reason Code: Invalid Leg Position Effect (89)",
  [90] = "Reason Code: Invalid Leg Symbol Field (90)",
  [91] = "Reason Code: Invalid Leg Cfi Code (91)",
  [92] = "Reason Code: Invalid Leg Maturity Date (92)",
  [93] = "Reason Code: Invalid Leg Strike Price (93)",
  [94] = "Reason Code: Invalid Leg Contract Multiplier (94)",
  [95] = "Reason Code: Invalid Leg Ratio Qty (95)",
  [96] = "Reason Code: Invalid Leg Side (96)",
  [97] = "Reason Code: Invalid Leg Ref Id (97)",
  [98] = "Reason Code: Unsupported Order Type (98)",
  [99] = "Reason Code: Urout (99)",
  [100] = "Reason Code: Primary Market Not Available (100)",
  [101] = "Reason Code: No Nbbopbbo For Peg (101)",
  [102] = "Reason Code: No Market For Market Order (102)",
  [103] = "Reason Code: Marketable Price (103)",
  [104] = "Reason Code: Done For Day (104)",
  [105] = "Reason Code: Credit Limit Violation (105)",
  [106] = "Reason Code: Cancel Remaining Ioc (106)",
  [107] = "Reason Code: Too Late To Cancel (107)",
  [108] = "Reason Code: Invalid Poss Resend (108)",
  [109] = "Reason Code: Cancel Pending (109)",
  [110] = "Reason Code: Symbol Series Already Opened (110)",
  [111] = "Reason Code: Firm Bulk Cancel (111)",
  [112] = "Reason Code: On Behalf Of Comp Id Blocked (112)",
  [113] = "Reason Code: Clearing Firm Blocked (113)",
  [114] = "Reason Code: Cancel Replace Pending (114)",
  [115] = "Reason Code: Modify Pending (115)",
  [116] = "Reason Code: Cannot Flip Imbalance (116)",
  [117] = "Reason Code: Cannot Increase Imbalance (117)",
  [118] = "Reason Code: Pending Cancel Imbalance Freeze (118)",
  [119] = "Reason Code: Pending Replace Imbalance Freeze (119)",
  [120] = "Reason Code: Pending Modify Imbalance Freeze (120)",
  [121] = "Reason Code: Pending Cancel Routed Interest (121)",
  [122] = "Reason Code: Pending Replace Routed Interest (122)",
  [123] = "Reason Code: Pending Modify Routed Interest (123)",
  [124] = "Reason Code: Pending Auction Running (124)",
  [125] = "Reason Code: Duplicative Order Check (125)",
  [126] = "Reason Code: Cancelled By Exchange (126)",
  [127] = "Reason Code: New Order (127)",
  [128] = "Reason Code: Fill (128)",
  [129] = "Reason Code: Partial Fill (129)",
  [130] = "Reason Code: Reduced (130)",
  [131] = "Reason Code: Replaced (131)",
  [132] = "Reason Code: No Market For Cross (132)",
  [133] = "Reason Code: Stp Cancel (133)",
  [134] = "Reason Code: Invalid Poss Dupe (134)",
  [135] = "Reason Code: Tpid Blocked (135)",
  [136] = "Reason Code: Invalid Bulk Cancel (136)",
  [137] = "Reason Code: Pending Bulk Cancel (137)",
  [138] = "Reason Code: Symbol Series Not Open (138)",
  [139] = "Reason Code: Symbol Series Suspended (139)",
  [140] = "Reason Code: Symbol Ipo Halt (140)",
  [141] = "Reason Code: Invld Inst During Imbalance Freeze (141)",
  [142] = "Reason Code: Invld Inst After Cutoff Time (142)",
  [143] = "Reason Code: Cancelled By Primary Market (143)",
  [144] = "Reason Code: Pending Imbalance Freeze (144)",
  [145] = "Reason Code: No Rlp Permission (145)",
  [146] = "Reason Code: Invalid Instruction For Io Cs (146)",
  [147] = "Reason Code: System Full Cg Rate Exceeded (147)",
  [148] = "Reason Code: Pending Cancel Auction Running (148)",
  [149] = "Reason Code: Pending Modify Auction Running (149)",
  [150] = "Reason Code: Pending Replace Auction Running (150)",
  [151] = "Reason Code: Invld Inst For Pending Order (151)",
  [152] = "Reason Code: Ssh Price Below Nbb On Iso (152)",
  [153] = "Reason Code: Ioc Received While Auction Running (153)",
  [154] = "Reason Code: Pending Session Transition (154)",
  [155] = "Reason Code: Pending Cancel Session Transition (155)",
  [156] = "Reason Code: Pending Modify Session Transition (156)",
  [157] = "Reason Code: Pending Replace Session Transition (157)",
  [158] = "Reason Code: Invalid For Tick Pilot (158)",
  [159] = "Reason Code: Invalid Mmid (159)",
  [160] = "Reason Code: Invalid Mpid (160)",
  [161] = "Reason Code: Invalid Cancel Instead Of Reprice (161)",
  [162] = "Reason Code: Invalid Retail Indicator (162)",
  [163] = "Reason Code: Sender Comp Id Not Active (163)",
  [164] = "Reason Code: Mpid Blocked (164)",
  [165] = "Reason Code: Invalid Timestamp (165)",
  [166] = "Reason Code: Invalid Permission For Sender Comp Id (166)",
  [167] = "Reason Code: Invalid User Data (167)",
  [168] = "Reason Code: Pillar Risk Mitigation (168)",
  [169] = "Reason Code: No Last Sale For Peg (169)",
  [170] = "Reason Code: Symbol Pending Closing Auction (170)",
  [171] = "Reason Code: Extreme Closing Order Imbalance (171)",
  [172] = "Reason Code: Invalid Multi Message (172)",
  [173] = "Reason Code: Invalid Request Targeting Manual Sender Comp Id (173)",
  [174] = "Reason Code: Invalid Dmm Reject Reason (174)",
  [175] = "Reason Code: Pending Pending Auction State (175)",
  [176] = "Reason Code: Pending Cancel Pending Auction State (176)",
  [177] = "Reason Code: Pending Modify Pending Auction State (177)",
  [178] = "Reason Code: Pending Replace Pending Auction State (178)",
  [179] = "Reason Code: Cancelled Dmm Manual Order Reprice (179)",
  [180] = "Reason Code: Too Early To Open (180)",
  [181] = "Reason Code: Too Early To Close (181)",
  [182] = "Reason Code: Symbol Not Frozen By Auction Request (182)",
  [183] = "Reason Code: Symbol Is Frozen By Dbk Gui (183)",
  [184] = "Reason Code: Too Late Auction Running (184)",
  [185] = "Reason Code: Too Late Symbol Transition (185)",
  [186] = "Reason Code: No Eligible Crossing Interest (186)",
  [187] = "Reason Code: Book Is Lockedcrossed (187)",
  [188] = "Reason Code: No Interest Exists (188)",
  [189] = "Reason Code: Imbalance Too Large (189)",
  [190] = "Reason Code: Ssh Price Below Ssr Filing Price (190)",
  [191] = "Reason Code: Symbol Already Closed (191)",
  [192] = "Reason Code: Opening Template Opened (192)",
  [193] = "Reason Code: Closing Template Opened (193)",
  [194] = "Reason Code: Prin Entered On Auction Template (194)",
  [195] = "Reason Code: Mandatory Indication Submitted (195)",
  [196] = "Reason Code: Pending Crowd Exists (196)",
  [197] = "Reason Code: No Consolidated Last Sale (197)",
  [198] = "Reason Code: Paired Qty Exceeds Max Trade Parameter (198)",
  [199] = "Reason Code: Luld Or Mwcb Timer Running (199)",
  [200] = "Reason Code: Locking Crossing Away Quote (200)",
  [201] = "Reason Code: Cross Not Eligible (201)",
  [202] = "Reason Code: Reserved For Future Use (202)",
  [203] = "Reason Code: Pending Acceptance For Ack On Order Arrival (203)",
  [204] = "Reason Code: Rejected Cancel By Dmm (204)",
  [205] = "Reason Code: Cancelled By Dmm (205)",
  [206] = "Reason Code: Price Is Outside Allowable Range (206)",
  [207] = "Reason Code: Auction Validation In Progress (207)",
  [208] = "Reason Code: Invalid Manual Action Id (208)",
  [209] = "Reason Code: Invalid Auction Sell Indicator (209)",
  [210] = "Reason Code: Invalid Intraday Sell Short Qty (210)",
  [211] = "Reason Code: Indication Template Is Open (211)",
  [212] = "Reason Code: No Prev Closing Price (212)",
  [213] = "Reason Code: Cancelled Due To Trading Collars (213)",
  [214] = "Reason Code: Underlying Is In Luld State (214)",
  [215] = "Reason Code: Invalid Manual Response Type (215)",
  [216] = "Reason Code: No Nyse Last Sale (216)",
  [217] = "Reason Code: Symbol Direct Listing State (217)",
  [218] = "Reason Code: Dmm Gui Reduction In Manual Order Qty (218)",
  [219] = "Reason Code: Cross Eligible (219)",
  [220] = "Reason Code: Dry Run (220)",
  [221] = "Reason Code: Unsupported By Broker Plex (221)",
  [222] = "Reason Code: Cross Blocked By Bbopbbo (222)",
  [223] = "Reason Code: Risk Single Ord Max Qty (223)",
  [224] = "Reason Code: Risk Single Ord Max Notional (224)",
  [225] = "Reason Code: Risk Gross Credit Breach (225)",
  [226] = "Reason Code: Risk Kill Switch (226)",
  [227] = "Reason Code: Invalid Route To Broker (227)",
  [228] = "Reason Code: Spread Too Wide (228)",
  [229] = "Reason Code: Expire Fok (229)",
  [230] = "Reason Code: Locks Displayed Interest (230)",
  [231] = "Reason Code: Mm Quote Price Lockcross Contra Side Nbbo (231)",
  [232] = "Reason Code: Invalid Leg Symbol (232)",
  [233] = "Reason Code: Duplicate Leg Symbol (233)",
  [234] = "Reason Code: Symbol Not In Underlying (234)",
  [235] = "Reason Code: Leg Ratios Not In The Most Reduced Form (235)",
  [236] = "Reason Code: Option Leg Ratio Too High (236)",
  [237] = "Reason Code: Stock Leg Ratio Too Low (237)",
  [238] = "Reason Code: Complex Series Already Exists (238)",
  [239] = "Reason Code: Number Of Legs Incorrect (239)",
  [240] = "Reason Code: Cancel Does Not Set Nbbo Inst (240)",
  [241] = "Reason Code: Cancel Avoid Reprice Inst (241)",
  [242] = "Reason Code: Allow Reprice Once Then Cancel Inst (242)",
  [243] = "Reason Code: Invalid Allocation Pct (243)",
  [244] = "Reason Code: Invalid Mm Quote Type (244)",
  [245] = "Reason Code: Invalid Mm Sent Time (245)",
  [246] = "Reason Code: Series Expired (246)",
  [247] = "Reason Code: Invalid Give Up Mmid (247)",
  [248] = "Reason Code: Invalid No Sides (248)",
  [249] = "Reason Code: Pending To Acceptance (249)",
  [250] = "Reason Code: Reserved For Future Use (250)",
  [251] = "Reason Code: Invalid Bulk Action (251)",
  [252] = "Reason Code: Invalid Cancel Scope (252)",
  [253] = "Reason Code: No Legal Width Spread (253)",
  [254] = "Reason Code: Invalid Target Cancel Mpid (254)",
  [255] = "Reason Code: Invalid Target Cancel Sender Comp Id (255)",
  [256] = "Reason Code: Clear The Book Prev Entered (256)",
  [257] = "Reason Code: Timer Expired Api Allocation (257)",
  [258] = "Reason Code: Invalid Number Of Quotes (258)",
  [259] = "Reason Code: Invalid Order Id (259)",
  [260] = "Reason Code: Risk Control Event (260)",
  [261] = "Reason Code: To Rejected (261)",
  [262] = "Reason Code: Cancelled Corporate Action (262)",
  [263] = "Reason Code: Too Late To Replace (263)",
  [264] = "Reason Code: Invalid Ref Delta (264)",
  [265] = "Reason Code: Invalid Stock Price (265)",
  [266] = "Reason Code: Reserved For Future Use (266)",
  [267] = "Reason Code: Invalid Tied To Stock (267)",
  [268] = "Reason Code: Too Late To Allocate (268)",
  [269] = "Reason Code: Customer Interest On Bbo (269)",
  [270] = "Reason Code: Ido Cannot Be Modified (270)",
  [271] = "Reason Code: Cross Outside Bbo (271)",
  [272] = "Reason Code: Pending To Approval (272)",
  [273] = "Reason Code: Invalid Leg Open Close (273)",
  [274] = "Reason Code: Invalid Risk Control Type (274)",
  [275] = "Reason Code: Invalid Risk Control Activation (275)",
  [276] = "Reason Code: Invalid Breach Action Request (276)",
  [277] = "Reason Code: Invalid Ioc Attribution (277)",
  [278] = "Reason Code: Invalid Risk Action Type (278)",
  [279] = "Reason Code: Invalid Usd Limit (279)",
  [280] = "Reason Code: Ido Already Exists (280)",
  [281] = "Reason Code: Invalid Time Limit (281)",
  [282] = "Reason Code: Invalid Percentage Limit (282)",
  [283] = "Reason Code: Invalid Count Limit (283)",
  [284] = "Reason Code: Risk Roll Transact Breach (284)",
  [285] = "Reason Code: Risk Roll Vol Breach (285)",
  [286] = "Reason Code: Risk Roll Pct Breach (286)",
  [287] = "Reason Code: Risk Roll Grmp Breach (287)",
  [288] = "Reason Code: Risk Mm Arbitrage Breach (288)",
  [289] = "Reason Code: Risk Mm Intrinsic Breach (289)",
  [290] = "Reason Code: Ido Must Exist (290)",
  [291] = "Reason Code: Invalid Allocation Tag (291)",
  [292] = "Reason Code: Invalid Trade Tag (292)",
  [293] = "Reason Code: Arbitrage Check (293)",
  [294] = "Reason Code: Intrinsic Value Check (294)",
  [295] = "Reason Code: Credit Debit Check (295)",
  [296] = "Reason Code: Invalid Risk User (296)",
  [297] = "Reason Code: Invalid Risk Entity (297)",
  [298] = "Reason Code: Invalid Flex Series Already Exists (298)",
  [299] = "Reason Code: Invalid Flex Series Key (299)",
  [300] = "Reason Code: Invalid Clear The Book (300)",
  [301] = "Reason Code: Invalid Stock Qty (301)",
  [302] = "Reason Code: Invalid Package Link Id (302)",
  [303] = "Reason Code: Complex Max Series Breach (303)",
  [304] = "Reason Code: Invalid Flex Eod Tag (304)",
  [305] = "Reason Code: Invalid Percentage Price (305)",
  [999] = "Reason Code: Unknown Issue Encountered (999)",
  [306] = "Reason Code: Invalid Percentage Strike (306)",
  [307] = "Reason Code: Cancel Remaining Gtx (307)",
  [308] = "Reason Code: Auction Not Running (308)",
  [309] = "Reason Code: Invalid Ord Status (309)",
  [310] = "Reason Code: Mmid Blocked (310)",
  [311] = "Reason Code: Invalid Catimid (311)",
  [312] = "Reason Code: Risk Rej Iso (312)",
  [313] = "Reason Code: Risk Rej Mkt Orders (313)",
  [314] = "Reason Code: Risk Rej Moo Moc (314)",
  [315] = "Reason Code: Risk Rej Early Trading (315)",
  [316] = "Reason Code: Risk Rej Late Trading (316)",
  [317] = "Reason Code: Risk Rej Restricted Symbol (317)",
  [318] = "Reason Code: Risk Rej Sell Short For Symbol (318)",
  [319] = "Reason Code: Risk Rej Sell Short Exempt For Symbol (319)",
  [320] = "Reason Code: Risk Rej Ord Max Qty Symbol Adv (320)",
  [321] = "Reason Code: Risk Max Duplicative Ord (321)",
  [322] = "Reason Code: Risk Require Locate Broker (322)",
  [323] = "Reason Code: Invalid Risk Range Id (323)",
  [324] = "Reason Code: Invalid Risk Minimum Value (324)",
  [325] = "Reason Code: Invalid Price Scale (325)",
  [326] = "Reason Code: Invalid Max Risk Symbols Exceeded (326)",
  [327] = "Reason Code: Invalid Risk Settings Incomplete (327)",
  [328] = "Reason Code: Invalid Auction Id (328)",
  [329] = "Reason Code: Group Id Blocked (329)",
  [330] = "Reason Code: Pending Flex Price Msg (330)",
  [331] = "Reason Code: Risk Ord Rate Threshold (331)",
  [332] = "Reason Code: Inconsistent Percentage Flex Legs (332)",
  [333] = "Reason Code: Cancelled By Routing Venue (333)",
  [334] = "Reason Code: Invalid Target Strategy (334)",
  [335] = "Reason Code: Cancel Ioc Crossing Away Quote (335)",
  [336] = "Reason Code: Routing Venue Not Available (336)",
  [337] = "Reason Code: Invalid Leg Price (337)",
  [338] = "Reason Code: Invalid Routing Strategy (338)",
  [341] = "Reason Code: Routing Is Not Available (341)",
  [400] = "Reason Code: Repriced (400)",
  [500] = "Reason Code: Cancelled By Ats (500)",
  [501] = "Reason Code: Invalid Currency (501)",
  [700] = "Reason Code: Invalid Trf Tag (700)",
  [701] = "Reason Code: Invalid Reporting Firm (701)",
  [702] = "Reason Code: Invalid Contra Firm (702)",
  [703] = "Reason Code: Invalid Reporting Clearing (703)",
  [704] = "Reason Code: Invalid Contra Clearing (704)",
  [705] = "Reason Code: Invalid Firm Relationship (705)",
  [706] = "Reason Code: Unsupported Report Type (706)",
  [707] = "Reason Code: Original Trade Not Found (707)",
  [708] = "Reason Code: Invalid Price Luld (708)",
  [709] = "Reason Code: Reject Trade Action Pending (709)",
  [710] = "Reason Code: Finra Obr Down (710)",
  [799] = "Reason Code: Misc Prism Reject (799)",
  [800] = "Reason Code: Broker Reject (800)",
  [906] = "Reason Code: System Full Cga Rate Exceeded (906)",
}

nyse_nationalequities_binarygateway_pillarstream_v6_1.reason_code.display = function(value)
  return nyse_nationalequities_binarygateway_pillarstream_v6_1.reason_code.labels[value] or "Reason Code: Unknown("..value..")"
end

-- Dissect: Reason Code
nyse_nationalequities_binarygateway_pillarstream_v6_1.reason_code.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.reason_code.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.reason_code.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.reason_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.reason_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ref Cl Ord Id: Refers to the ClOrdID of the incoming Modify, Cancel, or Bulk Cancel Request, or
-- context-specific value for UROUTs.

nyse_nationalequities_binarygateway_pillarstream_v6_1.ref_cl_ord_id = {}

-- Size: Ref Cl Ord Id
nyse_nationalequities_binarygateway_pillarstream_v6_1.ref_cl_ord_id.size = 8

-- Parse: Ref Cl Ord Id
nyse_nationalequities_binarygateway_pillarstream_v6_1.ref_cl_ord_id.parse = TvbRange.le_uint64

-- Display: Ref Cl Ord Id
nyse_nationalequities_binarygateway_pillarstream_v6_1.ref_cl_ord_id.display = function(value)
  return "Ref Cl Ord Id: "..value
end

-- Dissect: Ref Cl Ord Id
nyse_nationalequities_binarygateway_pillarstream_v6_1.ref_cl_ord_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.ref_cl_ord_id.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.ref_cl_ord_id.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.ref_cl_ord_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.ref_cl_ord_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reinstatement Required By Other: Indicates whether reinstatement approval is required from other
-- risk users.

nyse_nationalequities_binarygateway_pillarstream_v6_1.reinstatement_required_by_other = {}

-- Size: Reinstatement Required By Other
nyse_nationalequities_binarygateway_pillarstream_v6_1.reinstatement_required_by_other.size = 1

-- Parse: Reinstatement Required By Other
nyse_nationalequities_binarygateway_pillarstream_v6_1.reinstatement_required_by_other.parse = TvbRange.uint

-- Display: Reinstatement Required By Other
nyse_nationalequities_binarygateway_pillarstream_v6_1.reinstatement_required_by_other.labels = {
  [0] = "Reinstatement Required By Other: Not Required (0)",
  [1] = "Reinstatement Required By Other: Required (1)",
}

nyse_nationalequities_binarygateway_pillarstream_v6_1.reinstatement_required_by_other.display = function(value)
  return nyse_nationalequities_binarygateway_pillarstream_v6_1.reinstatement_required_by_other.labels[value] or "Reinstatement Required By Other: Unknown("..value..")"
end

-- Dissect: Reinstatement Required By Other
nyse_nationalequities_binarygateway_pillarstream_v6_1.reinstatement_required_by_other.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.reinstatement_required_by_other.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.reinstatement_required_by_other.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.reinstatement_required_by_other.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.reinstatement_required_by_other, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reinstatement Required By Self: Indicates whether reinstatement approval is required from the
-- receiving risk user.

nyse_nationalequities_binarygateway_pillarstream_v6_1.reinstatement_required_by_self = {}

-- Size: Reinstatement Required By Self
nyse_nationalequities_binarygateway_pillarstream_v6_1.reinstatement_required_by_self.size = 1

-- Parse: Reinstatement Required By Self
nyse_nationalequities_binarygateway_pillarstream_v6_1.reinstatement_required_by_self.parse = TvbRange.uint

-- Display: Reinstatement Required By Self
nyse_nationalequities_binarygateway_pillarstream_v6_1.reinstatement_required_by_self.labels = {
  [0] = "Reinstatement Required By Self: Not Required (0)",
  [1] = "Reinstatement Required By Self: Required (1)",
}

nyse_nationalequities_binarygateway_pillarstream_v6_1.reinstatement_required_by_self.display = function(value)
  return nyse_nationalequities_binarygateway_pillarstream_v6_1.reinstatement_required_by_self.labels[value] or "Reinstatement Required By Self: Unknown("..value..")"
end

-- Dissect: Reinstatement Required By Self
nyse_nationalequities_binarygateway_pillarstream_v6_1.reinstatement_required_by_self.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.reinstatement_required_by_self.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.reinstatement_required_by_self.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.reinstatement_required_by_self.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.reinstatement_required_by_self, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reject Type: Reject type indicating which request was rejected.

nyse_nationalequities_binarygateway_pillarstream_v6_1.reject_type = {}

-- Size: Reject Type
nyse_nationalequities_binarygateway_pillarstream_v6_1.reject_type.size = 1

-- Parse: Reject Type
nyse_nationalequities_binarygateway_pillarstream_v6_1.reject_type.parse = TvbRange.uint

-- Display: Reject Type
nyse_nationalequities_binarygateway_pillarstream_v6_1.reject_type.labels = {
  [1] = "Reject Type: Order Cancel Replace (1)",
  [2] = "Reject Type: Modify Request (2)",
  [3] = "Reject Type: Cancel Request (3)",
  [4] = "Reject Type: Bulk Cancel Request (4)",
  [5] = "Reject Type: Reserved For Future Use (5)",
  [6] = "Reject Type: Manual Action Response (6)",
  [7] = "Reject Type: Risk Limit Update Request (7)",
  [8] = "Reject Type: Not Applicable For Equities Markets (8)",
  [9] = "Reject Type: Reserved For Future Use (9)",
  [10] = "Reject Type: Not Applicable For Equities Markets (10)",
  [11] = "Reject Type: Risk Action Request (11)",
}

nyse_nationalequities_binarygateway_pillarstream_v6_1.reject_type.display = function(value)
  return nyse_nationalequities_binarygateway_pillarstream_v6_1.reject_type.labels[value] or "Reject Type: Unknown("..value..")"
end

-- Dissect: Reject Type
nyse_nationalequities_binarygateway_pillarstream_v6_1.reject_type.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.reject_type.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.reject_type.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.reject_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.reject_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 100: Bytes reserved for future use.

nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_100 = {}

-- Size: Reserved 100
nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_100.size = 100

-- Parse: Reserved 100
nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_100.parse = TvbRange.bytes

-- Display: Reserved 100
nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_100.display = function(value)
  return "Reserved 100: "..value
end

-- Dissect: Reserved 100
nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_100.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_100.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_100.parse(range):tohex(false, " ")
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_100.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.reserved_100, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 190: Bytes reserved for future use.

nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_190 = {}

-- Size: Reserved 190
nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_190.size = 190

-- Parse: Reserved 190
nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_190.parse = TvbRange.bytes

-- Display: Reserved 190
nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_190.display = function(value)
  return "Reserved 190: "..value
end

-- Dissect: Reserved 190
nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_190.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_190.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_190.parse(range):tohex(false, " ")
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_190.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.reserved_190, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 199: Reserved for future use.

nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_199 = {}

-- Size: Reserved 199
nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_199.size = 199

-- Parse: Reserved 199
nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_199.parse = TvbRange.bytes

-- Display: Reserved 199
nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_199.display = function(value)
  return "Reserved 199: "..value
end

-- Dissect: Reserved 199
nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_199.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_199.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_199.parse(range):tohex(false, " ")
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_199.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.reserved_199, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 200: Reserved for future use.

nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_200 = {}

-- Size: Reserved 200
nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_200.size = 200

-- Parse: Reserved 200
nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_200.parse = TvbRange.bytes

-- Display: Reserved 200
nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_200.display = function(value)
  return "Reserved 200: "..value
end

-- Dissect: Reserved 200
nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_200.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_200.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_200.parse(range):tohex(false, " ")
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_200.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.reserved_200, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 27: Reserved for future use

nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_27 = {}

-- Size: Reserved 27
nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_27.size = 27

-- Parse: Reserved 27
nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_27.parse = TvbRange.bytes

-- Display: Reserved 27
nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_27.display = function(value)
  return "Reserved 27: "..value
end

-- Dissect: Reserved 27
nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_27.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_27.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_27.parse(range):tohex(false, " ")
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_27.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.reserved_27, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 3: Bytes reserved for future use

nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_3 = {}

-- Size: Reserved 3
nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_3.size = 3

-- Parse: Reserved 3
nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_3.parse = TvbRange.bytes

-- Display: Reserved 3
nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_3.display = function(value)
  return "Reserved 3: "..value
end

-- Dissect: Reserved 3
nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_3.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_3.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_3.parse(range):tohex(false, " ")
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_3.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.reserved_3, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 4: Bytes reserved for future use.

nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_4 = {}

-- Size: Reserved 4
nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_4.size = 4

-- Parse: Reserved 4
nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_4.parse = TvbRange.bytes

-- Display: Reserved 4
nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_4.display = function(value)
  return "Reserved 4: "..value
end

-- Dissect: Reserved 4
nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_4.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_4.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_4.parse(range):tohex(false, " ")
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.reserved_4, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 49: Bytes reserved for future use

nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_49 = {}

-- Size: Reserved 49
nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_49.size = 49

-- Parse: Reserved 49
nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_49.parse = TvbRange.bytes

-- Display: Reserved 49
nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_49.display = function(value)
  return "Reserved 49: "..value
end

-- Dissect: Reserved 49
nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_49.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_49.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_49.parse(range):tohex(false, " ")
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_49.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.reserved_49, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 50: Bytes reserved for future use.

nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_50 = {}

-- Size: Reserved 50
nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_50.size = 50

-- Parse: Reserved 50
nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_50.parse = TvbRange.bytes

-- Display: Reserved 50
nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_50.display = function(value)
  return "Reserved 50: "..value
end

-- Dissect: Reserved 50
nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_50.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_50.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_50.parse(range):tohex(false, " ")
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_50.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.reserved_50, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 7: Bytes reserved for future use.

nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_7 = {}

-- Size: Reserved 7
nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_7.size = 7

-- Parse: Reserved 7
nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_7.parse = TvbRange.bytes

-- Display: Reserved 7
nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_7.display = function(value)
  return "Reserved 7: "..value
end

-- Dissect: Reserved 7
nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_7.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_7.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_7.parse(range):tohex(false, " ")
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_7.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.reserved_7, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 8: Reserved for future use

nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_8 = {}

-- Size: Reserved 8
nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_8.size = 8

-- Parse: Reserved 8
nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_8.parse = TvbRange.bytes

-- Display: Reserved 8
nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_8.display = function(value)
  return "Reserved 8: "..value
end

-- Dissect: Reserved 8
nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_8.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_8.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_8.parse(range):tohex(false, " ")
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_8.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.reserved_8, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Ridge Price: Depth Guidelines - the symbol’s Relevant Individual Depth Guideline for the trade
-- date

nyse_nationalequities_binarygateway_pillarstream_v6_1.ridge_price = {}

-- Size: Ridge Price
nyse_nationalequities_binarygateway_pillarstream_v6_1.ridge_price.size = 8

-- Parse: Ridge Price
nyse_nationalequities_binarygateway_pillarstream_v6_1.ridge_price.parse = TvbRange.le_int64

-- Display: Ridge Price
nyse_nationalequities_binarygateway_pillarstream_v6_1.ridge_price.display = function(value)
  return "Ridge Price: "..value
end

-- Translate: Ridge Price
nyse_nationalequities_binarygateway_pillarstream_v6_1.ridge_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Ridge Price
nyse_nationalequities_binarygateway_pillarstream_v6_1.ridge_price.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.ridge_price.size
  local range = buffer(offset, length)
  local raw = nyse_nationalequities_binarygateway_pillarstream_v6_1.ridge_price.parse(range)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.ridge_price.translate(raw)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.ridge_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.ridge_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Risk Ack Type: Indicates whether the acknowledgement is solicited or unsolicited.

nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_ack_type = {}

-- Size: Risk Ack Type
nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_ack_type.size = 1

-- Parse: Risk Ack Type
nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_ack_type.parse = TvbRange.uint

-- Display: Risk Ack Type
nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_ack_type.labels = {
  [0] = "Risk Ack Type: Solicited (0)",
  [1] = "Risk Ack Type: Unsolicited (1)",
}

nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_ack_type.display = function(value)
  return nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_ack_type.labels[value] or "Risk Ack Type: Unknown("..value..")"
end

-- Dissect: Risk Ack Type
nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_ack_type.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_ack_type.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_ack_type.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_ack_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.risk_ack_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Risk Action Type: Risk action to perform, including query, kill switch actions, reinstatement,
-- and symbol-level entity management.

nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_action_type = {}

-- Size: Risk Action Type
nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_action_type.size = 1

-- Parse: Risk Action Type
nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_action_type.parse = TvbRange.uint

-- Display: Risk Action Type
nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_action_type.labels = {
  [0] = "Risk Action Type: Not Applicable (0)",
  [1] = "Risk Action Type: Query Risk Entity (1)",
  [2] = "Risk Action Type: Kill Switch Block (2)",
  [3] = "Risk Action Type: Kill Switch Unblock (3)",
  [4] = "Risk Action Type: Kill Switch Cancel Auction Orders (4)",
  [5] = "Risk Action Type: Kill Switch Cancel Non Auction Orders (5)",
  [6] = "Risk Action Type: Kill Switch Cancel Gtc Orders (6)",
  [7] = "Risk Action Type: Approve Reinstatement (7)",
  [8] = "Risk Action Type: Risk Entity Reinstated (8)",
  [9] = "Risk Action Type: Add Symbol Level Risk Entity (9)",
  [10] = "Risk Action Type: Remove Symbol Level Risk Entity (10)",
}

nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_action_type.display = function(value)
  return nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_action_type.labels[value] or "Risk Action Type: Unknown("..value..")"
end

-- Dissect: Risk Action Type
nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_action_type.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_action_type.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_action_type.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_action_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.risk_action_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Risk Control Activation: Risk Control Activation enum

nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_control_activation = {}

-- Size: Risk Control Activation
nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_control_activation.size = 1

-- Parse: Risk Control Activation
nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_control_activation.parse = TvbRange.uint

-- Display: Risk Control Activation
nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_control_activation.labels = {
  [0] = "Risk Control Activation: Risk Control Turned Off (0)",
  [1] = "Risk Control Activation: Risk Control Turned On (1)",
}

nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_control_activation.display = function(value)
  return nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_control_activation.labels[value] or "Risk Control Activation: Unknown("..value..")"
end

-- Dissect: Risk Control Activation
nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_control_activation.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_control_activation.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_control_activation.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_control_activation.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.risk_control_activation, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Risk Control Type: Risk Control Type enum

nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_control_type = {}

-- Size: Risk Control Type
nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_control_type.size = 1

-- Parse: Risk Control Type
nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_control_type.parse = TvbRange.uint

-- Display: Risk Control Type
nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_control_type.labels = {
  [0] = "Risk Control Type: Not Applicable (0)",
  [1] = "Risk Control Type: Single Order Max Qty (1)",
  [2] = "Risk Control Type: Single Order Max Notional Value (2)",
  [3] = "Risk Control Type: Gross Credit Executed (3)",
  [4] = "Risk Control Type: Gross Credit Open (4)",
  [5] = "Risk Control Type: Gross Credit Open Plus Executed (5)",
  [6] = "Risk Control Type: Maximum Duplicative Orders (6)",
  [7] = "Risk Control Type: Reserved For Future Use (7)",
  [8] = "Risk Control Type: Activity Rolling Transaction (8)",
  [9] = "Risk Control Type: Activity Rolling Volume (9)",
  [10] = "Risk Control Type: Activity Rolling Percentage (10)",
  [11] = "Risk Control Type: Activity Global Risk Mitigation (11)",
  [12] = "Risk Control Type: Reserved For Future Use (12)",
  [13] = "Risk Control Type: Reject Market Orders (13)",
  [14] = "Risk Control Type: Reject Moo And Moc (14)",
  [15] = "Risk Control Type: Not Available 15 (15)",
  [16] = "Risk Control Type: Not Available 16 (16)",
  [17] = "Risk Control Type: Reject Early Trading Session (17)",
  [18] = "Risk Control Type: Reject Late Trading Session (18)",
  [19] = "Risk Control Type: Reject Restricted Symbol (19)",
  [20] = "Risk Control Type: Reject Sell Short For Symbol (20)",
  [21] = "Risk Control Type: Reject Sell Short Exempt For Symbol (21)",
  [22] = "Risk Control Type: Single Order Max Qty Pct Adv (22)",
  [23] = "Risk Control Type: Lopp Equities Custom Limits (23)",
  [24] = "Risk Control Type: Lopp Equities Early Late Multiplier (24)",
  [25] = "Risk Control Type: Lopp Equities Closing Only Multiplier (25)",
  [26] = "Risk Control Type: Lopp Options Single Leg Custom Limits (26)",
  [27] = "Risk Control Type: Lopp Options Complex Custom Limits (27)",
  [28] = "Risk Control Type: Require Locate Broker (28)",
  [29] = "Risk Control Type: Order Rate Threshold (29)",
  [30] = "Risk Control Type: Reject Iso Ioc (30)",
  [31] = "Risk Control Type: Reject Iso Day (31)",
  [32] = "Risk Control Type: Reject Overnight Trading Session (32)",
}

nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_control_type.display = function(value)
  return nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_control_type.labels[value] or "Risk Control Type: Unknown("..value..")"
end

-- Dissect: Risk Control Type
nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_control_type.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_control_type.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_control_type.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_control_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.risk_control_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Risk Minimum Value: Minimum value for which to apply the risk control. For RiskControlType 22 may
-- specify minimum Symbol ADV threshold; for other RiskControlTypes set to 0.

nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_minimum_value = {}

-- Size: Risk Minimum Value
nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_minimum_value.size = 8

-- Parse: Risk Minimum Value
nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_minimum_value.parse = TvbRange.le_int64

-- Display: Risk Minimum Value
nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_minimum_value.display = function(value)
  return "Risk Minimum Value: "..value
end

-- Dissect: Risk Minimum Value
nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_minimum_value.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_minimum_value.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_minimum_value.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_minimum_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.risk_minimum_value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Risk Range Id: Quantity or price range to which the risk limit is applied. 0=Not
-- Applicable/Optional per RiskControlType, 1..10=[see below]. Range meanings depend on
-- RiskControlType (e.g., ADV buckets for RiskControlType 22; price buckets for RiskControlType 23).

nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_range_id = {}

-- Size: Risk Range Id
nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_range_id.size = 1

-- Parse: Risk Range Id
nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_range_id.parse = TvbRange.uint

-- Display: Risk Range Id
nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_range_id.display = function(value)
  return "Risk Range Id: "..value
end

-- Dissect: Risk Range Id
nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_range_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_range_id.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_range_id.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_range_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.risk_range_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Risk User Crd: Risk User – CRD of the firm that owns the risk control represented by this
-- message.

nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_user_crd = {}

-- Size: Risk User Crd
nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_user_crd.size = 4

-- Parse: Risk User Crd
nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_user_crd.parse = TvbRange.le_uint

-- Display: Risk User Crd
nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_user_crd.display = function(value)
  return "Risk User Crd: "..value
end

-- Dissect: Risk User Crd
nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_user_crd.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_user_crd.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_user_crd.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_user_crd.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.risk_user_crd, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Risk User Type: Risk User – type of firm that owns the risk control represented by this message.
-- E = Entering Firm, C = Clearing Firm, O = Options Market Maker Firm.

nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_user_type = {}

-- Size: Risk User Type
nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_user_type.size = 1

-- Parse: Risk User Type
nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_user_type.parse = TvbRange.string

-- Display: Risk User Type
nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_user_type.labels = {
  ["E"] = "Risk User Type: Entering Firm (E)",
  ["C"] = "Risk User Type: Clearing Firm (C)",
  ["O"] = "Risk User Type: Options Market Maker Firm (O)",
}

nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_user_type.display = function(value)
  return nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_user_type.labels[value] or "Risk User Type: Unknown("..value..")"
end

-- Dissect: Risk User Type
nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_user_type.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_user_type.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_user_type.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_user_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.risk_user_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Round Lot Size: Round lot size.

nyse_nationalequities_binarygateway_pillarstream_v6_1.round_lot_size = {}

-- Size: Round Lot Size
nyse_nationalequities_binarygateway_pillarstream_v6_1.round_lot_size.size = 1

-- Parse: Round Lot Size
nyse_nationalequities_binarygateway_pillarstream_v6_1.round_lot_size.parse = TvbRange.uint

-- Display: Round Lot Size
nyse_nationalequities_binarygateway_pillarstream_v6_1.round_lot_size.display = function(value)
  return "Round Lot Size: "..value
end

-- Dissect: Round Lot Size
nyse_nationalequities_binarygateway_pillarstream_v6_1.round_lot_size.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.round_lot_size.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.round_lot_size.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.round_lot_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.round_lot_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Routing Strategy

nyse_nationalequities_binarygateway_pillarstream_v6_1.routing_strategy = {}

-- Size: Routing Strategy
nyse_nationalequities_binarygateway_pillarstream_v6_1.routing_strategy.size = 1

-- Parse: Routing Strategy
nyse_nationalequities_binarygateway_pillarstream_v6_1.routing_strategy.parse = TvbRange.uint

-- Display: Routing Strategy
nyse_nationalequities_binarygateway_pillarstream_v6_1.routing_strategy.labels = {
  [1] = "Routing Strategy: Midpoint Ping (1)",
  [2] = "Routing Strategy: Retail Price Improvement Seeking (2)",
  [3] = "Routing Strategy: Retail Midpoint Ping (3)",
}

nyse_nationalequities_binarygateway_pillarstream_v6_1.routing_strategy.display = function(value)
  return nyse_nationalequities_binarygateway_pillarstream_v6_1.routing_strategy.labels[value] or "Routing Strategy: Unknown("..value..")"
end

-- Dissect: Routing Strategy
nyse_nationalequities_binarygateway_pillarstream_v6_1.routing_strategy.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.routing_strategy.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.routing_strategy.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.routing_strategy.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.routing_strategy, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Rpimpv: Numeric value of the Minimum Price Variation for Retail Price Improvement (RPI) orders
-- for securities belonging to the MPVClass.

nyse_nationalequities_binarygateway_pillarstream_v6_1.rpimpv = {}

-- Size: Rpimpv
nyse_nationalequities_binarygateway_pillarstream_v6_1.rpimpv.size = 8

-- Parse: Rpimpv
nyse_nationalequities_binarygateway_pillarstream_v6_1.rpimpv.parse = TvbRange.le_int64

-- Display: Rpimpv
nyse_nationalequities_binarygateway_pillarstream_v6_1.rpimpv.display = function(value)
  return "Rpimpv: "..value
end

-- Translate: Rpimpv
nyse_nationalequities_binarygateway_pillarstream_v6_1.rpimpv.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Rpimpv
nyse_nationalequities_binarygateway_pillarstream_v6_1.rpimpv.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.rpimpv.size
  local range = buffer(offset, length)
  local raw = nyse_nationalequities_binarygateway_pillarstream_v6_1.rpimpv.parse(range)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.rpimpv.translate(raw)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.rpimpv.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.rpimpv, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Self Trade Prevention: SelfTradePrevention enum

nyse_nationalequities_binarygateway_pillarstream_v6_1.self_trade_prevention = {}

-- Size: Self Trade Prevention
nyse_nationalequities_binarygateway_pillarstream_v6_1.self_trade_prevention.size = 1

-- Parse: Self Trade Prevention
nyse_nationalequities_binarygateway_pillarstream_v6_1.self_trade_prevention.parse = TvbRange.uint

-- Display: Self Trade Prevention
nyse_nationalequities_binarygateway_pillarstream_v6_1.self_trade_prevention.labels = {
  [1] = "Self Trade Prevention: No Self Trade Prevention (1)",
  [2] = "Self Trade Prevention: Cancel Newest (2)",
  [3] = "Self Trade Prevention: Cancel Oldest (3)",
  [4] = "Self Trade Prevention: Cancel Both (4)",
  [5] = "Self Trade Prevention: Cancel Decrement (5)",
}

nyse_nationalequities_binarygateway_pillarstream_v6_1.self_trade_prevention.display = function(value)
  return nyse_nationalequities_binarygateway_pillarstream_v6_1.self_trade_prevention.labels[value] or "Self Trade Prevention: Unknown("..value..")"
end

-- Dissect: Self Trade Prevention
nyse_nationalequities_binarygateway_pillarstream_v6_1.self_trade_prevention.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.self_trade_prevention.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.self_trade_prevention.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.self_trade_prevention.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.self_trade_prevention, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Self Trade Type Bits: Self-trade prevention setting: 0=Use default/Cancel Newest, 1=No STP,
-- 2=Cancel Newest, 3=Cancel Oldest, 4=Cancel Both, 5=Cancel Decrement.

nyse_nationalequities_binarygateway_pillarstream_v6_1.self_trade_type_bits = {}

-- Size: Self Trade Type Bits
nyse_nationalequities_binarygateway_pillarstream_v6_1.self_trade_type_bits.size = 1

-- Parse: Self Trade Type Bits
nyse_nationalequities_binarygateway_pillarstream_v6_1.self_trade_type_bits.parse = TvbRange.uint

-- Display: Self Trade Type Bits
nyse_nationalequities_binarygateway_pillarstream_v6_1.self_trade_type_bits.labels = {
  [0] = "Self Trade Type Bits: Default Cancel Newest (0)",
  [1] = "Self Trade Type Bits: No Self Trade Prevention (1)",
  [2] = "Self Trade Type Bits: Cancel Newest (2)",
  [3] = "Self Trade Type Bits: Cancel Oldest (3)",
  [4] = "Self Trade Type Bits: Cancel Both (4)",
  [5] = "Self Trade Type Bits: Cancel Decrement (5)",
}

nyse_nationalequities_binarygateway_pillarstream_v6_1.self_trade_type_bits.display = function(value)
  return nyse_nationalequities_binarygateway_pillarstream_v6_1.self_trade_type_bits.labels[value] or "Self Trade Type Bits: Unknown("..value..")"
end

-- Dissect: Self Trade Type Bits
nyse_nationalequities_binarygateway_pillarstream_v6_1.self_trade_type_bits.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.self_trade_type_bits.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.self_trade_type_bits.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.self_trade_type_bits.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.self_trade_type_bits, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sell Dmm Available Qty: All sell DMM shares priced at and lower than the specified Price.

nyse_nationalequities_binarygateway_pillarstream_v6_1.sell_dmm_available_qty = {}

-- Size: Sell Dmm Available Qty
nyse_nationalequities_binarygateway_pillarstream_v6_1.sell_dmm_available_qty.size = 4

-- Parse: Sell Dmm Available Qty
nyse_nationalequities_binarygateway_pillarstream_v6_1.sell_dmm_available_qty.parse = TvbRange.le_uint

-- Display: Sell Dmm Available Qty
nyse_nationalequities_binarygateway_pillarstream_v6_1.sell_dmm_available_qty.display = function(value)
  return "Sell Dmm Available Qty: "..value
end

-- Dissect: Sell Dmm Available Qty
nyse_nationalequities_binarygateway_pillarstream_v6_1.sell_dmm_available_qty.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.sell_dmm_available_qty.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.sell_dmm_available_qty.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.sell_dmm_available_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.sell_dmm_available_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sell Indicator: Sets the side for DMM requested quantity: 0=Not applicable, 2=Sell, 3=Sell Short,
-- 4=Sell Short Exempt. Applicability depends on ManualActionType and request side.

nyse_nationalequities_binarygateway_pillarstream_v6_1.sell_indicator = {}

-- Size: Sell Indicator
nyse_nationalequities_binarygateway_pillarstream_v6_1.sell_indicator.size = 1

-- Parse: Sell Indicator
nyse_nationalequities_binarygateway_pillarstream_v6_1.sell_indicator.parse = TvbRange.uint

-- Display: Sell Indicator
nyse_nationalequities_binarygateway_pillarstream_v6_1.sell_indicator.display = function(value)
  return "Sell Indicator: "..value
end

-- Dissect: Sell Indicator
nyse_nationalequities_binarygateway_pillarstream_v6_1.sell_indicator.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.sell_indicator.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.sell_indicator.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.sell_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.sell_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Seq: Message sequence number

nyse_nationalequities_binarygateway_pillarstream_v6_1.seq = {}

-- Size: Seq
nyse_nationalequities_binarygateway_pillarstream_v6_1.seq.size = 8

-- Parse: Seq
nyse_nationalequities_binarygateway_pillarstream_v6_1.seq.parse = TvbRange.le_uint64

-- Display: Seq
nyse_nationalequities_binarygateway_pillarstream_v6_1.seq.display = function(value)
  return "Seq: "..value
end

-- Dissect: Seq
nyse_nationalequities_binarygateway_pillarstream_v6_1.seq.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.seq.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.seq.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.seq.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.seq, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Seq Msg Length: Length of sequenced data message including this field

nyse_nationalequities_binarygateway_pillarstream_v6_1.seq_msg_length = {}

-- Size: Seq Msg Length
nyse_nationalequities_binarygateway_pillarstream_v6_1.seq_msg_length.size = 2

-- Parse: Seq Msg Length
nyse_nationalequities_binarygateway_pillarstream_v6_1.seq_msg_length.parse = TvbRange.le_uint

-- Display: Seq Msg Length
nyse_nationalequities_binarygateway_pillarstream_v6_1.seq_msg_length.display = function(value)
  return "Seq Msg Length: "..value
end

-- Dissect: Seq Msg Length
nyse_nationalequities_binarygateway_pillarstream_v6_1.seq_msg_length.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.seq_msg_length.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.seq_msg_length.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.seq_msg_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.seq_msg_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Seq Msg Type: Code identifying this message type

nyse_nationalequities_binarygateway_pillarstream_v6_1.seq_msg_type = {}

-- Size: Seq Msg Type
nyse_nationalequities_binarygateway_pillarstream_v6_1.seq_msg_type.size = 2

-- Parse: Seq Msg Type
nyse_nationalequities_binarygateway_pillarstream_v6_1.seq_msg_type.parse = TvbRange.le_uint

-- Display: Seq Msg Type
nyse_nationalequities_binarygateway_pillarstream_v6_1.seq_msg_type.display = function(value)
  if value == 0x0220 then
    return "Seq Msg Type: Session Configuration Request Message (0x0220)"
  end
  if value == 0x0282 then
    return "Seq Msg Type: Sequenced Filler Message (0x0282)"
  end
  if value == 0x0240 then
    return "Seq Msg Type: New Order Single And Cancel Replace Request Message (0x0240)"
  end
  if value == 0x0280 then
    return "Seq Msg Type: Order Cancel Request Message (0x0280)"
  end
  if value == 0x0270 then
    return "Seq Msg Type: Order Modify Request Message (0x0270)"
  end
  if value == 0x0281 then
    return "Seq Msg Type: Bulk Cancel Request Message (0x0281)"
  end
  if value == 0x0346 then
    return "Seq Msg Type: Symbol Subscription Request Message (0x0346)"
  end
  if value == 0x0343 then
    return "Seq Msg Type: Tg Begin Message (0x0343)"
  end
  if value == 0x0344 then
    return "Seq Msg Type: Tg End Message (0x0344)"
  end
  if value == 0x0354 then
    return "Seq Msg Type: Manual Action Response Message (0x0354)"
  end
  if value == 0x0330 then
    return "Seq Msg Type: Risk Limit Update Request Message (0x0330)"
  end
  if value == 0x0331 then
    return "Seq Msg Type: Risk Action Request Message (0x0331)"
  end
  if value == 0x0232 then
    return "Seq Msg Type: Equities Symbol Reference Data Message (0x0232)"
  end
  if value == 0x0832 then
    return "Seq Msg Type: Dmm Symbol Reference Data Message (0x0832)"
  end
  if value == 0x0230 then
    return "Seq Msg Type: Minimum Price Variant Class Reference Data Message (0x0230)"
  end
  if value == 0x0231 then
    return "Seq Msg Type: Minimum Price Variant Level Reference Data Message (0x0231)"
  end
  if value == 0x0272 then
    return "Seq Msg Type: Mpid Configuration Message (0x0272)"
  end
  if value == 0x0273 then
    return "Seq Msg Type: Mmid Configuration Message (0x0273)"
  end
  if value == 0x0221 then
    return "Seq Msg Type: Session Configuration Acknowledgement Message (0x0221)"
  end
  if value == 0x0260 then
    return "Seq Msg Type: Order And Cancel Replace Acknowledgement Message (0x0260)"
  end
  if value == 0x0271 then
    return "Seq Msg Type: Order Modify Cancel Request Acknowledgment And Urout Message (0x0271)"
  end
  if value == 0x0262 then
    return "Seq Msg Type: Order Priority Update Acknowledgment Message (0x0262)"
  end
  if value == 0x0290 then
    return "Seq Msg Type: Execution Report Message (0x0290)"
  end
  if value == 0x0292 then
    return "Seq Msg Type: Trade Bust Correct Message (0x0292)"
  end
  if value == 0x0263 then
    return "Seq Msg Type: Application Layer Reject Message (0x0263)"
  end
  if value == 0x0347 then
    return "Seq Msg Type: Symbol Subscription Acknowledgement Message (0x0347)"
  end
  if value == 0x0349 then
    return "Seq Msg Type: Gt Begin Message (0x0349)"
  end
  if value == 0x0350 then
    return "Seq Msg Type: Gt End Message (0x0350)"
  end
  if value == 0x0352 then
    return "Seq Msg Type: Auction Price Data Message (0x0352)"
  end
  if value == 0x0348 then
    return "Seq Msg Type: Auction Request Message (0x0348)"
  end
  if value == 0x0353 then
    return "Seq Msg Type: Manual Action Request Message (0x0353)"
  end
  if value == 0x0332 then
    return "Seq Msg Type: Risk Control Acknowledgement Message (0x0332)"
  end
  if value == 0x0333 then
    return "Seq Msg Type: Risk Control Alert Message (0x0333)"
  end

  return "Seq Msg Type: Unknown("..string.format("0x%04X", value)..")"
end

-- Dissect: Seq Msg Type
nyse_nationalequities_binarygateway_pillarstream_v6_1.seq_msg_type.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.seq_msg_type.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.seq_msg_type.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.seq_msg_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.seq_msg_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sess: 32 bit session id (env_id[31:24], sess_num[23:0])

nyse_nationalequities_binarygateway_pillarstream_v6_1.sess = {}

-- Size: Sess
nyse_nationalequities_binarygateway_pillarstream_v6_1.sess.size = 4

-- Parse: Sess
nyse_nationalequities_binarygateway_pillarstream_v6_1.sess.parse = TvbRange.le_uint

-- Display: Sess
nyse_nationalequities_binarygateway_pillarstream_v6_1.sess.display = function(value)
  return "Sess: "..value
end

-- Dissect: Sess
nyse_nationalequities_binarygateway_pillarstream_v6_1.sess.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.sess.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.sess.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.sess.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.sess, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Settlement Type

nyse_nationalequities_binarygateway_pillarstream_v6_1.settlement_type = {}

-- Size: Settlement Type
nyse_nationalequities_binarygateway_pillarstream_v6_1.settlement_type.size = 1

-- Display: Settlement Type
nyse_nationalequities_binarygateway_pillarstream_v6_1.settlement_type.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Settlement Type: No Value"
  end

  if value == "0" then
    return "Settlement Type: Regular Way (0)"
  end
  if value == "1" then
    return "Settlement Type: Cash (1)"
  end

  return "Settlement Type: Unknown("..value..")"
end

-- Dissect: Settlement Type
nyse_nationalequities_binarygateway_pillarstream_v6_1.settlement_type.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.settlement_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.settlement_type.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Settlement Type: No Value"
  end

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.settlement_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Side

nyse_nationalequities_binarygateway_pillarstream_v6_1.side = {}

-- Size: Side
nyse_nationalequities_binarygateway_pillarstream_v6_1.side.size = 1

-- Parse: Side
nyse_nationalequities_binarygateway_pillarstream_v6_1.side.parse = TvbRange.uint

-- Display: Side
nyse_nationalequities_binarygateway_pillarstream_v6_1.side.labels = {
  [0] = "Side: No Change In Side (0)",
  [1] = "Side: Buy (1)",
  [2] = "Side: Sell (2)",
  [3] = "Side: Sell Short (3)",
  [4] = "Side: Sell Short Exempt (4)",
  [5] = "Side: Cross (5)",
  [6] = "Side: Cross Short (6)",
  [7] = "Side: Cross Short Exempt (7)",
}

nyse_nationalequities_binarygateway_pillarstream_v6_1.side.display = function(value)
  return nyse_nationalequities_binarygateway_pillarstream_v6_1.side.labels[value] or "Side: Unknown("..value..")"
end

-- Dissect: Side
nyse_nationalequities_binarygateway_pillarstream_v6_1.side.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.side.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.side.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Side Of Unpaired Qty: SideOfUnpairedQty enum

nyse_nationalequities_binarygateway_pillarstream_v6_1.side_of_unpaired_qty = {}

-- Size: Side Of Unpaired Qty
nyse_nationalequities_binarygateway_pillarstream_v6_1.side_of_unpaired_qty.size = 1

-- Parse: Side Of Unpaired Qty
nyse_nationalequities_binarygateway_pillarstream_v6_1.side_of_unpaired_qty.parse = TvbRange.uint

-- Display: Side Of Unpaired Qty
nyse_nationalequities_binarygateway_pillarstream_v6_1.side_of_unpaired_qty.labels = {
  [0] = "Side Of Unpaired Qty: Paired (0)",
  [1] = "Side Of Unpaired Qty: Buy Not Paired (1)",
  [2] = "Side Of Unpaired Qty: Sell Not Paired (2)",
}

nyse_nationalequities_binarygateway_pillarstream_v6_1.side_of_unpaired_qty.display = function(value)
  return nyse_nationalequities_binarygateway_pillarstream_v6_1.side_of_unpaired_qty.labels[value] or "Side Of Unpaired Qty: Unknown("..value..")"
end

-- Dissect: Side Of Unpaired Qty
nyse_nationalequities_binarygateway_pillarstream_v6_1.side_of_unpaired_qty.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.side_of_unpaired_qty.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.side_of_unpaired_qty.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.side_of_unpaired_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.side_of_unpaired_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ssr Filing Price: Sell Short Restriction Filing Price used for the auction; set to 0 if not
-- available.

nyse_nationalequities_binarygateway_pillarstream_v6_1.ssr_filing_price = {}

-- Size: Ssr Filing Price
nyse_nationalequities_binarygateway_pillarstream_v6_1.ssr_filing_price.size = 8

-- Parse: Ssr Filing Price
nyse_nationalequities_binarygateway_pillarstream_v6_1.ssr_filing_price.parse = TvbRange.le_int64

-- Display: Ssr Filing Price
nyse_nationalequities_binarygateway_pillarstream_v6_1.ssr_filing_price.display = function(value)
  return "Ssr Filing Price: "..value
end

-- Translate: Ssr Filing Price
nyse_nationalequities_binarygateway_pillarstream_v6_1.ssr_filing_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Ssr Filing Price
nyse_nationalequities_binarygateway_pillarstream_v6_1.ssr_filing_price.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.ssr_filing_price.size
  local range = buffer(offset, length)
  local raw = nyse_nationalequities_binarygateway_pillarstream_v6_1.ssr_filing_price.parse(range)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.ssr_filing_price.translate(raw)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.ssr_filing_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.ssr_filing_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Start Seq: Start sequence number

nyse_nationalequities_binarygateway_pillarstream_v6_1.start_seq = {}

-- Size: Start Seq
nyse_nationalequities_binarygateway_pillarstream_v6_1.start_seq.size = 8

-- Parse: Start Seq
nyse_nationalequities_binarygateway_pillarstream_v6_1.start_seq.parse = TvbRange.le_uint64

-- Display: Start Seq
nyse_nationalequities_binarygateway_pillarstream_v6_1.start_seq.display = function(value)
  return "Start Seq: "..value
end

-- Dissect: Start Seq
nyse_nationalequities_binarygateway_pillarstream_v6_1.start_seq.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.start_seq.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.start_seq.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.start_seq.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.start_seq, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Status: Pillar Status Code

nyse_nationalequities_binarygateway_pillarstream_v6_1.status = {}

-- Size: Status
nyse_nationalequities_binarygateway_pillarstream_v6_1.status.size = 1

-- Parse: Status
nyse_nationalequities_binarygateway_pillarstream_v6_1.status.parse = TvbRange.uint

-- Display: Status
nyse_nationalequities_binarygateway_pillarstream_v6_1.status.labels = {
  [0] = "Status: Request Processed Successfully (0)",
  [18] = "Status: Not Logged In (18)",
  [24] = "Status: Invalid Login Details (24)",
  [27] = "Status: Already Logged In (27)",
  [28] = "Status: Heartbeat Timeout (28)",
  [29] = "Status: Login Timed Out (29)",
  [33] = "Status: Invalid Message (33)",
  [54] = "Status: No Stream Permission (54)",
  [81] = "Status: Invalid Protocol Version (81)",
  [82] = "Status: Message Out Of Sequence (82)",
  [84] = "Status: Invalid Stream (84)",
  [85] = "Status: Stream Not Open (85)",
  [86] = "Status: Invalid Timestamp (86)",
  [89] = "Status: Denial Of Service (89)",
  [90] = "Status: Write Permission Revoked (90)",
  [93] = "Status: Invalid Multimessage (93)",
}

nyse_nationalequities_binarygateway_pillarstream_v6_1.status.display = function(value)
  return nyse_nationalequities_binarygateway_pillarstream_v6_1.status.labels[value] or "Status: Unknown("..value..")"
end

-- Dissect: Status
nyse_nationalequities_binarygateway_pillarstream_v6_1.status.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.status.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.status.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sub Msg Length: Length of sub message including this field

nyse_nationalequities_binarygateway_pillarstream_v6_1.sub_msg_length = {}

-- Size: Sub Msg Length
nyse_nationalequities_binarygateway_pillarstream_v6_1.sub_msg_length.size = 2

-- Parse: Sub Msg Length
nyse_nationalequities_binarygateway_pillarstream_v6_1.sub_msg_length.parse = TvbRange.le_uint

-- Display: Sub Msg Length
nyse_nationalequities_binarygateway_pillarstream_v6_1.sub_msg_length.display = function(value)
  return "Sub Msg Length: "..value
end

-- Dissect: Sub Msg Length
nyse_nationalequities_binarygateway_pillarstream_v6_1.sub_msg_length.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.sub_msg_length.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.sub_msg_length.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.sub_msg_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.sub_msg_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sub Msg Type: Code identifying sub message type

nyse_nationalequities_binarygateway_pillarstream_v6_1.sub_msg_type = {}

-- Size: Sub Msg Type
nyse_nationalequities_binarygateway_pillarstream_v6_1.sub_msg_type.size = 2

-- Parse: Sub Msg Type
nyse_nationalequities_binarygateway_pillarstream_v6_1.sub_msg_type.parse = TvbRange.le_uint

-- Display: Sub Msg Type
nyse_nationalequities_binarygateway_pillarstream_v6_1.sub_msg_type.display = function(value)
  return "Sub Msg Type: "..value
end

-- Dissect: Sub Msg Type
nyse_nationalequities_binarygateway_pillarstream_v6_1.sub_msg_type.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.sub_msg_type.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.sub_msg_type.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.sub_msg_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.sub_msg_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Subscription Status: Subscription status enum

nyse_nationalequities_binarygateway_pillarstream_v6_1.subscription_status = {}

-- Size: Subscription Status
nyse_nationalequities_binarygateway_pillarstream_v6_1.subscription_status.size = 1

-- Parse: Subscription Status
nyse_nationalequities_binarygateway_pillarstream_v6_1.subscription_status.parse = TvbRange.uint

-- Display: Subscription Status
nyse_nationalequities_binarygateway_pillarstream_v6_1.subscription_status.labels = {
  [1] = "Subscription Status: Subscribed (1)",
  [2] = "Subscription Status: Not Subscribed (2)",
}

nyse_nationalequities_binarygateway_pillarstream_v6_1.subscription_status.display = function(value)
  return nyse_nationalequities_binarygateway_pillarstream_v6_1.subscription_status.labels[value] or "Subscription Status: Unknown("..value..")"
end

-- Dissect: Subscription Status
nyse_nationalequities_binarygateway_pillarstream_v6_1.subscription_status.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.subscription_status.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.subscription_status.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.subscription_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.subscription_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol Eligibility: Session-level permission controlling eligible symbol types.

nyse_nationalequities_binarygateway_pillarstream_v6_1.symbol_eligibility = {}

-- Size: Symbol Eligibility
nyse_nationalequities_binarygateway_pillarstream_v6_1.symbol_eligibility.size = 1

-- Parse: Symbol Eligibility
nyse_nationalequities_binarygateway_pillarstream_v6_1.symbol_eligibility.parse = TvbRange.uint

-- Display: Symbol Eligibility
nyse_nationalequities_binarygateway_pillarstream_v6_1.symbol_eligibility.labels = {
  [1] = "Symbol Eligibility: All Symbols (1)",
  [2] = "Symbol Eligibility: Test Symbols Only (2)",
}

nyse_nationalequities_binarygateway_pillarstream_v6_1.symbol_eligibility.display = function(value)
  return nyse_nationalequities_binarygateway_pillarstream_v6_1.symbol_eligibility.labels[value] or "Symbol Eligibility: Unknown("..value..")"
end

-- Dissect: Symbol Eligibility
nyse_nationalequities_binarygateway_pillarstream_v6_1.symbol_eligibility.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.symbol_eligibility.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.symbol_eligibility.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.symbol_eligibility.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.symbol_eligibility, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol Id: Identification number assigned to the security

nyse_nationalequities_binarygateway_pillarstream_v6_1.symbol_id = {}

-- Size: Symbol Id
nyse_nationalequities_binarygateway_pillarstream_v6_1.symbol_id.size = 4

-- Parse: Symbol Id
nyse_nationalequities_binarygateway_pillarstream_v6_1.symbol_id.parse = TvbRange.le_uint

-- Display: Symbol Id
nyse_nationalequities_binarygateway_pillarstream_v6_1.symbol_id.display = function(value)
  return "Symbol Id: "..value
end

-- Dissect: Symbol Id
nyse_nationalequities_binarygateway_pillarstream_v6_1.symbol_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.symbol_id.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.symbol_id.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.symbol_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.symbol_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Test Symbol Indicator: Test Symbol Indicator enum

nyse_nationalequities_binarygateway_pillarstream_v6_1.test_symbol_indicator = {}

-- Size: Test Symbol Indicator
nyse_nationalequities_binarygateway_pillarstream_v6_1.test_symbol_indicator.size = 1

-- Parse: Test Symbol Indicator
nyse_nationalequities_binarygateway_pillarstream_v6_1.test_symbol_indicator.parse = TvbRange.uint

-- Display: Test Symbol Indicator
nyse_nationalequities_binarygateway_pillarstream_v6_1.test_symbol_indicator.labels = {
  [0] = "Test Symbol Indicator: Production Symbol (0)",
  [1] = "Test Symbol Indicator: Test Symbol (1)",
}

nyse_nationalequities_binarygateway_pillarstream_v6_1.test_symbol_indicator.display = function(value)
  return nyse_nationalequities_binarygateway_pillarstream_v6_1.test_symbol_indicator.labels[value] or "Test Symbol Indicator: Unknown("..value..")"
end

-- Dissect: Test Symbol Indicator
nyse_nationalequities_binarygateway_pillarstream_v6_1.test_symbol_indicator.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.test_symbol_indicator.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.test_symbol_indicator.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.test_symbol_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.test_symbol_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Threshold Breach Level: Percentage level at which the threshold breach occurred.

nyse_nationalequities_binarygateway_pillarstream_v6_1.threshold_breach_level = {}

-- Size: Threshold Breach Level
nyse_nationalequities_binarygateway_pillarstream_v6_1.threshold_breach_level.size = 1

-- Parse: Threshold Breach Level
nyse_nationalequities_binarygateway_pillarstream_v6_1.threshold_breach_level.parse = TvbRange.uint

-- Display: Threshold Breach Level
nyse_nationalequities_binarygateway_pillarstream_v6_1.threshold_breach_level.labels = {
  [0] = "Threshold Breach Level: Not Applicable (0)",
  [1] = "Threshold Breach Level: Greater Than 50 Percent (1)",
  [2] = "Threshold Breach Level: Greater Than 75 Percent (2)",
  [3] = "Threshold Breach Level: Greater Than 90 Percent (3)",
  [4] = "Threshold Breach Level: Greater Than 100 Percent (4)",
}

nyse_nationalequities_binarygateway_pillarstream_v6_1.threshold_breach_level.display = function(value)
  return nyse_nationalequities_binarygateway_pillarstream_v6_1.threshold_breach_level.labels[value] or "Threshold Breach Level: Unknown("..value..")"
end

-- Dissect: Threshold Breach Level
nyse_nationalequities_binarygateway_pillarstream_v6_1.threshold_breach_level.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.threshold_breach_level.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.threshold_breach_level.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.threshold_breach_level.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.threshold_breach_level, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Throttle Preference: ThrottlePreference enum

nyse_nationalequities_binarygateway_pillarstream_v6_1.throttle_preference = {}

-- Size: Throttle Preference
nyse_nationalequities_binarygateway_pillarstream_v6_1.throttle_preference.size = 1

-- Parse: Throttle Preference
nyse_nationalequities_binarygateway_pillarstream_v6_1.throttle_preference.parse = TvbRange.uint

-- Display: Throttle Preference
nyse_nationalequities_binarygateway_pillarstream_v6_1.throttle_preference.labels = {
  [0] = "Throttle Preference: Queue Orders (0)",
  [1] = "Throttle Preference: Reject Orders (1)",
}

nyse_nationalequities_binarygateway_pillarstream_v6_1.throttle_preference.display = function(value)
  return nyse_nationalequities_binarygateway_pillarstream_v6_1.throttle_preference.labels[value] or "Throttle Preference: Unknown("..value..")"
end

-- Dissect: Throttle Preference
nyse_nationalequities_binarygateway_pillarstream_v6_1.throttle_preference.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.throttle_preference.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.throttle_preference.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.throttle_preference.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.throttle_preference, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Throttle Threshold: Maximum number of inbound messages allowed in the throttle window.

nyse_nationalequities_binarygateway_pillarstream_v6_1.throttle_threshold = {}

-- Size: Throttle Threshold
nyse_nationalequities_binarygateway_pillarstream_v6_1.throttle_threshold.size = 2

-- Parse: Throttle Threshold
nyse_nationalequities_binarygateway_pillarstream_v6_1.throttle_threshold.parse = TvbRange.le_uint

-- Display: Throttle Threshold
nyse_nationalequities_binarygateway_pillarstream_v6_1.throttle_threshold.display = function(value)
  return "Throttle Threshold: "..value
end

-- Dissect: Throttle Threshold
nyse_nationalequities_binarygateway_pillarstream_v6_1.throttle_threshold.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.throttle_threshold.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.throttle_threshold.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.throttle_threshold.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.throttle_threshold, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Throttle Window: Time period over which the throttle threshold is enforced.

nyse_nationalequities_binarygateway_pillarstream_v6_1.throttle_window = {}

-- Size: Throttle Window
nyse_nationalequities_binarygateway_pillarstream_v6_1.throttle_window.size = 2

-- Parse: Throttle Window
nyse_nationalequities_binarygateway_pillarstream_v6_1.throttle_window.parse = TvbRange.le_uint

-- Display: Throttle Window
nyse_nationalequities_binarygateway_pillarstream_v6_1.throttle_window.display = function(value)
  return "Throttle Window: "..value
end

-- Dissect: Throttle Window
nyse_nationalequities_binarygateway_pillarstream_v6_1.throttle_window.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.throttle_window.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.throttle_window.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.throttle_window.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.throttle_window, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Time Limit: Microsecond time period. Must be specified for RiskControlTypes: Activity-based
-- Rolling Transaction/Volume/Percentage; Activity-based Global Risk Mitigation Protection; Max
-- Duplicative Orders; Order Rate Threshold – Max Orders across All Symbols. For other
-- RiskControlTypes set to 0.

nyse_nationalequities_binarygateway_pillarstream_v6_1.time_limit = {}

-- Size: Time Limit
nyse_nationalequities_binarygateway_pillarstream_v6_1.time_limit.size = 4

-- Parse: Time Limit
nyse_nationalequities_binarygateway_pillarstream_v6_1.time_limit.parse = TvbRange.le_int

-- Display: Time Limit
nyse_nationalequities_binarygateway_pillarstream_v6_1.time_limit.display = function(value)
  return "Time Limit: "..value
end

-- Dissect: Time Limit
nyse_nationalequities_binarygateway_pillarstream_v6_1.time_limit.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.time_limit.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.time_limit.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.time_limit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.time_limit, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Timestamp: Message timestamp

nyse_nationalequities_binarygateway_pillarstream_v6_1.timestamp = {}

-- Size: Timestamp
nyse_nationalequities_binarygateway_pillarstream_v6_1.timestamp.size = 8

-- Parse: Timestamp
nyse_nationalequities_binarygateway_pillarstream_v6_1.timestamp.parse = TvbRange.le_uint64

-- Dissect: Timestamp
nyse_nationalequities_binarygateway_pillarstream_v6_1.timestamp.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.timestamp.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.timestamp.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.timestamp
  if nyse_nationalequities_binarygateway_pillarstream_v6_1.timestamp_format == 3 then field = omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.timestamp_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Trading Mpv: Numeric value of the Trading Minimum Price Variation for the MPVLevel and Price
-- defined in this message.

nyse_nationalequities_binarygateway_pillarstream_v6_1.trading_mpv = {}

-- Size: Trading Mpv
nyse_nationalequities_binarygateway_pillarstream_v6_1.trading_mpv.size = 8

-- Parse: Trading Mpv
nyse_nationalequities_binarygateway_pillarstream_v6_1.trading_mpv.parse = TvbRange.le_int64

-- Display: Trading Mpv
nyse_nationalequities_binarygateway_pillarstream_v6_1.trading_mpv.display = function(value)
  return "Trading Mpv: "..value
end

-- Translate: Trading Mpv
nyse_nationalequities_binarygateway_pillarstream_v6_1.trading_mpv.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Trading Mpv
nyse_nationalequities_binarygateway_pillarstream_v6_1.trading_mpv.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.trading_mpv.size
  local range = buffer(offset, length)
  local raw = nyse_nationalequities_binarygateway_pillarstream_v6_1.trading_mpv.parse(range)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.trading_mpv.translate(raw)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.trading_mpv.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.trading_mpv, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Transact Time: Exchange application time.

nyse_nationalequities_binarygateway_pillarstream_v6_1.transact_time = {}

-- Size: Transact Time
nyse_nationalequities_binarygateway_pillarstream_v6_1.transact_time.size = 8

-- Parse: Transact Time
nyse_nationalequities_binarygateway_pillarstream_v6_1.transact_time.parse = TvbRange.le_uint64

-- Dissect: Transact Time
nyse_nationalequities_binarygateway_pillarstream_v6_1.transact_time.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.transact_time.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.transact_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.transact_time
  if nyse_nationalequities_binarygateway_pillarstream_v6_1.timestamp_format == 3 then field = omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.transact_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Unpaired Qty: Unpaired at- and better-priced shares relative to Price, excluding DMM.

nyse_nationalequities_binarygateway_pillarstream_v6_1.unpaired_qty = {}

-- Size: Unpaired Qty
nyse_nationalequities_binarygateway_pillarstream_v6_1.unpaired_qty.size = 4

-- Parse: Unpaired Qty
nyse_nationalequities_binarygateway_pillarstream_v6_1.unpaired_qty.parse = TvbRange.le_uint

-- Display: Unpaired Qty
nyse_nationalequities_binarygateway_pillarstream_v6_1.unpaired_qty.display = function(value)
  return "Unpaired Qty: "..value
end

-- Dissect: Unpaired Qty
nyse_nationalequities_binarygateway_pillarstream_v6_1.unpaired_qty.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.unpaired_qty.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.unpaired_qty.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.unpaired_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.unpaired_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Usd Calculation 1: Gross Credit calculation for open orders.

nyse_nationalequities_binarygateway_pillarstream_v6_1.usd_calculation_1 = {}

-- Size: Usd Calculation 1
nyse_nationalequities_binarygateway_pillarstream_v6_1.usd_calculation_1.size = 8

-- Parse: Usd Calculation 1
nyse_nationalequities_binarygateway_pillarstream_v6_1.usd_calculation_1.parse = TvbRange.le_int64

-- Display: Usd Calculation 1
nyse_nationalequities_binarygateway_pillarstream_v6_1.usd_calculation_1.display = function(value)
  return "Usd Calculation 1: "..value
end

-- Dissect: Usd Calculation 1
nyse_nationalequities_binarygateway_pillarstream_v6_1.usd_calculation_1.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.usd_calculation_1.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.usd_calculation_1.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.usd_calculation_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.usd_calculation_1, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Usd Calculation 2: Gross Credit calculation for auction orders.

nyse_nationalequities_binarygateway_pillarstream_v6_1.usd_calculation_2 = {}

-- Size: Usd Calculation 2
nyse_nationalequities_binarygateway_pillarstream_v6_1.usd_calculation_2.size = 8

-- Parse: Usd Calculation 2
nyse_nationalequities_binarygateway_pillarstream_v6_1.usd_calculation_2.parse = TvbRange.le_int64

-- Display: Usd Calculation 2
nyse_nationalequities_binarygateway_pillarstream_v6_1.usd_calculation_2.display = function(value)
  return "Usd Calculation 2: "..value
end

-- Dissect: Usd Calculation 2
nyse_nationalequities_binarygateway_pillarstream_v6_1.usd_calculation_2.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.usd_calculation_2.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.usd_calculation_2.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.usd_calculation_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.usd_calculation_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Usd Calculation 3: Gross Credit calculation for executed orders.

nyse_nationalequities_binarygateway_pillarstream_v6_1.usd_calculation_3 = {}

-- Size: Usd Calculation 3
nyse_nationalequities_binarygateway_pillarstream_v6_1.usd_calculation_3.size = 8

-- Parse: Usd Calculation 3
nyse_nationalequities_binarygateway_pillarstream_v6_1.usd_calculation_3.parse = TvbRange.le_int64

-- Display: Usd Calculation 3
nyse_nationalequities_binarygateway_pillarstream_v6_1.usd_calculation_3.display = function(value)
  return "Usd Calculation 3: "..value
end

-- Dissect: Usd Calculation 3
nyse_nationalequities_binarygateway_pillarstream_v6_1.usd_calculation_3.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.usd_calculation_3.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.usd_calculation_3.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.usd_calculation_3.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.usd_calculation_3, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Usd Calculation 4: Gross Credit calculation for executed auction orders.

nyse_nationalequities_binarygateway_pillarstream_v6_1.usd_calculation_4 = {}

-- Size: Usd Calculation 4
nyse_nationalequities_binarygateway_pillarstream_v6_1.usd_calculation_4.size = 8

-- Parse: Usd Calculation 4
nyse_nationalequities_binarygateway_pillarstream_v6_1.usd_calculation_4.parse = TvbRange.le_int64

-- Display: Usd Calculation 4
nyse_nationalequities_binarygateway_pillarstream_v6_1.usd_calculation_4.display = function(value)
  return "Usd Calculation 4: "..value
end

-- Dissect: Usd Calculation 4
nyse_nationalequities_binarygateway_pillarstream_v6_1.usd_calculation_4.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.usd_calculation_4.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.usd_calculation_4.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.usd_calculation_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.usd_calculation_4, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Usd Limit: US Dollar limit. Must be specified for RiskControlTypes: Single Order Max Notional
-- Value; Gross Credit – Executed/Open/Open+Executed; Limit Order Price Protection – Custom Limits.
-- For other RiskControlTypes set to 0.

nyse_nationalequities_binarygateway_pillarstream_v6_1.usd_limit = {}

-- Size: Usd Limit
nyse_nationalequities_binarygateway_pillarstream_v6_1.usd_limit.size = 8

-- Parse: Usd Limit
nyse_nationalequities_binarygateway_pillarstream_v6_1.usd_limit.parse = TvbRange.le_int64

-- Display: Usd Limit
nyse_nationalequities_binarygateway_pillarstream_v6_1.usd_limit.display = function(value)
  return "Usd Limit: "..value
end

-- Dissect: Usd Limit
nyse_nationalequities_binarygateway_pillarstream_v6_1.usd_limit.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.usd_limit.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.usd_limit.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.usd_limit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.usd_limit, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- User Data: Customer defined up to 8 characters; only printable ASCII characters allowed,
-- excluding comma, semicolon, pipe delimiter, “at” symbol, greater than/less than, ampersand (&)
-- and single/double quotation mark..

nyse_nationalequities_binarygateway_pillarstream_v6_1.user_data = {}

-- Size: User Data
nyse_nationalequities_binarygateway_pillarstream_v6_1.user_data.size = 8

-- Display: User Data
nyse_nationalequities_binarygateway_pillarstream_v6_1.user_data.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "User Data: No Value"
  end

  return "User Data: "..value
end

-- Dissect: User Data
nyse_nationalequities_binarygateway_pillarstream_v6_1.user_data.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.user_data.size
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

  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.user_data.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.user_data, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- User Session Status: Indicates the status of the gateway session.

nyse_nationalequities_binarygateway_pillarstream_v6_1.user_session_status = {}

-- Size: User Session Status
nyse_nationalequities_binarygateway_pillarstream_v6_1.user_session_status.size = 1

-- Parse: User Session Status
nyse_nationalequities_binarygateway_pillarstream_v6_1.user_session_status.parse = TvbRange.uint

-- Display: User Session Status
nyse_nationalequities_binarygateway_pillarstream_v6_1.user_session_status.labels = {
  [1] = "User Session Status: Active (1)",
  [2] = "User Session Status: Inactive (2)",
  [3] = "User Session Status: Prospect (3)",
}

nyse_nationalequities_binarygateway_pillarstream_v6_1.user_session_status.display = function(value)
  return nyse_nationalequities_binarygateway_pillarstream_v6_1.user_session_status.labels[value] or "User Session Status: Unknown("..value..")"
end

-- Dissect: User Session Status
nyse_nationalequities_binarygateway_pillarstream_v6_1.user_session_status.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.user_session_status.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.user_session_status.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.user_session_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.user_session_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- User Session Type: Defines the permission type assigned to the gateway session.

nyse_nationalequities_binarygateway_pillarstream_v6_1.user_session_type = {}

-- Size: User Session Type
nyse_nationalequities_binarygateway_pillarstream_v6_1.user_session_type.size = 1

-- Parse: User Session Type
nyse_nationalequities_binarygateway_pillarstream_v6_1.user_session_type.parse = TvbRange.uint

-- Display: User Session Type
nyse_nationalequities_binarygateway_pillarstream_v6_1.user_session_type.labels = {
  [1] = "User Session Type: Customer (1)",
  [2] = "User Session Type: Service Bureau (2)",
  [3] = "User Session Type: Designated Market Maker (3)",
  [4] = "User Session Type: Options Market Maker (4)",
  [12] = "User Session Type: Risk Admin (12)",
}

nyse_nationalequities_binarygateway_pillarstream_v6_1.user_session_type.display = function(value)
  return nyse_nationalequities_binarygateway_pillarstream_v6_1.user_session_type.labels[value] or "User Session Type: Unknown("..value..")"
end

-- Dissect: User Session Type
nyse_nationalequities_binarygateway_pillarstream_v6_1.user_session_type.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.user_session_type.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.user_session_type.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.user_session_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.user_session_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Username: Unique identifier of the gateway session – SenderCompID.

nyse_nationalequities_binarygateway_pillarstream_v6_1.username = {}

-- Size: Username
nyse_nationalequities_binarygateway_pillarstream_v6_1.username.size = 16

-- Display: Username
nyse_nationalequities_binarygateway_pillarstream_v6_1.username.display = function(value)
  return "Username: "..value
end

-- Dissect: Username
nyse_nationalequities_binarygateway_pillarstream_v6_1.username.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.username.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.username.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.username, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Value: Stream identifier value (stream_type[31:24], user_id[23:8], sub_id[7:0])

nyse_nationalequities_binarygateway_pillarstream_v6_1.value = {}

-- Size: Value
nyse_nationalequities_binarygateway_pillarstream_v6_1.value.size = 4

-- Parse: Value
nyse_nationalequities_binarygateway_pillarstream_v6_1.value.parse = TvbRange.le_uint

-- Display: Value
nyse_nationalequities_binarygateway_pillarstream_v6_1.value.display = function(value)
  return "Value: "..value
end

-- Dissect: Value
nyse_nationalequities_binarygateway_pillarstream_v6_1.value.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.value.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.value.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Version: Protocol version, should be 1.1

nyse_nationalequities_binarygateway_pillarstream_v6_1.version = {}

-- Size: Version
nyse_nationalequities_binarygateway_pillarstream_v6_1.version.size = 20

-- Display: Version
nyse_nationalequities_binarygateway_pillarstream_v6_1.version.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Version: No Value"
  end

  return "Version: "..value
end

-- Dissect: Version
nyse_nationalequities_binarygateway_pillarstream_v6_1.version.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.version.size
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

  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.version, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Working Away From Display: Indicates whether the working price differs from the display price.

nyse_nationalequities_binarygateway_pillarstream_v6_1.working_away_from_display = {}

-- Size: Working Away From Display
nyse_nationalequities_binarygateway_pillarstream_v6_1.working_away_from_display.size = 1

-- Parse: Working Away From Display
nyse_nationalequities_binarygateway_pillarstream_v6_1.working_away_from_display.parse = TvbRange.uint

-- Display: Working Away From Display
nyse_nationalequities_binarygateway_pillarstream_v6_1.working_away_from_display.labels = {
  [0] = "Working Away From Display: Same As Display (0)",
  [1] = "Working Away From Display: Different From Display (1)",
}

nyse_nationalequities_binarygateway_pillarstream_v6_1.working_away_from_display.display = function(value)
  return nyse_nationalequities_binarygateway_pillarstream_v6_1.working_away_from_display.labels[value] or "Working Away From Display: Unknown("..value..")"
end

-- Dissect: Working Away From Display
nyse_nationalequities_binarygateway_pillarstream_v6_1.working_away_from_display.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.working_away_from_display.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.working_away_from_display.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.working_away_from_display.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.working_away_from_display, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Working Price: Working price in the range 0.000001 to 999999.999999.

nyse_nationalequities_binarygateway_pillarstream_v6_1.working_price = {}

-- Size: Working Price
nyse_nationalequities_binarygateway_pillarstream_v6_1.working_price.size = 8

-- Parse: Working Price
nyse_nationalequities_binarygateway_pillarstream_v6_1.working_price.parse = TvbRange.le_int64

-- Display: Working Price
nyse_nationalequities_binarygateway_pillarstream_v6_1.working_price.display = function(value)
  return "Working Price: "..value
end

-- Translate: Working Price
nyse_nationalequities_binarygateway_pillarstream_v6_1.working_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Working Price
nyse_nationalequities_binarygateway_pillarstream_v6_1.working_price.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_binarygateway_pillarstream_v6_1.working_price.size
  local range = buffer(offset, length)
  local raw = nyse_nationalequities_binarygateway_pillarstream_v6_1.working_price.parse(range)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.working_price.translate(raw)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.working_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.working_price, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Nyse NationalEquities BinaryGateway PillarStream 6.1
-----------------------------------------------------------------------

-- ***********************************************************************
-- Risk Control Alert Message: Provides notification of threshold or breach events, reinstatement
-- events, and kill switch actions for firms using Pillar Risk Controls.

nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_control_alert_message = {}

-- Read runtime size of: Risk Control Alert Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_control_alert_message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Seq Msg Length
  local seq_msg_length = buffer(offset - 2, 2):le_uint()

  return seq_msg_length - 4
end

-- Display: Risk Control Alert Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_control_alert_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Risk Control Alert Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_control_alert_message.fields = function(buffer, offset, packet, parent, size_of_risk_control_alert_message)
  local index = offset

  -- Symbol Id: u32
  index, symbol_id = nyse_nationalequities_binarygateway_pillarstream_v6_1.symbol_id.dissect(buffer, index, packet, parent)

  -- Mpid: zchar(4)
  index, mpid = nyse_nationalequities_binarygateway_pillarstream_v6_1.mpid.dissect(buffer, index, packet, parent)

  -- Market Maker NUL: zchar(10)
  index, market_maker_nul = nyse_nationalequities_binarygateway_pillarstream_v6_1.market_maker_nul.dissect(buffer, index, packet, parent)

  -- MPSubID 4: zchar(4)
  index, mpsubid_4 = nyse_nationalequities_binarygateway_pillarstream_v6_1.mpsubid_4.dissect(buffer, index, packet, parent)

  -- Reserved 4: u32
  if show.padding then
    index, reserved_4 = nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_4.size
  end

  -- Clearing Number: zchar(5)
  index, clearing_number = nyse_nationalequities_binarygateway_pillarstream_v6_1.clearing_number.dissect(buffer, index, packet, parent)

  -- Risk User Crd: u32
  index, risk_user_crd = nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_user_crd.dissect(buffer, index, packet, parent)

  -- Risk User Type: char
  index, risk_user_type = nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_user_type.dissect(buffer, index, packet, parent)

  -- Risk Control Type: u8
  index, risk_control_type = nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_control_type.dissect(buffer, index, packet, parent)

  -- Usd Limit: i64
  index, usd_limit = nyse_nationalequities_binarygateway_pillarstream_v6_1.usd_limit.dissect(buffer, index, packet, parent)

  -- Time Limit: i32
  index, time_limit = nyse_nationalequities_binarygateway_pillarstream_v6_1.time_limit.dissect(buffer, index, packet, parent)

  -- Percentage Limit: i32
  index, percentage_limit = nyse_nationalequities_binarygateway_pillarstream_v6_1.percentage_limit.dissect(buffer, index, packet, parent)

  -- Count Limit: i32
  index, count_limit = nyse_nationalequities_binarygateway_pillarstream_v6_1.count_limit.dissect(buffer, index, packet, parent)

  -- Breach Action Response: u8
  index, breach_action_response = nyse_nationalequities_binarygateway_pillarstream_v6_1.breach_action_response.dissect(buffer, index, packet, parent)

  -- Ioc Attribution: u8
  index, ioc_attribution = nyse_nationalequities_binarygateway_pillarstream_v6_1.ioc_attribution.dissect(buffer, index, packet, parent)

  -- Usd Calculation 1: i64
  index, usd_calculation_1 = nyse_nationalequities_binarygateway_pillarstream_v6_1.usd_calculation_1.dissect(buffer, index, packet, parent)

  -- Usd Calculation 2: i64
  index, usd_calculation_2 = nyse_nationalequities_binarygateway_pillarstream_v6_1.usd_calculation_2.dissect(buffer, index, packet, parent)

  -- Usd Calculation 3: i64
  index, usd_calculation_3 = nyse_nationalequities_binarygateway_pillarstream_v6_1.usd_calculation_3.dissect(buffer, index, packet, parent)

  -- Usd Calculation 4: i64
  index, usd_calculation_4 = nyse_nationalequities_binarygateway_pillarstream_v6_1.usd_calculation_4.dissect(buffer, index, packet, parent)

  -- Count Calculation: u32
  index, count_calculation = nyse_nationalequities_binarygateway_pillarstream_v6_1.count_calculation.dissect(buffer, index, packet, parent)

  -- Risk Action Type: u8
  index, risk_action_type = nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_action_type.dissect(buffer, index, packet, parent)

  -- Threshold Breach Level: u8
  index, threshold_breach_level = nyse_nationalequities_binarygateway_pillarstream_v6_1.threshold_breach_level.dissect(buffer, index, packet, parent)

  -- Blocked By Breach Indicator: u8
  index, blocked_by_breach_indicator = nyse_nationalequities_binarygateway_pillarstream_v6_1.blocked_by_breach_indicator.dissect(buffer, index, packet, parent)

  -- Blocked By Kill Switch Indicator: u8
  index, blocked_by_kill_switch_indicator = nyse_nationalequities_binarygateway_pillarstream_v6_1.blocked_by_kill_switch_indicator.dissect(buffer, index, packet, parent)

  -- Reinstatement Required By Self: u8
  index, reinstatement_required_by_self = nyse_nationalequities_binarygateway_pillarstream_v6_1.reinstatement_required_by_self.dissect(buffer, index, packet, parent)

  -- Reinstatement Required By Other: u8
  index, reinstatement_required_by_other = nyse_nationalequities_binarygateway_pillarstream_v6_1.reinstatement_required_by_other.dissect(buffer, index, packet, parent)

  -- Reserved 200: zchar(200)
  if show.padding then
    index, reserved_200 = nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_200.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_200.size
  end

  return index
end

-- Dissect: Risk Control Alert Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_control_alert_message.dissect = function(buffer, offset, packet, parent, size_of_risk_control_alert_message)
  local size_of_risk_control_alert_message = nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_control_alert_message.size(buffer, offset)
  local index = offset + size_of_risk_control_alert_message

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.risk_control_alert_message, buffer(offset, 0))
    local current = nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_control_alert_message.fields(buffer, offset, packet, parent, size_of_risk_control_alert_message)
    tree.set_len(parent, size_of_risk_control_alert_message)
    local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_control_alert_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_control_alert_message.fields(buffer, offset, packet, parent, size_of_risk_control_alert_message)

    return index
  end
end

-- ***********************************************************************
-- Risk Control Acknowledgement Message: Provides current configurations and calculations of a Risk
-- Entity for Pillar Risk Controls.

nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_control_acknowledgement_message = {}

-- Read runtime size of: Risk Control Acknowledgement Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_control_acknowledgement_message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Seq Msg Length
  local seq_msg_length = buffer(offset - 2, 2):le_uint()

  return seq_msg_length - 4
end

-- Display: Risk Control Acknowledgement Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_control_acknowledgement_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Risk Control Acknowledgement Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_control_acknowledgement_message.fields = function(buffer, offset, packet, parent, size_of_risk_control_acknowledgement_message)
  local index = offset

  -- Symbol Id: u32
  index, symbol_id = nyse_nationalequities_binarygateway_pillarstream_v6_1.symbol_id.dissect(buffer, index, packet, parent)

  -- Mpid: zchar(4)
  index, mpid = nyse_nationalequities_binarygateway_pillarstream_v6_1.mpid.dissect(buffer, index, packet, parent)

  -- Market Maker NUL: zchar(10)
  index, market_maker_nul = nyse_nationalequities_binarygateway_pillarstream_v6_1.market_maker_nul.dissect(buffer, index, packet, parent)

  -- MPSubID 4: zchar(4)
  index, mpsubid_4 = nyse_nationalequities_binarygateway_pillarstream_v6_1.mpsubid_4.dissect(buffer, index, packet, parent)

  -- Reserved 4: u32
  if show.padding then
    index, reserved_4 = nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_4.size
  end

  -- Clearing Number: zchar(5)
  index, clearing_number = nyse_nationalequities_binarygateway_pillarstream_v6_1.clearing_number.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: u64
  index, cl_ord_id = nyse_nationalequities_binarygateway_pillarstream_v6_1.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Risk Ack Type: u8
  index, risk_ack_type = nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_ack_type.dissect(buffer, index, packet, parent)

  -- Risk User Crd: u32
  index, risk_user_crd = nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_user_crd.dissect(buffer, index, packet, parent)

  -- Risk User Type: char
  index, risk_user_type = nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_user_type.dissect(buffer, index, packet, parent)

  -- Risk Control Type: u8
  index, risk_control_type = nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_control_type.dissect(buffer, index, packet, parent)

  -- Risk Control Activation: u8
  index, risk_control_activation = nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_control_activation.dissect(buffer, index, packet, parent)

  -- Risk Action Type: u8
  index, risk_action_type = nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_action_type.dissect(buffer, index, packet, parent)

  -- Usd Limit: i64
  index, usd_limit = nyse_nationalequities_binarygateway_pillarstream_v6_1.usd_limit.dissect(buffer, index, packet, parent)

  -- Time Limit: i32
  index, time_limit = nyse_nationalequities_binarygateway_pillarstream_v6_1.time_limit.dissect(buffer, index, packet, parent)

  -- Percentage Limit: i32
  index, percentage_limit = nyse_nationalequities_binarygateway_pillarstream_v6_1.percentage_limit.dissect(buffer, index, packet, parent)

  -- Count Limit: i32
  index, count_limit = nyse_nationalequities_binarygateway_pillarstream_v6_1.count_limit.dissect(buffer, index, packet, parent)

  -- Breach Action Response: u8
  index, breach_action_response = nyse_nationalequities_binarygateway_pillarstream_v6_1.breach_action_response.dissect(buffer, index, packet, parent)

  -- Ioc Attribution: u8
  index, ioc_attribution = nyse_nationalequities_binarygateway_pillarstream_v6_1.ioc_attribution.dissect(buffer, index, packet, parent)

  -- Usd Calculation 1: i64
  index, usd_calculation_1 = nyse_nationalequities_binarygateway_pillarstream_v6_1.usd_calculation_1.dissect(buffer, index, packet, parent)

  -- Usd Calculation 2: i64
  index, usd_calculation_2 = nyse_nationalequities_binarygateway_pillarstream_v6_1.usd_calculation_2.dissect(buffer, index, packet, parent)

  -- Usd Calculation 3: i64
  index, usd_calculation_3 = nyse_nationalequities_binarygateway_pillarstream_v6_1.usd_calculation_3.dissect(buffer, index, packet, parent)

  -- Usd Calculation 4: i64
  index, usd_calculation_4 = nyse_nationalequities_binarygateway_pillarstream_v6_1.usd_calculation_4.dissect(buffer, index, packet, parent)

  -- Count Calculation: u32
  index, count_calculation = nyse_nationalequities_binarygateway_pillarstream_v6_1.count_calculation.dissect(buffer, index, packet, parent)

  -- Blocked By Breach Indicator: u8
  index, blocked_by_breach_indicator = nyse_nationalequities_binarygateway_pillarstream_v6_1.blocked_by_breach_indicator.dissect(buffer, index, packet, parent)

  -- Blocked By Kill Switch Indicator: u8
  index, blocked_by_kill_switch_indicator = nyse_nationalequities_binarygateway_pillarstream_v6_1.blocked_by_kill_switch_indicator.dissect(buffer, index, packet, parent)

  -- Reinstatement Required By Self: u8
  index, reinstatement_required_by_self = nyse_nationalequities_binarygateway_pillarstream_v6_1.reinstatement_required_by_self.dissect(buffer, index, packet, parent)

  -- Reinstatement Required By Other: u8
  index, reinstatement_required_by_other = nyse_nationalequities_binarygateway_pillarstream_v6_1.reinstatement_required_by_other.dissect(buffer, index, packet, parent)

  -- Risk Range Id: u8
  index, risk_range_id = nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_range_id.dissect(buffer, index, packet, parent)

  -- Risk Minimum Value: i64
  index, risk_minimum_value = nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_minimum_value.dissect(buffer, index, packet, parent)

  -- Price Scale: u8
  index, price_scale = nyse_nationalequities_binarygateway_pillarstream_v6_1.price_scale.dissect(buffer, index, packet, parent)

  -- Reserved 190: zchar(190)
  if show.padding then
    index, reserved_190 = nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_190.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_190.size
  end

  return index
end

-- Dissect: Risk Control Acknowledgement Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_control_acknowledgement_message.dissect = function(buffer, offset, packet, parent, size_of_risk_control_acknowledgement_message)
  local size_of_risk_control_acknowledgement_message = nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_control_acknowledgement_message.size(buffer, offset)
  local index = offset + size_of_risk_control_acknowledgement_message

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.risk_control_acknowledgement_message, buffer(offset, 0))
    local current = nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_control_acknowledgement_message.fields(buffer, offset, packet, parent, size_of_risk_control_acknowledgement_message)
    tree.set_len(parent, size_of_risk_control_acknowledgement_message)
    local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_control_acknowledgement_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_control_acknowledgement_message.fields(buffer, offset, packet, parent, size_of_risk_control_acknowledgement_message)

    return index
  end
end

-- ***********************************************************************
-- Stream Id: Pillar Stream Protocol Stream Identifier

nyse_nationalequities_binarygateway_pillarstream_v6_1.stream_id = {}

-- Size: Stream Id
nyse_nationalequities_binarygateway_pillarstream_v6_1.stream_id.size =
  nyse_nationalequities_binarygateway_pillarstream_v6_1.sess.size + 
  nyse_nationalequities_binarygateway_pillarstream_v6_1.value.size

-- Display: Stream Id
nyse_nationalequities_binarygateway_pillarstream_v6_1.stream_id.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Stream Id
nyse_nationalequities_binarygateway_pillarstream_v6_1.stream_id.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sess: 4 Byte Unsigned Fixed Width Integer
  index, sess = nyse_nationalequities_binarygateway_pillarstream_v6_1.sess.dissect(buffer, index, packet, parent)

  -- Value: 4 Byte Unsigned Fixed Width Integer
  index, value = nyse_nationalequities_binarygateway_pillarstream_v6_1.value.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Stream Id
nyse_nationalequities_binarygateway_pillarstream_v6_1.stream_id.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.stream_id, buffer(offset, 0))
    local index = nyse_nationalequities_binarygateway_pillarstream_v6_1.stream_id.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.stream_id.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nationalequities_binarygateway_pillarstream_v6_1.stream_id.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Manual Action Id

nyse_nationalequities_binarygateway_pillarstream_v6_1.manual_action_id = {}

-- Size: Manual Action Id
nyse_nationalequities_binarygateway_pillarstream_v6_1.manual_action_id.size =
  nyse_nationalequities_binarygateway_pillarstream_v6_1.stream_id.size + 
  nyse_nationalequities_binarygateway_pillarstream_v6_1.seq.size

-- Display: Manual Action Id
nyse_nationalequities_binarygateway_pillarstream_v6_1.manual_action_id.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Manual Action Id
nyse_nationalequities_binarygateway_pillarstream_v6_1.manual_action_id.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Stream Id: Struct of 2 fields
  index, stream_id = nyse_nationalequities_binarygateway_pillarstream_v6_1.stream_id.dissect(buffer, index, packet, parent)

  -- Seq: u64
  index, seq = nyse_nationalequities_binarygateway_pillarstream_v6_1.seq.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Manual Action Id
nyse_nationalequities_binarygateway_pillarstream_v6_1.manual_action_id.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.manual_action_id, buffer(offset, 0))
    local index = nyse_nationalequities_binarygateway_pillarstream_v6_1.manual_action_id.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.manual_action_id.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nationalequities_binarygateway_pillarstream_v6_1.manual_action_id.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Manual Action Request Message: Manual action details initiated by a DMM on the NYSE Trading Floor
-- via DBK GUI.

nyse_nationalequities_binarygateway_pillarstream_v6_1.manual_action_request_message = {}

-- Read runtime size of: Manual Action Request Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.manual_action_request_message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Seq Msg Length
  local seq_msg_length = buffer(offset - 2, 2):le_uint()

  return seq_msg_length - 4
end

-- Display: Manual Action Request Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.manual_action_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Manual Action Request Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.manual_action_request_message.fields = function(buffer, offset, packet, parent, size_of_manual_action_request_message)
  local index = offset

  -- Transact Time: Timestamp
  index, transact_time = nyse_nationalequities_binarygateway_pillarstream_v6_1.transact_time.dissect(buffer, index, packet, parent)

  -- Symbol Id: u32
  index, symbol_id = nyse_nationalequities_binarygateway_pillarstream_v6_1.symbol_id.dissect(buffer, index, packet, parent)

  -- Introducing Badge Id: zchar(4)
  index, introducing_badge_id = nyse_nationalequities_binarygateway_pillarstream_v6_1.introducing_badge_id.dissect(buffer, index, packet, parent)

  -- Mpid: zchar(4)
  index, mpid = nyse_nationalequities_binarygateway_pillarstream_v6_1.mpid.dissect(buffer, index, packet, parent)

  -- Mmid: u32
  index, mmid = nyse_nationalequities_binarygateway_pillarstream_v6_1.mmid.dissect(buffer, index, packet, parent)

  -- Manual Action Id: Struct of 2 fields
  index, manual_action_id = nyse_nationalequities_binarygateway_pillarstream_v6_1.manual_action_id.dissect(buffer, index, packet, parent)

  -- Side: u8
  index, side = nyse_nationalequities_binarygateway_pillarstream_v6_1.side.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = nyse_nationalequities_binarygateway_pillarstream_v6_1.price.dissect(buffer, index, packet, parent)

  -- Dmm Requested Qty: u32
  index, dmm_requested_qty = nyse_nationalequities_binarygateway_pillarstream_v6_1.dmm_requested_qty.dissect(buffer, index, packet, parent)

  -- Dmm Available Qty: u32
  index, dmm_available_qty = nyse_nationalequities_binarygateway_pillarstream_v6_1.dmm_available_qty.dissect(buffer, index, packet, parent)

  -- Dmm Allocated Qty: u32
  index, dmm_allocated_qty = nyse_nationalequities_binarygateway_pillarstream_v6_1.dmm_allocated_qty.dissect(buffer, index, packet, parent)

  -- Ssr Filing Price: Price
  index, ssr_filing_price = nyse_nationalequities_binarygateway_pillarstream_v6_1.ssr_filing_price.dissect(buffer, index, packet, parent)

  -- Manual Override: u8
  index, manual_override = nyse_nationalequities_binarygateway_pillarstream_v6_1.manual_override.dissect(buffer, index, packet, parent)

  -- Manual Override Reason: char(20)
  index, manual_override_reason = nyse_nationalequities_binarygateway_pillarstream_v6_1.manual_override_reason.dissect(buffer, index, packet, parent)

  -- Manual Action Type: u8
  index, manual_action_type = nyse_nationalequities_binarygateway_pillarstream_v6_1.manual_action_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Manual Action Request Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.manual_action_request_message.dissect = function(buffer, offset, packet, parent, size_of_manual_action_request_message)
  local size_of_manual_action_request_message = nyse_nationalequities_binarygateway_pillarstream_v6_1.manual_action_request_message.size(buffer, offset)
  local index = offset + size_of_manual_action_request_message

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.manual_action_request_message, buffer(offset, 0))
    local current = nyse_nationalequities_binarygateway_pillarstream_v6_1.manual_action_request_message.fields(buffer, offset, packet, parent, size_of_manual_action_request_message)
    tree.set_len(parent, size_of_manual_action_request_message)
    local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.manual_action_request_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nyse_nationalequities_binarygateway_pillarstream_v6_1.manual_action_request_message.fields(buffer, offset, packet, parent, size_of_manual_action_request_message)

    return index
  end
end

-- ***********************************************************************
-- Auction Request Message: Request from Pillar to open, re-open, or close a symbol with an auction
-- trade.

nyse_nationalequities_binarygateway_pillarstream_v6_1.auction_request_message = {}

-- Read runtime size of: Auction Request Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.auction_request_message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Seq Msg Length
  local seq_msg_length = buffer(offset - 2, 2):le_uint()

  return seq_msg_length - 4
end

-- Display: Auction Request Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.auction_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Auction Request Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.auction_request_message.fields = function(buffer, offset, packet, parent, size_of_auction_request_message)
  local index = offset

  -- Transact Time: Timestamp
  index, transact_time = nyse_nationalequities_binarygateway_pillarstream_v6_1.transact_time.dissect(buffer, index, packet, parent)

  -- Symbol Id: u32
  index, symbol_id = nyse_nationalequities_binarygateway_pillarstream_v6_1.symbol_id.dissect(buffer, index, packet, parent)

  -- Auction Type: u8
  index, auction_type = nyse_nationalequities_binarygateway_pillarstream_v6_1.auction_type.dissect(buffer, index, packet, parent)

  -- Ssr Filing Price: Price
  index, ssr_filing_price = nyse_nationalequities_binarygateway_pillarstream_v6_1.ssr_filing_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Auction Request Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.auction_request_message.dissect = function(buffer, offset, packet, parent, size_of_auction_request_message)
  local size_of_auction_request_message = nyse_nationalequities_binarygateway_pillarstream_v6_1.auction_request_message.size(buffer, offset)
  local index = offset + size_of_auction_request_message

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.auction_request_message, buffer(offset, 0))
    local current = nyse_nationalequities_binarygateway_pillarstream_v6_1.auction_request_message.fields(buffer, offset, packet, parent, size_of_auction_request_message)
    tree.set_len(parent, size_of_auction_request_message)
    local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.auction_request_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nyse_nationalequities_binarygateway_pillarstream_v6_1.auction_request_message.fields(buffer, offset, packet, parent, size_of_auction_request_message)

    return index
  end
end

-- ***********************************************************************
-- Auction Price Data Message: Provides opening, re-opening, and closing auction imbalance and DMM
-- interest information at each eligible auction price point. Sent as part of a multi-message
-- between GT Begin and GT End.

nyse_nationalequities_binarygateway_pillarstream_v6_1.auction_price_data_message = {}

-- Read runtime size of: Auction Price Data Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.auction_price_data_message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Seq Msg Length
  local seq_msg_length = buffer(offset - 2, 2):le_uint()

  return seq_msg_length - 4
end

-- Display: Auction Price Data Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.auction_price_data_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Auction Price Data Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.auction_price_data_message.fields = function(buffer, offset, packet, parent, size_of_auction_price_data_message)
  local index = offset

  -- Transact Time: Timestamp
  index, transact_time = nyse_nationalequities_binarygateway_pillarstream_v6_1.transact_time.dissect(buffer, index, packet, parent)

  -- Symbol Id: u32
  index, symbol_id = nyse_nationalequities_binarygateway_pillarstream_v6_1.symbol_id.dissect(buffer, index, packet, parent)

  -- Imbalance Side: u8
  index, imbalance_side = nyse_nationalequities_binarygateway_pillarstream_v6_1.imbalance_side.dissect(buffer, index, packet, parent)

  -- Side Of Unpaired Qty: u8
  index, side_of_unpaired_qty = nyse_nationalequities_binarygateway_pillarstream_v6_1.side_of_unpaired_qty.dissect(buffer, index, packet, parent)

  -- Imbalance Volume: u32
  index, imbalance_volume = nyse_nationalequities_binarygateway_pillarstream_v6_1.imbalance_volume.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = nyse_nationalequities_binarygateway_pillarstream_v6_1.price.dissect(buffer, index, packet, parent)

  -- Paired Qty: u32
  index, paired_qty = nyse_nationalequities_binarygateway_pillarstream_v6_1.paired_qty.dissect(buffer, index, packet, parent)

  -- Unpaired Qty: u32
  index, unpaired_qty = nyse_nationalequities_binarygateway_pillarstream_v6_1.unpaired_qty.dissect(buffer, index, packet, parent)

  -- Buy Dmm Available Qty: u32
  index, buy_dmm_available_qty = nyse_nationalequities_binarygateway_pillarstream_v6_1.buy_dmm_available_qty.dissect(buffer, index, packet, parent)

  -- Sell Dmm Available Qty: u32
  index, sell_dmm_available_qty = nyse_nationalequities_binarygateway_pillarstream_v6_1.sell_dmm_available_qty.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Auction Price Data Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.auction_price_data_message.dissect = function(buffer, offset, packet, parent, size_of_auction_price_data_message)
  local size_of_auction_price_data_message = nyse_nationalequities_binarygateway_pillarstream_v6_1.auction_price_data_message.size(buffer, offset)
  local index = offset + size_of_auction_price_data_message

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.auction_price_data_message, buffer(offset, 0))
    local current = nyse_nationalequities_binarygateway_pillarstream_v6_1.auction_price_data_message.fields(buffer, offset, packet, parent, size_of_auction_price_data_message)
    tree.set_len(parent, size_of_auction_price_data_message)
    local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.auction_price_data_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nyse_nationalequities_binarygateway_pillarstream_v6_1.auction_price_data_message.fields(buffer, offset, packet, parent, size_of_auction_price_data_message)

    return index
  end
end

-- ***********************************************************************
-- Gt End Message: Defines the ending boundary of a multi-message sequence originating from Pillar
-- that must be processed atomically by the firm.

nyse_nationalequities_binarygateway_pillarstream_v6_1.gt_end_message = {}

-- Read runtime size of: Gt End Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.gt_end_message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Seq Msg Length
  local seq_msg_length = buffer(offset - 2, 2):le_uint()

  return seq_msg_length - 4
end

-- Display: Gt End Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.gt_end_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Gt End Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.gt_end_message.fields = function(buffer, offset, packet, parent, size_of_gt_end_message)
  local index = offset

  -- Transact Time: Timestamp
  index, transact_time = nyse_nationalequities_binarygateway_pillarstream_v6_1.transact_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Gt End Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.gt_end_message.dissect = function(buffer, offset, packet, parent, size_of_gt_end_message)
  local size_of_gt_end_message = nyse_nationalequities_binarygateway_pillarstream_v6_1.gt_end_message.size(buffer, offset)
  local index = offset + size_of_gt_end_message

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.gt_end_message, buffer(offset, 0))
    local current = nyse_nationalequities_binarygateway_pillarstream_v6_1.gt_end_message.fields(buffer, offset, packet, parent, size_of_gt_end_message)
    tree.set_len(parent, size_of_gt_end_message)
    local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.gt_end_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nyse_nationalequities_binarygateway_pillarstream_v6_1.gt_end_message.fields(buffer, offset, packet, parent, size_of_gt_end_message)

    return index
  end
end

-- ***********************************************************************
-- Gt Begin Message: Defines the beginning boundary of a multi-message sequence originating from
-- Pillar that must be processed atomically by the firm.

nyse_nationalequities_binarygateway_pillarstream_v6_1.gt_begin_message = {}

-- Read runtime size of: Gt Begin Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.gt_begin_message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Seq Msg Length
  local seq_msg_length = buffer(offset - 2, 2):le_uint()

  return seq_msg_length - 4
end

-- Display: Gt Begin Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.gt_begin_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Gt Begin Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.gt_begin_message.fields = function(buffer, offset, packet, parent, size_of_gt_begin_message)
  local index = offset

  -- Transact Time: Timestamp
  index, transact_time = nyse_nationalequities_binarygateway_pillarstream_v6_1.transact_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Gt Begin Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.gt_begin_message.dissect = function(buffer, offset, packet, parent, size_of_gt_begin_message)
  local size_of_gt_begin_message = nyse_nationalequities_binarygateway_pillarstream_v6_1.gt_begin_message.size(buffer, offset)
  local index = offset + size_of_gt_begin_message

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.gt_begin_message, buffer(offset, 0))
    local current = nyse_nationalequities_binarygateway_pillarstream_v6_1.gt_begin_message.fields(buffer, offset, packet, parent, size_of_gt_begin_message)
    tree.set_len(parent, size_of_gt_begin_message)
    local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.gt_begin_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nyse_nationalequities_binarygateway_pillarstream_v6_1.gt_begin_message.fields(buffer, offset, packet, parent, size_of_gt_begin_message)

    return index
  end
end

-- ***********************************************************************
-- Symbol Subscription Acknowledgement Message: Response to a Symbol Subscription Request indicating
-- whether the DMM session is subscribed to the symbol.

nyse_nationalequities_binarygateway_pillarstream_v6_1.symbol_subscription_acknowledgement_message = {}

-- Read runtime size of: Symbol Subscription Acknowledgement Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.symbol_subscription_acknowledgement_message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Seq Msg Length
  local seq_msg_length = buffer(offset - 2, 2):le_uint()

  return seq_msg_length - 4
end

-- Display: Symbol Subscription Acknowledgement Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.symbol_subscription_acknowledgement_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Symbol Subscription Acknowledgement Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.symbol_subscription_acknowledgement_message.fields = function(buffer, offset, packet, parent, size_of_symbol_subscription_acknowledgement_message)
  local index = offset

  -- Transact Time: Timestamp
  index, transact_time = nyse_nationalequities_binarygateway_pillarstream_v6_1.transact_time.dissect(buffer, index, packet, parent)

  -- Symbol Id: u32
  index, symbol_id = nyse_nationalequities_binarygateway_pillarstream_v6_1.symbol_id.dissect(buffer, index, packet, parent)

  -- Username: char(16)
  index, username = nyse_nationalequities_binarygateway_pillarstream_v6_1.username.dissect(buffer, index, packet, parent)

  -- Subscription Status: u8
  index, subscription_status = nyse_nationalequities_binarygateway_pillarstream_v6_1.subscription_status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Symbol Subscription Acknowledgement Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.symbol_subscription_acknowledgement_message.dissect = function(buffer, offset, packet, parent, size_of_symbol_subscription_acknowledgement_message)
  local size_of_symbol_subscription_acknowledgement_message = nyse_nationalequities_binarygateway_pillarstream_v6_1.symbol_subscription_acknowledgement_message.size(buffer, offset)
  local index = offset + size_of_symbol_subscription_acknowledgement_message

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.symbol_subscription_acknowledgement_message, buffer(offset, 0))
    local current = nyse_nationalequities_binarygateway_pillarstream_v6_1.symbol_subscription_acknowledgement_message.fields(buffer, offset, packet, parent, size_of_symbol_subscription_acknowledgement_message)
    tree.set_len(parent, size_of_symbol_subscription_acknowledgement_message)
    local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.symbol_subscription_acknowledgement_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nyse_nationalequities_binarygateway_pillarstream_v6_1.symbol_subscription_acknowledgement_message.fields(buffer, offset, packet, parent, size_of_symbol_subscription_acknowledgement_message)

    return index
  end
end

-- ***********************************************************************
-- Application Layer Reject Message: This message informs the firm that a New Order, Cancel,
-- Cancel/Replace, or Modify request has been rejected. For NYSE DMM sessions it is also used to
-- reject TG Action and Manual Action Response.

nyse_nationalequities_binarygateway_pillarstream_v6_1.application_layer_reject_message = {}

-- Read runtime size of: Application Layer Reject Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.application_layer_reject_message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Seq Msg Length
  local seq_msg_length = buffer(offset - 2, 2):le_uint()

  return seq_msg_length - 4
end

-- Display: Application Layer Reject Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.application_layer_reject_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Application Layer Reject Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.application_layer_reject_message.fields = function(buffer, offset, packet, parent, size_of_application_layer_reject_message)
  local index = offset

  -- Transact Time: Timestamp
  index, transact_time = nyse_nationalequities_binarygateway_pillarstream_v6_1.transact_time.dissect(buffer, index, packet, parent)

  -- Symbol Id: u32
  index, symbol_id = nyse_nationalequities_binarygateway_pillarstream_v6_1.symbol_id.dissect(buffer, index, packet, parent)

  -- Mpid: zchar(4)
  index, mpid = nyse_nationalequities_binarygateway_pillarstream_v6_1.mpid.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: u64
  index, cl_ord_id = nyse_nationalequities_binarygateway_pillarstream_v6_1.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Reason Code: u16
  index, reason_code = nyse_nationalequities_binarygateway_pillarstream_v6_1.reason_code.dissect(buffer, index, packet, parent)

  -- Reject Type: u8
  index, reject_type = nyse_nationalequities_binarygateway_pillarstream_v6_1.reject_type.dissect(buffer, index, packet, parent)

  -- User Data: zchar(8)
  index, user_data = nyse_nationalequities_binarygateway_pillarstream_v6_1.user_data.dissect(buffer, index, packet, parent)

  -- Reserved 4: u32
  if show.padding then
    index, reserved_4 = nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_4.size
  end

  return index
end

-- Dissect: Application Layer Reject Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.application_layer_reject_message.dissect = function(buffer, offset, packet, parent, size_of_application_layer_reject_message)
  local size_of_application_layer_reject_message = nyse_nationalequities_binarygateway_pillarstream_v6_1.application_layer_reject_message.size(buffer, offset)
  local index = offset + size_of_application_layer_reject_message

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.application_layer_reject_message, buffer(offset, 0))
    local current = nyse_nationalequities_binarygateway_pillarstream_v6_1.application_layer_reject_message.fields(buffer, offset, packet, parent, size_of_application_layer_reject_message)
    tree.set_len(parent, size_of_application_layer_reject_message)
    local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.application_layer_reject_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nyse_nationalequities_binarygateway_pillarstream_v6_1.application_layer_reject_message.fields(buffer, offset, packet, parent, size_of_application_layer_reject_message)

    return index
  end
end

-- ***********************************************************************
-- Ref Seq Msg Id: Pillar reference sequenced message identifier

nyse_nationalequities_binarygateway_pillarstream_v6_1.ref_seq_msg_id = {}

-- Size: Ref Seq Msg Id
nyse_nationalequities_binarygateway_pillarstream_v6_1.ref_seq_msg_id.size =
  nyse_nationalequities_binarygateway_pillarstream_v6_1.stream_id.size + 
  nyse_nationalequities_binarygateway_pillarstream_v6_1.seq.size

-- Display: Ref Seq Msg Id
nyse_nationalequities_binarygateway_pillarstream_v6_1.ref_seq_msg_id.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Ref Seq Msg Id
nyse_nationalequities_binarygateway_pillarstream_v6_1.ref_seq_msg_id.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Stream Id: Struct of 2 fields
  index, stream_id = nyse_nationalequities_binarygateway_pillarstream_v6_1.stream_id.dissect(buffer, index, packet, parent)

  -- Seq: u64
  index, seq = nyse_nationalequities_binarygateway_pillarstream_v6_1.seq.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Ref Seq Msg Id
nyse_nationalequities_binarygateway_pillarstream_v6_1.ref_seq_msg_id.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.ref_seq_msg_id, buffer(offset, 0))
    local index = nyse_nationalequities_binarygateway_pillarstream_v6_1.ref_seq_msg_id.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.ref_seq_msg_id.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nationalequities_binarygateway_pillarstream_v6_1.ref_seq_msg_id.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Bust Correct Message: This message is sent as a result of a report bust or correction (NYSE
-- Texas only).

nyse_nationalequities_binarygateway_pillarstream_v6_1.trade_bust_correct_message = {}

-- Read runtime size of: Trade Bust Correct Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.trade_bust_correct_message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Seq Msg Length
  local seq_msg_length = buffer(offset - 2, 2):le_uint()

  return seq_msg_length - 4
end

-- Display: Trade Bust Correct Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.trade_bust_correct_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Bust Correct Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.trade_bust_correct_message.fields = function(buffer, offset, packet, parent, size_of_trade_bust_correct_message)
  local index = offset

  -- Transact Time: Timestamp
  index, transact_time = nyse_nationalequities_binarygateway_pillarstream_v6_1.transact_time.dissect(buffer, index, packet, parent)

  -- Symbol Id: u32
  index, symbol_id = nyse_nationalequities_binarygateway_pillarstream_v6_1.symbol_id.dissect(buffer, index, packet, parent)

  -- Mpid: zchar(4)
  index, mpid = nyse_nationalequities_binarygateway_pillarstream_v6_1.mpid.dissect(buffer, index, packet, parent)

  -- Order Id: u64
  index, order_id = nyse_nationalequities_binarygateway_pillarstream_v6_1.order_id.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: u64
  index, cl_ord_id = nyse_nationalequities_binarygateway_pillarstream_v6_1.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Ref Seq Msg Id: Struct of 2 fields
  index, ref_seq_msg_id = nyse_nationalequities_binarygateway_pillarstream_v6_1.ref_seq_msg_id.dissect(buffer, index, packet, parent)

  -- Deal Id: u64
  index, deal_id = nyse_nationalequities_binarygateway_pillarstream_v6_1.deal_id.dissect(buffer, index, packet, parent)

  -- Last Px: Price
  index, last_px = nyse_nationalequities_binarygateway_pillarstream_v6_1.last_px.dissect(buffer, index, packet, parent)

  -- Last Qty: u32
  index, last_qty = nyse_nationalequities_binarygateway_pillarstream_v6_1.last_qty.dissect(buffer, index, packet, parent)

  -- Reason Code: u16
  index, reason_code = nyse_nationalequities_binarygateway_pillarstream_v6_1.reason_code.dissect(buffer, index, packet, parent)

  -- User Data: zchar(8)
  index, user_data = nyse_nationalequities_binarygateway_pillarstream_v6_1.user_data.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Bust Correct Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.trade_bust_correct_message.dissect = function(buffer, offset, packet, parent, size_of_trade_bust_correct_message)
  local size_of_trade_bust_correct_message = nyse_nationalequities_binarygateway_pillarstream_v6_1.trade_bust_correct_message.size(buffer, offset)
  local index = offset + size_of_trade_bust_correct_message

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.trade_bust_correct_message, buffer(offset, 0))
    local current = nyse_nationalequities_binarygateway_pillarstream_v6_1.trade_bust_correct_message.fields(buffer, offset, packet, parent, size_of_trade_bust_correct_message)
    tree.set_len(parent, size_of_trade_bust_correct_message)
    local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.trade_bust_correct_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nyse_nationalequities_binarygateway_pillarstream_v6_1.trade_bust_correct_message.fields(buffer, offset, packet, parent, size_of_trade_bust_correct_message)

    return index
  end
end

-- ***********************************************************************
-- Sub Msg Header: Pillar Stream Sub Message Item Header

nyse_nationalequities_binarygateway_pillarstream_v6_1.sub_msg_header = {}

-- Size: Sub Msg Header
nyse_nationalequities_binarygateway_pillarstream_v6_1.sub_msg_header.size =
  nyse_nationalequities_binarygateway_pillarstream_v6_1.sub_msg_type.size + 
  nyse_nationalequities_binarygateway_pillarstream_v6_1.sub_msg_length.size

-- Display: Sub Msg Header
nyse_nationalequities_binarygateway_pillarstream_v6_1.sub_msg_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sub Msg Header
nyse_nationalequities_binarygateway_pillarstream_v6_1.sub_msg_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sub Msg Type: 2 Byte Unsigned Fixed Width Integer
  index, sub_msg_type = nyse_nationalequities_binarygateway_pillarstream_v6_1.sub_msg_type.dissect(buffer, index, packet, parent)

  -- Sub Msg Length: 2 Byte Unsigned Fixed Width Integer
  index, sub_msg_length = nyse_nationalequities_binarygateway_pillarstream_v6_1.sub_msg_length.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Sub Msg Header
nyse_nationalequities_binarygateway_pillarstream_v6_1.sub_msg_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.sub_msg_header, buffer(offset, 0))
    local index = nyse_nationalequities_binarygateway_pillarstream_v6_1.sub_msg_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.sub_msg_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nationalequities_binarygateway_pillarstream_v6_1.sub_msg_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Optional Settlement Type Add On

nyse_nationalequities_binarygateway_pillarstream_v6_1.optional_settlement_type_add_on = {}

-- Size: Optional Settlement Type Add On
nyse_nationalequities_binarygateway_pillarstream_v6_1.optional_settlement_type_add_on.size =
  nyse_nationalequities_binarygateway_pillarstream_v6_1.sub_msg_header.size + 
  nyse_nationalequities_binarygateway_pillarstream_v6_1.settlement_type.size

-- Display: Optional Settlement Type Add On
nyse_nationalequities_binarygateway_pillarstream_v6_1.optional_settlement_type_add_on.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Optional Settlement Type Add On
nyse_nationalequities_binarygateway_pillarstream_v6_1.optional_settlement_type_add_on.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sub Msg Header: Struct of 2 fields
  index, sub_msg_header = nyse_nationalequities_binarygateway_pillarstream_v6_1.sub_msg_header.dissect(buffer, index, packet, parent)

  -- Settlement Type: zchar(1)
  index, settlement_type = nyse_nationalequities_binarygateway_pillarstream_v6_1.settlement_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Optional Settlement Type Add On
nyse_nationalequities_binarygateway_pillarstream_v6_1.optional_settlement_type_add_on.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.optional_settlement_type_add_on, buffer(offset, 0))
    local index = nyse_nationalequities_binarygateway_pillarstream_v6_1.optional_settlement_type_add_on.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.optional_settlement_type_add_on.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nationalequities_binarygateway_pillarstream_v6_1.optional_settlement_type_add_on.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Bitfield Execution Details: BitfieldExecutionDetails is a data structure defining the trading
-- session in which the execution occurred.

nyse_nationalequities_binarygateway_pillarstream_v6_1.bitfield_execution_details = {}

-- Size: Bitfield Execution Details
nyse_nationalequities_binarygateway_pillarstream_v6_1.bitfield_execution_details.size = 1

-- Parse: Bitfield Execution Details
nyse_nationalequities_binarygateway_pillarstream_v6_1.bitfield_execution_details.parse = TvbRange.le_uint

-- Display: Bitfield Execution Details
nyse_nationalequities_binarygateway_pillarstream_v6_1.bitfield_execution_details.display = function(range, value, packet, parent)
  local flags = {}

  -- Executed Trading Session: 3 Bits
  flags[#flags + 1] = "Executed Trading Session: "..bit.rshift(bit.band(value, 0x07), 0)

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Bitfield Execution Details
nyse_nationalequities_binarygateway_pillarstream_v6_1.bitfield_execution_details.bits = function(range, value, packet, parent)

  -- Executed Trading Session: 3 Bit Unsigned Fixed Width Integer Enum with 5 values
  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.executed_trading_session, range, value)

  -- Unused 5: 5 Bit
  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.unused_5, range, value)
end

-- Dissect: Bitfield Execution Details
nyse_nationalequities_binarygateway_pillarstream_v6_1.bitfield_execution_details.dissect = function(buffer, offset, packet, parent)
  local size = nyse_nationalequities_binarygateway_pillarstream_v6_1.bitfield_execution_details.size
  local range = buffer(offset, size)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.bitfield_execution_details.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.bitfield_execution_details.display(range, value, packet, parent)
  local element = tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.bitfield_execution_details, range, display)

  if show.structs then
    nyse_nationalequities_binarygateway_pillarstream_v6_1.bitfield_execution_details.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Execution Report Message: Returned on executions for Orders and indicates whether an order has
-- been partially or entirely filled.

nyse_nationalequities_binarygateway_pillarstream_v6_1.execution_report_message = {}

-- Read runtime size of: Execution Report Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.execution_report_message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Seq Msg Length
  local seq_msg_length = buffer(offset - 2, 2):le_uint()

  return seq_msg_length - 4
end

-- Display: Execution Report Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.execution_report_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Execution Report Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.execution_report_message.fields = function(buffer, offset, packet, parent, size_of_execution_report_message)
  local index = offset

  -- Transact Time: Timestamp
  index, transact_time = nyse_nationalequities_binarygateway_pillarstream_v6_1.transact_time.dissect(buffer, index, packet, parent)

  -- Symbol Id: u32
  index, symbol_id = nyse_nationalequities_binarygateway_pillarstream_v6_1.symbol_id.dissect(buffer, index, packet, parent)

  -- Mpid: zchar(4)
  index, mpid = nyse_nationalequities_binarygateway_pillarstream_v6_1.mpid.dissect(buffer, index, packet, parent)

  -- Order Id: u64
  index, order_id = nyse_nationalequities_binarygateway_pillarstream_v6_1.order_id.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: u64
  index, cl_ord_id = nyse_nationalequities_binarygateway_pillarstream_v6_1.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Deal Id: u64
  index, deal_id = nyse_nationalequities_binarygateway_pillarstream_v6_1.deal_id.dissect(buffer, index, packet, parent)

  -- Last Px: Price
  index, last_px = nyse_nationalequities_binarygateway_pillarstream_v6_1.last_px.dissect(buffer, index, packet, parent)

  -- Leaves Qty: u32
  index, leaves_qty = nyse_nationalequities_binarygateway_pillarstream_v6_1.leaves_qty.dissect(buffer, index, packet, parent)

  -- Cum Qty: u32
  index, cum_qty = nyse_nationalequities_binarygateway_pillarstream_v6_1.cum_qty.dissect(buffer, index, packet, parent)

  -- Last Qty: u32
  index, last_qty = nyse_nationalequities_binarygateway_pillarstream_v6_1.last_qty.dissect(buffer, index, packet, parent)

  -- Liquidity Indicator: zchar(4)
  index, liquidity_indicator = nyse_nationalequities_binarygateway_pillarstream_v6_1.liquidity_indicator.dissect(buffer, index, packet, parent)

  -- Bitfield Execution Details: Struct of 2 fields
  index, bitfield_execution_details = nyse_nationalequities_binarygateway_pillarstream_v6_1.bitfield_execution_details.dissect(buffer, index, packet, parent)

  -- Reserved 3: zchar(3)
  if show.padding then
    index, reserved_3 = nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_3.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_3.size
  end

  -- Locate Reqd U 81: u8
  index, locate_reqd_u_81 = nyse_nationalequities_binarygateway_pillarstream_v6_1.locate_reqd_u_81.dissect(buffer, index, packet, parent)

  -- Participant Type: u8
  index, participant_type = nyse_nationalequities_binarygateway_pillarstream_v6_1.participant_type.dissect(buffer, index, packet, parent)

  -- Reason Code: u16
  index, reason_code = nyse_nationalequities_binarygateway_pillarstream_v6_1.reason_code.dissect(buffer, index, packet, parent)

  -- User Data: zchar(8)
  index, user_data = nyse_nationalequities_binarygateway_pillarstream_v6_1.user_data.dissect(buffer, index, packet, parent)

  -- Dependency element: Seq Msg Length
  local seq_msg_length = buffer(offset - 2, 2):le_uint()

  -- Runtime optional field: Optional Settlement Type Add On
  local optional_settlement_type_add_on = nil

  local optional_settlement_type_add_on_exists = seq_msg_length == 89

  if optional_settlement_type_add_on_exists then
    index, optional_settlement_type_add_on = nyse_nationalequities_binarygateway_pillarstream_v6_1.optional_settlement_type_add_on.dissect(buffer, index, packet, parent)
  end

  return index
end

-- Dissect: Execution Report Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.execution_report_message.dissect = function(buffer, offset, packet, parent, size_of_execution_report_message)
  local size_of_execution_report_message = nyse_nationalequities_binarygateway_pillarstream_v6_1.execution_report_message.size(buffer, offset)
  local index = offset + size_of_execution_report_message

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.execution_report_message, buffer(offset, 0))
    local current = nyse_nationalequities_binarygateway_pillarstream_v6_1.execution_report_message.fields(buffer, offset, packet, parent, size_of_execution_report_message)
    tree.set_len(parent, size_of_execution_report_message)
    local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.execution_report_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nyse_nationalequities_binarygateway_pillarstream_v6_1.execution_report_message.fields(buffer, offset, packet, parent, size_of_execution_report_message)

    return index
  end
end

-- ***********************************************************************
-- Order Priority Update Acknowledgment Message: Unsolicited message sent by the Exchange to notify
-- the firm of a Reserve Order replenishment event. The displayed portion of a Reserve Order has
-- been replenished according to MaxFloor and assigned a new OrderID.

nyse_nationalequities_binarygateway_pillarstream_v6_1.order_priority_update_acknowledgment_message = {}

-- Read runtime size of: Order Priority Update Acknowledgment Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.order_priority_update_acknowledgment_message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Seq Msg Length
  local seq_msg_length = buffer(offset - 2, 2):le_uint()

  return seq_msg_length - 4
end

-- Display: Order Priority Update Acknowledgment Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.order_priority_update_acknowledgment_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Priority Update Acknowledgment Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.order_priority_update_acknowledgment_message.fields = function(buffer, offset, packet, parent, size_of_order_priority_update_acknowledgment_message)
  local index = offset

  -- Transact Time: Timestamp
  index, transact_time = nyse_nationalequities_binarygateway_pillarstream_v6_1.transact_time.dissect(buffer, index, packet, parent)

  -- Symbol Id: u32
  index, symbol_id = nyse_nationalequities_binarygateway_pillarstream_v6_1.symbol_id.dissect(buffer, index, packet, parent)

  -- Mpid: zchar(4)
  index, mpid = nyse_nationalequities_binarygateway_pillarstream_v6_1.mpid.dissect(buffer, index, packet, parent)

  -- Order Id: u64
  index, order_id = nyse_nationalequities_binarygateway_pillarstream_v6_1.order_id.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: u64
  index, cl_ord_id = nyse_nationalequities_binarygateway_pillarstream_v6_1.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Working Price: Price
  index, working_price = nyse_nationalequities_binarygateway_pillarstream_v6_1.working_price.dissect(buffer, index, packet, parent)

  -- Order Qty: u32
  index, order_qty = nyse_nationalequities_binarygateway_pillarstream_v6_1.order_qty.dissect(buffer, index, packet, parent)

  -- Working Away From Display: u8
  index, working_away_from_display = nyse_nationalequities_binarygateway_pillarstream_v6_1.working_away_from_display.dissect(buffer, index, packet, parent)

  -- Pre Liquidity Indicator: zchar(4)
  index, pre_liquidity_indicator = nyse_nationalequities_binarygateway_pillarstream_v6_1.pre_liquidity_indicator.dissect(buffer, index, packet, parent)

  -- Ack Type: u8
  index, ack_type = nyse_nationalequities_binarygateway_pillarstream_v6_1.ack_type.dissect(buffer, index, packet, parent)

  -- User Data: zchar(8)
  index, user_data = nyse_nationalequities_binarygateway_pillarstream_v6_1.user_data.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Priority Update Acknowledgment Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.order_priority_update_acknowledgment_message.dissect = function(buffer, offset, packet, parent, size_of_order_priority_update_acknowledgment_message)
  local size_of_order_priority_update_acknowledgment_message = nyse_nationalequities_binarygateway_pillarstream_v6_1.order_priority_update_acknowledgment_message.size(buffer, offset)
  local index = offset + size_of_order_priority_update_acknowledgment_message

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.order_priority_update_acknowledgment_message, buffer(offset, 0))
    local current = nyse_nationalequities_binarygateway_pillarstream_v6_1.order_priority_update_acknowledgment_message.fields(buffer, offset, packet, parent, size_of_order_priority_update_acknowledgment_message)
    tree.set_len(parent, size_of_order_priority_update_acknowledgment_message)
    local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.order_priority_update_acknowledgment_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nyse_nationalequities_binarygateway_pillarstream_v6_1.order_priority_update_acknowledgment_message.fields(buffer, offset, packet, parent, size_of_order_priority_update_acknowledgment_message)

    return index
  end
end

-- ***********************************************************************
-- Bitfield Flow Indicator: BitfieldFlowIndicator is a data structure defining whether the inbound
-- message was throttled.

nyse_nationalequities_binarygateway_pillarstream_v6_1.bitfield_flow_indicator = {}

-- Size: Bitfield Flow Indicator
nyse_nationalequities_binarygateway_pillarstream_v6_1.bitfield_flow_indicator.size = 1

-- Parse: Bitfield Flow Indicator
nyse_nationalequities_binarygateway_pillarstream_v6_1.bitfield_flow_indicator.parse = TvbRange.le_uint

-- Display: Bitfield Flow Indicator
nyse_nationalequities_binarygateway_pillarstream_v6_1.bitfield_flow_indicator.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Throttled flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Throttled"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Bitfield Flow Indicator
nyse_nationalequities_binarygateway_pillarstream_v6_1.bitfield_flow_indicator.bits = function(range, value, packet, parent)

  -- Throttled: 1 Bit Enum with 2 values
  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.throttled, range, value)

  -- Unused 7: 7 Bit
  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.unused_7, range, value)
end

-- Dissect: Bitfield Flow Indicator
nyse_nationalequities_binarygateway_pillarstream_v6_1.bitfield_flow_indicator.dissect = function(buffer, offset, packet, parent)
  local size = nyse_nationalequities_binarygateway_pillarstream_v6_1.bitfield_flow_indicator.size
  local range = buffer(offset, size)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.bitfield_flow_indicator.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.bitfield_flow_indicator.display(range, value, packet, parent)
  local element = tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.bitfield_flow_indicator, range, display)

  if show.structs then
    nyse_nationalequities_binarygateway_pillarstream_v6_1.bitfield_flow_indicator.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Order Modify Cancel Request Acknowledgment And Urout Message: Used as a Modify Request
-- Acknowledgement, Cancel Request Acknowledgement, UROUT, and Billable Cancel, distinguished by
-- AckType.

nyse_nationalequities_binarygateway_pillarstream_v6_1.order_modify_cancel_request_acknowledgment_and_urout_message = {}

-- Read runtime size of: Order Modify Cancel Request Acknowledgment And Urout Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.order_modify_cancel_request_acknowledgment_and_urout_message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Seq Msg Length
  local seq_msg_length = buffer(offset - 2, 2):le_uint()

  return seq_msg_length - 4
end

-- Display: Order Modify Cancel Request Acknowledgment And Urout Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.order_modify_cancel_request_acknowledgment_and_urout_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Modify Cancel Request Acknowledgment And Urout Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.order_modify_cancel_request_acknowledgment_and_urout_message.fields = function(buffer, offset, packet, parent, size_of_order_modify_cancel_request_acknowledgment_and_urout_message)
  local index = offset

  -- Transact Time: Timestamp
  index, transact_time = nyse_nationalequities_binarygateway_pillarstream_v6_1.transact_time.dissect(buffer, index, packet, parent)

  -- Symbol Id: u32
  index, symbol_id = nyse_nationalequities_binarygateway_pillarstream_v6_1.symbol_id.dissect(buffer, index, packet, parent)

  -- Mpid: zchar(4)
  index, mpid = nyse_nationalequities_binarygateway_pillarstream_v6_1.mpid.dissect(buffer, index, packet, parent)

  -- Order Id: u64
  index, order_id = nyse_nationalequities_binarygateway_pillarstream_v6_1.order_id.dissect(buffer, index, packet, parent)

  -- Ref Cl Ord Id: u64
  index, ref_cl_ord_id = nyse_nationalequities_binarygateway_pillarstream_v6_1.ref_cl_ord_id.dissect(buffer, index, packet, parent)

  -- Orig Cl Ord Id: u64
  index, orig_cl_ord_id = nyse_nationalequities_binarygateway_pillarstream_v6_1.orig_cl_ord_id.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = nyse_nationalequities_binarygateway_pillarstream_v6_1.price.dissect(buffer, index, packet, parent)

  -- Order Qty: u32
  index, order_qty = nyse_nationalequities_binarygateway_pillarstream_v6_1.order_qty.dissect(buffer, index, packet, parent)

  -- Leaves Qty: u32
  index, leaves_qty = nyse_nationalequities_binarygateway_pillarstream_v6_1.leaves_qty.dissect(buffer, index, packet, parent)

  -- Side: u8
  index, side = nyse_nationalequities_binarygateway_pillarstream_v6_1.side.dissect(buffer, index, packet, parent)

  -- Locate Reqd U 81: u8
  index, locate_reqd_u_81 = nyse_nationalequities_binarygateway_pillarstream_v6_1.locate_reqd_u_81.dissect(buffer, index, packet, parent)

  -- Reason Code: u16
  index, reason_code = nyse_nationalequities_binarygateway_pillarstream_v6_1.reason_code.dissect(buffer, index, packet, parent)

  -- Ack Type: u8
  index, ack_type = nyse_nationalequities_binarygateway_pillarstream_v6_1.ack_type.dissect(buffer, index, packet, parent)

  -- Bitfield Flow Indicator: Struct of 2 fields
  index, bitfield_flow_indicator = nyse_nationalequities_binarygateway_pillarstream_v6_1.bitfield_flow_indicator.dissect(buffer, index, packet, parent)

  -- User Data: zchar(8)
  index, user_data = nyse_nationalequities_binarygateway_pillarstream_v6_1.user_data.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Modify Cancel Request Acknowledgment And Urout Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.order_modify_cancel_request_acknowledgment_and_urout_message.dissect = function(buffer, offset, packet, parent, size_of_order_modify_cancel_request_acknowledgment_and_urout_message)
  local size_of_order_modify_cancel_request_acknowledgment_and_urout_message = nyse_nationalequities_binarygateway_pillarstream_v6_1.order_modify_cancel_request_acknowledgment_and_urout_message.size(buffer, offset)
  local index = offset + size_of_order_modify_cancel_request_acknowledgment_and_urout_message

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.order_modify_cancel_request_acknowledgment_and_urout_message, buffer(offset, 0))
    local current = nyse_nationalequities_binarygateway_pillarstream_v6_1.order_modify_cancel_request_acknowledgment_and_urout_message.fields(buffer, offset, packet, parent, size_of_order_modify_cancel_request_acknowledgment_and_urout_message)
    tree.set_len(parent, size_of_order_modify_cancel_request_acknowledgment_and_urout_message)
    local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.order_modify_cancel_request_acknowledgment_and_urout_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nyse_nationalequities_binarygateway_pillarstream_v6_1.order_modify_cancel_request_acknowledgment_and_urout_message.fields(buffer, offset, packet, parent, size_of_order_modify_cancel_request_acknowledgment_and_urout_message)

    return index
  end
end

-- ***********************************************************************
-- Optional Routing Strategy Add On

nyse_nationalequities_binarygateway_pillarstream_v6_1.optional_routing_strategy_add_on = {}

-- Size: Optional Routing Strategy Add On
nyse_nationalequities_binarygateway_pillarstream_v6_1.optional_routing_strategy_add_on.size =
  nyse_nationalequities_binarygateway_pillarstream_v6_1.sub_msg_header.size + 
  nyse_nationalequities_binarygateway_pillarstream_v6_1.routing_strategy.size + 
  nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_27.size

-- Display: Optional Routing Strategy Add On
nyse_nationalequities_binarygateway_pillarstream_v6_1.optional_routing_strategy_add_on.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Optional Routing Strategy Add On
nyse_nationalequities_binarygateway_pillarstream_v6_1.optional_routing_strategy_add_on.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sub Msg Header: Struct of 2 fields
  index, sub_msg_header = nyse_nationalequities_binarygateway_pillarstream_v6_1.sub_msg_header.dissect(buffer, index, packet, parent)

  -- Routing Strategy: u8
  index, routing_strategy = nyse_nationalequities_binarygateway_pillarstream_v6_1.routing_strategy.dissect(buffer, index, packet, parent)

  -- Reserved 27: char(27)
  if show.padding then
    index, reserved_27 = nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_27.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_27.size
  end

  return index
end

-- Dissect: Optional Routing Strategy Add On
nyse_nationalequities_binarygateway_pillarstream_v6_1.optional_routing_strategy_add_on.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.optional_routing_strategy_add_on, buffer(offset, 0))
    local index = nyse_nationalequities_binarygateway_pillarstream_v6_1.optional_routing_strategy_add_on.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.optional_routing_strategy_add_on.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nationalequities_binarygateway_pillarstream_v6_1.optional_routing_strategy_add_on.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Optional Order Add On

nyse_nationalequities_binarygateway_pillarstream_v6_1.optional_order_add_on = {}

-- Size: Optional Order Add On
nyse_nationalequities_binarygateway_pillarstream_v6_1.optional_order_add_on.size =
  nyse_nationalequities_binarygateway_pillarstream_v6_1.sub_msg_header.size + 
  nyse_nationalequities_binarygateway_pillarstream_v6_1.deliver_to_comp_id.size + 
  nyse_nationalequities_binarygateway_pillarstream_v6_1.max_floor.size + 
  nyse_nationalequities_binarygateway_pillarstream_v6_1.locate_broker.size + 
  nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_8.size + 
  nyse_nationalequities_binarygateway_pillarstream_v6_1.offset_price.size + 
  nyse_nationalequities_binarygateway_pillarstream_v6_1.effective_time.size

-- Display: Optional Order Add On
nyse_nationalequities_binarygateway_pillarstream_v6_1.optional_order_add_on.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Optional Order Add On
nyse_nationalequities_binarygateway_pillarstream_v6_1.optional_order_add_on.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sub Msg Header: Struct of 2 fields
  index, sub_msg_header = nyse_nationalequities_binarygateway_pillarstream_v6_1.sub_msg_header.dissect(buffer, index, packet, parent)

  -- Deliver To Comp Id: zchar(5)
  index, deliver_to_comp_id = nyse_nationalequities_binarygateway_pillarstream_v6_1.deliver_to_comp_id.dissect(buffer, index, packet, parent)

  -- Max Floor: u32
  index, max_floor = nyse_nationalequities_binarygateway_pillarstream_v6_1.max_floor.dissect(buffer, index, packet, parent)

  -- Locate Broker: zchar(4)
  index, locate_broker = nyse_nationalequities_binarygateway_pillarstream_v6_1.locate_broker.dissect(buffer, index, packet, parent)

  -- Reserved 8: char(8)
  if show.padding then
    index, reserved_8 = nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_8.size
  end

  -- Offset Price: Price
  index, offset_price = nyse_nationalequities_binarygateway_pillarstream_v6_1.offset_price.dissect(buffer, index, packet, parent)

  -- Effective Time: Timestamp
  index, effective_time = nyse_nationalequities_binarygateway_pillarstream_v6_1.effective_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Optional Order Add On
nyse_nationalequities_binarygateway_pillarstream_v6_1.optional_order_add_on.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.optional_order_add_on, buffer(offset, 0))
    local index = nyse_nationalequities_binarygateway_pillarstream_v6_1.optional_order_add_on.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.optional_order_add_on.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nationalequities_binarygateway_pillarstream_v6_1.optional_order_add_on.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Bitfield Order Instructions: BitfieldOrderInstructions is a data structure defining a number of
-- order instructions, attributes, and modifiers.

nyse_nationalequities_binarygateway_pillarstream_v6_1.bitfield_order_instructions = {}

-- Size: Bitfield Order Instructions
nyse_nationalequities_binarygateway_pillarstream_v6_1.bitfield_order_instructions.size = 8

-- Parse: Bitfield Order Instructions
nyse_nationalequities_binarygateway_pillarstream_v6_1.bitfield_order_instructions.parse = TvbRange.le_uint64

-- Display: Bitfield Order Instructions
nyse_nationalequities_binarygateway_pillarstream_v6_1.bitfield_order_instructions.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Sub Id Indicator flag set?
  if value:band(0x0000000000001000) ~= UInt64(0) then
    flags[#flags + 1] = "Sub Id Indicator"
  end
  -- Is Locate Reqd 1 flag set?
  if value:band(0x0000000000020000) ~= UInt64(0) then
    flags[#flags + 1] = "Locate Reqd 1"
  end
  -- Is Retail Indicator flag set?
  if value:band(0x0000000000040000) ~= UInt64(0) then
    flags[#flags + 1] = "Retail Indicator"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Bitfield Order Instructions
nyse_nationalequities_binarygateway_pillarstream_v6_1.bitfield_order_instructions.bits = function(range, value, packet, parent)

  -- Unused 12: 12 Bit
  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.unused_12, range, value)

  -- Sub Id Indicator: 1 Bit Enum with 2 values
  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.sub_id_indicator, range, value)

  -- Special Ord Type: 4 Bit Unsigned Fixed Width Integer Enum with 6 values
  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.special_ord_type, range, value)

  -- Locate Reqd 1: 1 Bit
  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.locate_reqd_1, range, value)

  -- Retail Indicator: 1 Bit Enum with 2 values
  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.retail_indicator, range, value)

  -- Attributed Quote: 3 Bit Unsigned Fixed Width Integer Enum with 4 values
  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.attributed_quote, range, value)

  -- Order Capacity: 3 Bit Unsigned Fixed Width Integer Enum with 4 values
  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.order_capacity, range, value)

  -- Interest Type: 3 Bit Unsigned Fixed Width Integer Enum with 7 values
  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.interest_type, range, value)

  -- Trading Session Id: 3 Bit Unsigned Fixed Width Integer Enum with 8 values
  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.trading_session_id, range, value)

  -- Time In Force: 3 Bit Unsigned Fixed Width Integer Enum with 4 values
  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.time_in_force, range, value)

  -- Proactive If Locked: 3 Bit Unsigned Fixed Width Integer Enum with 3 values
  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.proactive_if_locked, range, value)

  -- Self Trade Type 3: 3 Bit Unsigned Fixed Width Integer
  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.self_trade_type_3, range, value)

  -- Cancel Instead Of Reprice: 4 Bit Unsigned Fixed Width Integer Enum with 3 values
  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.cancel_instead_of_reprice, range, value)

  -- Routing Inst: 4 Bit Unsigned Fixed Width Integer Enum with 10 values
  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.routing_inst, range, value)

  -- Extended Exec Inst: 4 Bit Unsigned Fixed Width Integer Enum with 10 values
  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.extended_exec_inst, range, value)

  -- Exec Inst: 4 Bit Unsigned Fixed Width Integer Enum with 11 values
  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.exec_inst, range, value)

  -- Ord Type: 4 Bit Unsigned Fixed Width Integer Enum with 4 values
  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.ord_type, range, value)

  -- Side Bits: 4 Bit Unsigned Fixed Width Integer Enum with 7 values
  tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.side_bits, range, value)
end

-- Dissect: Bitfield Order Instructions
nyse_nationalequities_binarygateway_pillarstream_v6_1.bitfield_order_instructions.dissect = function(buffer, offset, packet, parent)
  local size = nyse_nationalequities_binarygateway_pillarstream_v6_1.bitfield_order_instructions.size
  local range = buffer(offset, size)
  local value = nyse_nationalequities_binarygateway_pillarstream_v6_1.bitfield_order_instructions.parse(range)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.bitfield_order_instructions.display(range, value, packet, parent)
  local element = tree.add_le(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.bitfield_order_instructions, range, display)

  if show.structs then
    nyse_nationalequities_binarygateway_pillarstream_v6_1.bitfield_order_instructions.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Order And Cancel Replace Acknowledgement Message: Exchange acknowledgement in response to an
-- Order or Cancel/Replace request.

nyse_nationalequities_binarygateway_pillarstream_v6_1.order_and_cancel_replace_acknowledgement_message = {}

-- Read runtime size of: Order And Cancel Replace Acknowledgement Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.order_and_cancel_replace_acknowledgement_message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Seq Msg Length
  local seq_msg_length = buffer(offset - 2, 2):le_uint()

  return seq_msg_length - 4
end

-- Display: Order And Cancel Replace Acknowledgement Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.order_and_cancel_replace_acknowledgement_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order And Cancel Replace Acknowledgement Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.order_and_cancel_replace_acknowledgement_message.fields = function(buffer, offset, packet, parent, size_of_order_and_cancel_replace_acknowledgement_message)
  local index = offset

  -- Transact Time: Timestamp
  index, transact_time = nyse_nationalequities_binarygateway_pillarstream_v6_1.transact_time.dissect(buffer, index, packet, parent)

  -- Symbol Id: u32
  index, symbol_id = nyse_nationalequities_binarygateway_pillarstream_v6_1.symbol_id.dissect(buffer, index, packet, parent)

  -- Mpid: zchar(4)
  index, mpid = nyse_nationalequities_binarygateway_pillarstream_v6_1.mpid.dissect(buffer, index, packet, parent)

  -- Mmid: u32
  index, mmid = nyse_nationalequities_binarygateway_pillarstream_v6_1.mmid.dissect(buffer, index, packet, parent)

  -- MPSubID 1: char
  index, mpsubid_1 = nyse_nationalequities_binarygateway_pillarstream_v6_1.mpsubid_1.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: u64
  index, cl_ord_id = nyse_nationalequities_binarygateway_pillarstream_v6_1.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Orig Cl Ord Id: u64
  index, orig_cl_ord_id = nyse_nationalequities_binarygateway_pillarstream_v6_1.orig_cl_ord_id.dissect(buffer, index, packet, parent)

  -- Bitfield Order Instructions: Struct of 18 fields
  index, bitfield_order_instructions = nyse_nationalequities_binarygateway_pillarstream_v6_1.bitfield_order_instructions.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = nyse_nationalequities_binarygateway_pillarstream_v6_1.price.dissect(buffer, index, packet, parent)

  -- Order Qty: u32
  index, order_qty = nyse_nationalequities_binarygateway_pillarstream_v6_1.order_qty.dissect(buffer, index, packet, parent)

  -- Min Qty: u32
  index, min_qty = nyse_nationalequities_binarygateway_pillarstream_v6_1.min_qty.dissect(buffer, index, packet, parent)

  -- Order Id: u64
  index, order_id = nyse_nationalequities_binarygateway_pillarstream_v6_1.order_id.dissect(buffer, index, packet, parent)

  -- Leaves Qty: u32
  index, leaves_qty = nyse_nationalequities_binarygateway_pillarstream_v6_1.leaves_qty.dissect(buffer, index, packet, parent)

  -- Working Price: Price
  index, working_price = nyse_nationalequities_binarygateway_pillarstream_v6_1.working_price.dissect(buffer, index, packet, parent)

  -- Working Away From Display: u8
  index, working_away_from_display = nyse_nationalequities_binarygateway_pillarstream_v6_1.working_away_from_display.dissect(buffer, index, packet, parent)

  -- Pre Liquidity Indicator: zchar(4)
  index, pre_liquidity_indicator = nyse_nationalequities_binarygateway_pillarstream_v6_1.pre_liquidity_indicator.dissect(buffer, index, packet, parent)

  -- Reason Code: u16
  index, reason_code = nyse_nationalequities_binarygateway_pillarstream_v6_1.reason_code.dissect(buffer, index, packet, parent)

  -- Ack Type: u8
  index, ack_type = nyse_nationalequities_binarygateway_pillarstream_v6_1.ack_type.dissect(buffer, index, packet, parent)

  -- Bitfield Flow Indicator: Struct of 2 fields
  index, bitfield_flow_indicator = nyse_nationalequities_binarygateway_pillarstream_v6_1.bitfield_flow_indicator.dissect(buffer, index, packet, parent)

  -- User Data: zchar(8)
  index, user_data = nyse_nationalequities_binarygateway_pillarstream_v6_1.user_data.dissect(buffer, index, packet, parent)

  -- Dependency element: Seq Msg Length
  local seq_msg_length = buffer(offset - 2, 2):le_uint()

  -- Runtime optional field: Optional Order Add On
  local optional_order_add_on = nil

  local optional_order_add_on_exists = seq_msg_length == 143

  if optional_order_add_on_exists then
    index, optional_order_add_on = nyse_nationalequities_binarygateway_pillarstream_v6_1.optional_order_add_on.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Optional Routing Strategy Add On
  local optional_routing_strategy_add_on = nil

  local optional_routing_strategy_add_on_exists = seq_msg_length == 134

  if optional_routing_strategy_add_on_exists then
    index, optional_routing_strategy_add_on = nyse_nationalequities_binarygateway_pillarstream_v6_1.optional_routing_strategy_add_on.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Optional Settlement Type Add On
  local optional_settlement_type_add_on = nil

  local optional_settlement_type_add_on_exists = seq_msg_length == 107

  if optional_settlement_type_add_on_exists then
    index, optional_settlement_type_add_on = nyse_nationalequities_binarygateway_pillarstream_v6_1.optional_settlement_type_add_on.dissect(buffer, index, packet, parent)
  end

  return index
end

-- Dissect: Order And Cancel Replace Acknowledgement Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.order_and_cancel_replace_acknowledgement_message.dissect = function(buffer, offset, packet, parent, size_of_order_and_cancel_replace_acknowledgement_message)
  local size_of_order_and_cancel_replace_acknowledgement_message = nyse_nationalequities_binarygateway_pillarstream_v6_1.order_and_cancel_replace_acknowledgement_message.size(buffer, offset)
  local index = offset + size_of_order_and_cancel_replace_acknowledgement_message

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.order_and_cancel_replace_acknowledgement_message, buffer(offset, 0))
    local current = nyse_nationalequities_binarygateway_pillarstream_v6_1.order_and_cancel_replace_acknowledgement_message.fields(buffer, offset, packet, parent, size_of_order_and_cancel_replace_acknowledgement_message)
    tree.set_len(parent, size_of_order_and_cancel_replace_acknowledgement_message)
    local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.order_and_cancel_replace_acknowledgement_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nyse_nationalequities_binarygateway_pillarstream_v6_1.order_and_cancel_replace_acknowledgement_message.fields(buffer, offset, packet, parent, size_of_order_and_cancel_replace_acknowledgement_message)

    return index
  end
end

-- ***********************************************************************
-- Session Configuration Acknowledgement Message: Indicates the current configured settings for the
-- gateway session.

nyse_nationalequities_binarygateway_pillarstream_v6_1.session_configuration_acknowledgement_message = {}

-- Read runtime size of: Session Configuration Acknowledgement Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.session_configuration_acknowledgement_message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Seq Msg Length
  local seq_msg_length = buffer(offset - 2, 2):le_uint()

  return seq_msg_length - 4
end

-- Display: Session Configuration Acknowledgement Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.session_configuration_acknowledgement_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Session Configuration Acknowledgement Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.session_configuration_acknowledgement_message.fields = function(buffer, offset, packet, parent, size_of_session_configuration_acknowledgement_message)
  local index = offset

  -- Transact Time: Timestamp
  index, transact_time = nyse_nationalequities_binarygateway_pillarstream_v6_1.transact_time.dissect(buffer, index, packet, parent)

  -- User Session Type: u8
  index, user_session_type = nyse_nationalequities_binarygateway_pillarstream_v6_1.user_session_type.dissect(buffer, index, packet, parent)

  -- User Session Status: u8
  index, user_session_status = nyse_nationalequities_binarygateway_pillarstream_v6_1.user_session_status.dissect(buffer, index, packet, parent)

  -- Username: char(16)
  index, username = nyse_nationalequities_binarygateway_pillarstream_v6_1.username.dissect(buffer, index, packet, parent)

  -- Mic: char(4)
  index, mic = nyse_nationalequities_binarygateway_pillarstream_v6_1.mic.dissect(buffer, index, packet, parent)

  -- Cancel On Disconnect: u8
  index, cancel_on_disconnect = nyse_nationalequities_binarygateway_pillarstream_v6_1.cancel_on_disconnect.dissect(buffer, index, packet, parent)

  -- Throttle Preference: u8
  index, throttle_preference = nyse_nationalequities_binarygateway_pillarstream_v6_1.throttle_preference.dissect(buffer, index, packet, parent)

  -- Throttle Window: u16
  index, throttle_window = nyse_nationalequities_binarygateway_pillarstream_v6_1.throttle_window.dissect(buffer, index, packet, parent)

  -- Throttle Threshold: u16
  index, throttle_threshold = nyse_nationalequities_binarygateway_pillarstream_v6_1.throttle_threshold.dissect(buffer, index, packet, parent)

  -- Symbol Eligibility: u8
  index, symbol_eligibility = nyse_nationalequities_binarygateway_pillarstream_v6_1.symbol_eligibility.dissect(buffer, index, packet, parent)

  -- Max Order Quantity: u32
  index, max_order_quantity = nyse_nationalequities_binarygateway_pillarstream_v6_1.max_order_quantity.dissect(buffer, index, packet, parent)

  -- Self Trade Prevention: u8
  index, self_trade_prevention = nyse_nationalequities_binarygateway_pillarstream_v6_1.self_trade_prevention.dissect(buffer, index, packet, parent)

  -- Order Priority Update Ack Subscription: u8
  index, order_priority_update_ack_subscription = nyse_nationalequities_binarygateway_pillarstream_v6_1.order_priority_update_ack_subscription.dissect(buffer, index, packet, parent)

  -- Ack Status: u8
  index, ack_status = nyse_nationalequities_binarygateway_pillarstream_v6_1.ack_status.dissect(buffer, index, packet, parent)

  -- Bold Designation: u8
  index, bold_designation = nyse_nationalequities_binarygateway_pillarstream_v6_1.bold_designation.dissect(buffer, index, packet, parent)

  -- Reserved 49: zchar(49)
  if show.padding then
    index, reserved_49 = nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_49.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_49.size
  end

  return index
end

-- Dissect: Session Configuration Acknowledgement Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.session_configuration_acknowledgement_message.dissect = function(buffer, offset, packet, parent, size_of_session_configuration_acknowledgement_message)
  local size_of_session_configuration_acknowledgement_message = nyse_nationalequities_binarygateway_pillarstream_v6_1.session_configuration_acknowledgement_message.size(buffer, offset)
  local index = offset + size_of_session_configuration_acknowledgement_message

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.session_configuration_acknowledgement_message, buffer(offset, 0))
    local current = nyse_nationalequities_binarygateway_pillarstream_v6_1.session_configuration_acknowledgement_message.fields(buffer, offset, packet, parent, size_of_session_configuration_acknowledgement_message)
    tree.set_len(parent, size_of_session_configuration_acknowledgement_message)
    local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.session_configuration_acknowledgement_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nyse_nationalequities_binarygateway_pillarstream_v6_1.session_configuration_acknowledgement_message.fields(buffer, offset, packet, parent, size_of_session_configuration_acknowledgement_message)

    return index
  end
end

-- ***********************************************************************
-- Mmid Configuration Message: This message is published for each MMID configured on a gateway
-- session and provides the character representation of a Market Maker and the integer MMID value
-- assigned to it.

nyse_nationalequities_binarygateway_pillarstream_v6_1.mmid_configuration_message = {}

-- Read runtime size of: Mmid Configuration Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.mmid_configuration_message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Seq Msg Length
  local seq_msg_length = buffer(offset - 2, 2):le_uint()

  return seq_msg_length - 4
end

-- Display: Mmid Configuration Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.mmid_configuration_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mmid Configuration Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.mmid_configuration_message.fields = function(buffer, offset, packet, parent, size_of_mmid_configuration_message)
  local index = offset

  -- Transact Time: Timestamp
  index, transact_time = nyse_nationalequities_binarygateway_pillarstream_v6_1.transact_time.dissect(buffer, index, packet, parent)

  -- Market Maker: char(10)
  index, market_maker = nyse_nationalequities_binarygateway_pillarstream_v6_1.market_maker.dissect(buffer, index, packet, parent)

  -- Mmid: u32
  index, mmid = nyse_nationalequities_binarygateway_pillarstream_v6_1.mmid.dissect(buffer, index, packet, parent)

  -- Username: char(16)
  index, username = nyse_nationalequities_binarygateway_pillarstream_v6_1.username.dissect(buffer, index, packet, parent)

  -- Reserved 100: char(100)
  if show.padding then
    index, reserved_100 = nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_100.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_100.size
  end

  return index
end

-- Dissect: Mmid Configuration Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.mmid_configuration_message.dissect = function(buffer, offset, packet, parent, size_of_mmid_configuration_message)
  local size_of_mmid_configuration_message = nyse_nationalequities_binarygateway_pillarstream_v6_1.mmid_configuration_message.size(buffer, offset)
  local index = offset + size_of_mmid_configuration_message

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.mmid_configuration_message, buffer(offset, 0))
    local current = nyse_nationalequities_binarygateway_pillarstream_v6_1.mmid_configuration_message.fields(buffer, offset, packet, parent, size_of_mmid_configuration_message)
    tree.set_len(parent, size_of_mmid_configuration_message)
    local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.mmid_configuration_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nyse_nationalequities_binarygateway_pillarstream_v6_1.mmid_configuration_message.fields(buffer, offset, packet, parent, size_of_mmid_configuration_message)

    return index
  end
end

-- ***********************************************************************
-- Mpid Configuration Message: This message is published for each MPID configured on a gateway
-- session and indicates the current status of the MPID.

nyse_nationalequities_binarygateway_pillarstream_v6_1.mpid_configuration_message = {}

-- Read runtime size of: Mpid Configuration Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.mpid_configuration_message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Seq Msg Length
  local seq_msg_length = buffer(offset - 2, 2):le_uint()

  return seq_msg_length - 4
end

-- Display: Mpid Configuration Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.mpid_configuration_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mpid Configuration Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.mpid_configuration_message.fields = function(buffer, offset, packet, parent, size_of_mpid_configuration_message)
  local index = offset

  -- Transact Time: Timestamp
  index, transact_time = nyse_nationalequities_binarygateway_pillarstream_v6_1.transact_time.dissect(buffer, index, packet, parent)

  -- Mpid Status: u8
  index, mpid_status = nyse_nationalequities_binarygateway_pillarstream_v6_1.mpid_status.dissect(buffer, index, packet, parent)

  -- Mpid: zchar(4)
  index, mpid = nyse_nationalequities_binarygateway_pillarstream_v6_1.mpid.dissect(buffer, index, packet, parent)

  -- Username: char(16)
  index, username = nyse_nationalequities_binarygateway_pillarstream_v6_1.username.dissect(buffer, index, packet, parent)

  -- Reserved 50: char(50)
  if show.padding then
    index, reserved_50 = nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_50.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_50.size
  end

  return index
end

-- Dissect: Mpid Configuration Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.mpid_configuration_message.dissect = function(buffer, offset, packet, parent, size_of_mpid_configuration_message)
  local size_of_mpid_configuration_message = nyse_nationalequities_binarygateway_pillarstream_v6_1.mpid_configuration_message.size(buffer, offset)
  local index = offset + size_of_mpid_configuration_message

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.mpid_configuration_message, buffer(offset, 0))
    local current = nyse_nationalequities_binarygateway_pillarstream_v6_1.mpid_configuration_message.fields(buffer, offset, packet, parent, size_of_mpid_configuration_message)
    tree.set_len(parent, size_of_mpid_configuration_message)
    local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.mpid_configuration_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nyse_nationalequities_binarygateway_pillarstream_v6_1.mpid_configuration_message.fields(buffer, offset, packet, parent, size_of_mpid_configuration_message)

    return index
  end
end

-- ***********************************************************************
-- Mpv Level Definition

nyse_nationalequities_binarygateway_pillarstream_v6_1.mpv_level_definition = {}

-- Size: Mpv Level Definition
nyse_nationalequities_binarygateway_pillarstream_v6_1.mpv_level_definition.size =
  nyse_nationalequities_binarygateway_pillarstream_v6_1.mpv_level_name.size + 
  nyse_nationalequities_binarygateway_pillarstream_v6_1.price.size + 
  nyse_nationalequities_binarygateway_pillarstream_v6_1.quoting_mpv.size + 
  nyse_nationalequities_binarygateway_pillarstream_v6_1.trading_mpv.size + 
  nyse_nationalequities_binarygateway_pillarstream_v6_1.mpv_class_id.size

-- Display: Mpv Level Definition
nyse_nationalequities_binarygateway_pillarstream_v6_1.mpv_level_definition.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mpv Level Definition
nyse_nationalequities_binarygateway_pillarstream_v6_1.mpv_level_definition.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Mpv Level Name: char(24)
  index, mpv_level_name = nyse_nationalequities_binarygateway_pillarstream_v6_1.mpv_level_name.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = nyse_nationalequities_binarygateway_pillarstream_v6_1.price.dissect(buffer, index, packet, parent)

  -- Quoting Mpv: Price
  index, quoting_mpv = nyse_nationalequities_binarygateway_pillarstream_v6_1.quoting_mpv.dissect(buffer, index, packet, parent)

  -- Trading Mpv: Price
  index, trading_mpv = nyse_nationalequities_binarygateway_pillarstream_v6_1.trading_mpv.dissect(buffer, index, packet, parent)

  -- Mpv Class Id: u16
  index, mpv_class_id = nyse_nationalequities_binarygateway_pillarstream_v6_1.mpv_class_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mpv Level Definition
nyse_nationalequities_binarygateway_pillarstream_v6_1.mpv_level_definition.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.mpv_level_definition, buffer(offset, 0))
    local index = nyse_nationalequities_binarygateway_pillarstream_v6_1.mpv_level_definition.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.mpv_level_definition.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nationalequities_binarygateway_pillarstream_v6_1.mpv_level_definition.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Minimum Price Variant Level Reference Data Message: Defines one or more Minimum Price Variant
-- (MPV) Levels within a single MPV Class. Each embedded MPVLevelDefinition structure defines a
-- single MPV Level.

nyse_nationalequities_binarygateway_pillarstream_v6_1.minimum_price_variant_level_reference_data_message = {}

-- Read runtime size of: Minimum Price Variant Level Reference Data Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.minimum_price_variant_level_reference_data_message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Seq Msg Length
  local seq_msg_length = buffer(offset - 2, 2):le_uint()

  return seq_msg_length - 4
end

-- Display: Minimum Price Variant Level Reference Data Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.minimum_price_variant_level_reference_data_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Minimum Price Variant Level Reference Data Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.minimum_price_variant_level_reference_data_message.fields = function(buffer, offset, packet, parent, size_of_minimum_price_variant_level_reference_data_message)
  local index = offset

  -- Transact Time: Timestamp
  index, transact_time = nyse_nationalequities_binarygateway_pillarstream_v6_1.transact_time.dissect(buffer, index, packet, parent)

  -- Dependency for Mpv Level Definition
  local end_of_payload = offset + size_of_minimum_price_variant_level_reference_data_message

  -- Mpv Level Definition: Struct of 5 fields
  local message_index = 0
  while index < end_of_payload do
    message_index = message_index + 1
    local start_of_entry = index
    index, mpv_level_definition = nyse_nationalequities_binarygateway_pillarstream_v6_1.mpv_level_definition.dissect(buffer, index, packet, parent)

    -- Stop where the entry read nothing, which would never reach the end
    if index <= start_of_entry then
      break
    end
  end

  return index
end

-- Dissect: Minimum Price Variant Level Reference Data Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.minimum_price_variant_level_reference_data_message.dissect = function(buffer, offset, packet, parent, size_of_minimum_price_variant_level_reference_data_message)
  local size_of_minimum_price_variant_level_reference_data_message = nyse_nationalequities_binarygateway_pillarstream_v6_1.minimum_price_variant_level_reference_data_message.size(buffer, offset)
  local index = offset + size_of_minimum_price_variant_level_reference_data_message

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.minimum_price_variant_level_reference_data_message, buffer(offset, 0))
    local current = nyse_nationalequities_binarygateway_pillarstream_v6_1.minimum_price_variant_level_reference_data_message.fields(buffer, offset, packet, parent, size_of_minimum_price_variant_level_reference_data_message)
    tree.set_len(parent, size_of_minimum_price_variant_level_reference_data_message)
    local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.minimum_price_variant_level_reference_data_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nyse_nationalequities_binarygateway_pillarstream_v6_1.minimum_price_variant_level_reference_data_message.fields(buffer, offset, packet, parent, size_of_minimum_price_variant_level_reference_data_message)

    return index
  end
end

-- ***********************************************************************
-- Minimum Price Variant Class Reference Data Message: Defines a single Minimum Price Variant (MPV)
-- Class by name and identification number and provides attributes belonging to that class.

nyse_nationalequities_binarygateway_pillarstream_v6_1.minimum_price_variant_class_reference_data_message = {}

-- Read runtime size of: Minimum Price Variant Class Reference Data Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.minimum_price_variant_class_reference_data_message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Seq Msg Length
  local seq_msg_length = buffer(offset - 2, 2):le_uint()

  return seq_msg_length - 4
end

-- Display: Minimum Price Variant Class Reference Data Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.minimum_price_variant_class_reference_data_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Minimum Price Variant Class Reference Data Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.minimum_price_variant_class_reference_data_message.fields = function(buffer, offset, packet, parent, size_of_minimum_price_variant_class_reference_data_message)
  local index = offset

  -- Transact Time: Timestamp
  index, transact_time = nyse_nationalequities_binarygateway_pillarstream_v6_1.transact_time.dissect(buffer, index, packet, parent)

  -- Mpv Class Name: char(20)
  index, mpv_class_name = nyse_nationalequities_binarygateway_pillarstream_v6_1.mpv_class_name.dissect(buffer, index, packet, parent)

  -- Mpv Class Id: u16
  index, mpv_class_id = nyse_nationalequities_binarygateway_pillarstream_v6_1.mpv_class_id.dissect(buffer, index, packet, parent)

  -- Rpimpv: Price
  index, rpimpv = nyse_nationalequities_binarygateway_pillarstream_v6_1.rpimpv.dissect(buffer, index, packet, parent)

  -- Luldmpv: Price
  index, luldmpv = nyse_nationalequities_binarygateway_pillarstream_v6_1.luldmpv.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Minimum Price Variant Class Reference Data Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.minimum_price_variant_class_reference_data_message.dissect = function(buffer, offset, packet, parent, size_of_minimum_price_variant_class_reference_data_message)
  local size_of_minimum_price_variant_class_reference_data_message = nyse_nationalequities_binarygateway_pillarstream_v6_1.minimum_price_variant_class_reference_data_message.size(buffer, offset)
  local index = offset + size_of_minimum_price_variant_class_reference_data_message

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.minimum_price_variant_class_reference_data_message, buffer(offset, 0))
    local current = nyse_nationalequities_binarygateway_pillarstream_v6_1.minimum_price_variant_class_reference_data_message.fields(buffer, offset, packet, parent, size_of_minimum_price_variant_class_reference_data_message)
    tree.set_len(parent, size_of_minimum_price_variant_class_reference_data_message)
    local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.minimum_price_variant_class_reference_data_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nyse_nationalequities_binarygateway_pillarstream_v6_1.minimum_price_variant_class_reference_data_message.fields(buffer, offset, packet, parent, size_of_minimum_price_variant_class_reference_data_message)

    return index
  end
end

-- ***********************************************************************
-- Dmm Symbol Reference Data Message: DMM Symbol Reference Data

nyse_nationalequities_binarygateway_pillarstream_v6_1.dmm_symbol_reference_data_message = {}

-- Read runtime size of: Dmm Symbol Reference Data Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.dmm_symbol_reference_data_message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Seq Msg Length
  local seq_msg_length = buffer(offset - 2, 2):le_uint()

  return seq_msg_length - 4
end

-- Display: Dmm Symbol Reference Data Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.dmm_symbol_reference_data_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Dmm Symbol Reference Data Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.dmm_symbol_reference_data_message.fields = function(buffer, offset, packet, parent, size_of_dmm_symbol_reference_data_message)
  local index = offset

  -- Transact Time: Timestamp
  index, transact_time = nyse_nationalequities_binarygateway_pillarstream_v6_1.transact_time.dissect(buffer, index, packet, parent)

  -- Symbol Id: u32
  index, symbol_id = nyse_nationalequities_binarygateway_pillarstream_v6_1.symbol_id.dissect(buffer, index, packet, parent)

  -- Nyse Symbol: char(24)
  index, nyse_symbol = nyse_nationalequities_binarygateway_pillarstream_v6_1.nyse_symbol.dissect(buffer, index, packet, parent)

  -- Book: char(8)
  index, book = nyse_nationalequities_binarygateway_pillarstream_v6_1.book.dissect(buffer, index, packet, parent)

  -- Mpid: zchar(4)
  index, mpid = nyse_nationalequities_binarygateway_pillarstream_v6_1.mpid.dissect(buffer, index, packet, parent)

  -- Dmm Unit Num: char(3)
  index, dmm_unit_num = nyse_nationalequities_binarygateway_pillarstream_v6_1.dmm_unit_num.dissect(buffer, index, packet, parent)

  -- Post: char(2)
  index, post = nyse_nationalequities_binarygateway_pillarstream_v6_1.post.dissect(buffer, index, packet, parent)

  -- Median Volume: u64
  index, median_volume = nyse_nationalequities_binarygateway_pillarstream_v6_1.median_volume.dissect(buffer, index, packet, parent)

  -- Rd Seq: u64
  index, rd_seq = nyse_nationalequities_binarygateway_pillarstream_v6_1.rd_seq.dissect(buffer, index, packet, parent)

  -- Ridge Price: Price
  index, ridge_price = nyse_nationalequities_binarygateway_pillarstream_v6_1.ridge_price.dissect(buffer, index, packet, parent)

  -- Ppp 1: Price
  index, ppp_1 = nyse_nationalequities_binarygateway_pillarstream_v6_1.ppp_1.dissect(buffer, index, packet, parent)

  -- Ppp 2: Price
  index, ppp_2 = nyse_nationalequities_binarygateway_pillarstream_v6_1.ppp_2.dissect(buffer, index, packet, parent)

  -- Ppp 3: Price
  index, ppp_3 = nyse_nationalequities_binarygateway_pillarstream_v6_1.ppp_3.dissect(buffer, index, packet, parent)

  -- Open On Trade Max Qty: u64
  index, open_on_trade_max_qty = nyse_nationalequities_binarygateway_pillarstream_v6_1.open_on_trade_max_qty.dissect(buffer, index, packet, parent)

  -- Close On Trade Max Qty: u64
  index, close_on_trade_max_qty = nyse_nationalequities_binarygateway_pillarstream_v6_1.close_on_trade_max_qty.dissect(buffer, index, packet, parent)

  -- Lmocp: Price
  index, lmocp = nyse_nationalequities_binarygateway_pillarstream_v6_1.lmocp.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Dmm Symbol Reference Data Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.dmm_symbol_reference_data_message.dissect = function(buffer, offset, packet, parent, size_of_dmm_symbol_reference_data_message)
  local size_of_dmm_symbol_reference_data_message = nyse_nationalequities_binarygateway_pillarstream_v6_1.dmm_symbol_reference_data_message.size(buffer, offset)
  local index = offset + size_of_dmm_symbol_reference_data_message

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.dmm_symbol_reference_data_message, buffer(offset, 0))
    local current = nyse_nationalequities_binarygateway_pillarstream_v6_1.dmm_symbol_reference_data_message.fields(buffer, offset, packet, parent, size_of_dmm_symbol_reference_data_message)
    tree.set_len(parent, size_of_dmm_symbol_reference_data_message)
    local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.dmm_symbol_reference_data_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nyse_nationalequities_binarygateway_pillarstream_v6_1.dmm_symbol_reference_data_message.fields(buffer, offset, packet, parent, size_of_dmm_symbol_reference_data_message)

    return index
  end
end

-- ***********************************************************************
-- Equities Symbol Reference Data Message: This message is published for each security traded on the
-- market for which a gateway session is configured to trade and provides the information needed to
-- enter orders for those securities.

nyse_nationalequities_binarygateway_pillarstream_v6_1.equities_symbol_reference_data_message = {}

-- Read runtime size of: Equities Symbol Reference Data Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.equities_symbol_reference_data_message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Seq Msg Length
  local seq_msg_length = buffer(offset - 2, 2):le_uint()

  return seq_msg_length - 4
end

-- Display: Equities Symbol Reference Data Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.equities_symbol_reference_data_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Equities Symbol Reference Data Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.equities_symbol_reference_data_message.fields = function(buffer, offset, packet, parent, size_of_equities_symbol_reference_data_message)
  local index = offset

  -- Transact Time: Timestamp
  index, transact_time = nyse_nationalequities_binarygateway_pillarstream_v6_1.transact_time.dissect(buffer, index, packet, parent)

  -- Symbol Id: u32
  index, symbol_id = nyse_nationalequities_binarygateway_pillarstream_v6_1.symbol_id.dissect(buffer, index, packet, parent)

  -- Nyse Symbol: char(24)
  index, nyse_symbol = nyse_nationalequities_binarygateway_pillarstream_v6_1.nyse_symbol.dissect(buffer, index, packet, parent)

  -- Listed Mic: char(4)
  index, listed_mic = nyse_nationalequities_binarygateway_pillarstream_v6_1.listed_mic.dissect(buffer, index, packet, parent)

  -- Round Lot Size: u8
  index, round_lot_size = nyse_nationalequities_binarygateway_pillarstream_v6_1.round_lot_size.dissect(buffer, index, packet, parent)

  -- Adv Risk Range Id: u8
  index, adv_risk_range_id = nyse_nationalequities_binarygateway_pillarstream_v6_1.adv_risk_range_id.dissect(buffer, index, packet, parent)

  -- Reserved 7: char(7)
  if show.padding then
    index, reserved_7 = nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_7.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_7.size
  end

  -- Mpv Class Id: u16
  index, mpv_class_id = nyse_nationalequities_binarygateway_pillarstream_v6_1.mpv_class_id.dissect(buffer, index, packet, parent)

  -- Test Symbol Indicator: u8
  index, test_symbol_indicator = nyse_nationalequities_binarygateway_pillarstream_v6_1.test_symbol_indicator.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Equities Symbol Reference Data Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.equities_symbol_reference_data_message.dissect = function(buffer, offset, packet, parent, size_of_equities_symbol_reference_data_message)
  local size_of_equities_symbol_reference_data_message = nyse_nationalequities_binarygateway_pillarstream_v6_1.equities_symbol_reference_data_message.size(buffer, offset)
  local index = offset + size_of_equities_symbol_reference_data_message

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.equities_symbol_reference_data_message, buffer(offset, 0))
    local current = nyse_nationalequities_binarygateway_pillarstream_v6_1.equities_symbol_reference_data_message.fields(buffer, offset, packet, parent, size_of_equities_symbol_reference_data_message)
    tree.set_len(parent, size_of_equities_symbol_reference_data_message)
    local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.equities_symbol_reference_data_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nyse_nationalequities_binarygateway_pillarstream_v6_1.equities_symbol_reference_data_message.fields(buffer, offset, packet, parent, size_of_equities_symbol_reference_data_message)

    return index
  end
end

-- ***********************************************************************
-- Server Sequenced Message: Branch

nyse_nationalequities_binarygateway_pillarstream_v6_1.server_sequenced_message = {}

-- Dissect: Server Sequenced Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.server_sequenced_message.dissect = function(buffer, offset, packet, parent, seq_msg_type)
  -- Dissect Equities Symbol Reference Data Message
  if seq_msg_type == 0x0232 then
    return nyse_nationalequities_binarygateway_pillarstream_v6_1.equities_symbol_reference_data_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Dmm Symbol Reference Data Message
  if seq_msg_type == 0x0832 then
    return nyse_nationalequities_binarygateway_pillarstream_v6_1.dmm_symbol_reference_data_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Minimum Price Variant Class Reference Data Message
  if seq_msg_type == 0x0230 then
    return nyse_nationalequities_binarygateway_pillarstream_v6_1.minimum_price_variant_class_reference_data_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Minimum Price Variant Level Reference Data Message
  if seq_msg_type == 0x0231 then
    return nyse_nationalequities_binarygateway_pillarstream_v6_1.minimum_price_variant_level_reference_data_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Mpid Configuration Message
  if seq_msg_type == 0x0272 then
    return nyse_nationalequities_binarygateway_pillarstream_v6_1.mpid_configuration_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Mmid Configuration Message
  if seq_msg_type == 0x0273 then
    return nyse_nationalequities_binarygateway_pillarstream_v6_1.mmid_configuration_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Session Configuration Acknowledgement Message
  if seq_msg_type == 0x0221 then
    return nyse_nationalequities_binarygateway_pillarstream_v6_1.session_configuration_acknowledgement_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Order And Cancel Replace Acknowledgement Message
  if seq_msg_type == 0x0260 then
    return nyse_nationalequities_binarygateway_pillarstream_v6_1.order_and_cancel_replace_acknowledgement_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Order Modify Cancel Request Acknowledgment And Urout Message
  if seq_msg_type == 0x0271 then
    return nyse_nationalequities_binarygateway_pillarstream_v6_1.order_modify_cancel_request_acknowledgment_and_urout_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Order Priority Update Acknowledgment Message
  if seq_msg_type == 0x0262 then
    return nyse_nationalequities_binarygateway_pillarstream_v6_1.order_priority_update_acknowledgment_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Execution Report Message
  if seq_msg_type == 0x0290 then
    return nyse_nationalequities_binarygateway_pillarstream_v6_1.execution_report_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Trade Bust Correct Message
  if seq_msg_type == 0x0292 then
    return nyse_nationalequities_binarygateway_pillarstream_v6_1.trade_bust_correct_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Application Layer Reject Message
  if seq_msg_type == 0x0263 then
    return nyse_nationalequities_binarygateway_pillarstream_v6_1.application_layer_reject_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Symbol Subscription Acknowledgement Message
  if seq_msg_type == 0x0347 then
    return nyse_nationalequities_binarygateway_pillarstream_v6_1.symbol_subscription_acknowledgement_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Gt Begin Message
  if seq_msg_type == 0x0349 then
    return nyse_nationalequities_binarygateway_pillarstream_v6_1.gt_begin_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Gt End Message
  if seq_msg_type == 0x0350 then
    return nyse_nationalequities_binarygateway_pillarstream_v6_1.gt_end_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Auction Price Data Message
  if seq_msg_type == 0x0352 then
    return nyse_nationalequities_binarygateway_pillarstream_v6_1.auction_price_data_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Auction Request Message
  if seq_msg_type == 0x0348 then
    return nyse_nationalequities_binarygateway_pillarstream_v6_1.auction_request_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Manual Action Request Message
  if seq_msg_type == 0x0353 then
    return nyse_nationalequities_binarygateway_pillarstream_v6_1.manual_action_request_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Risk Control Acknowledgement Message
  if seq_msg_type == 0x0332 then
    return nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_control_acknowledgement_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Risk Control Alert Message
  if seq_msg_type == 0x0333 then
    return nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_control_alert_message.dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Seq Msg Header: Pillar Stream Sequenced Message Header

nyse_nationalequities_binarygateway_pillarstream_v6_1.seq_msg_header = {}

-- Size: Seq Msg Header
nyse_nationalequities_binarygateway_pillarstream_v6_1.seq_msg_header.size =
  nyse_nationalequities_binarygateway_pillarstream_v6_1.seq_msg_type.size + 
  nyse_nationalequities_binarygateway_pillarstream_v6_1.seq_msg_length.size

-- Display: Seq Msg Header
nyse_nationalequities_binarygateway_pillarstream_v6_1.seq_msg_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Seq Msg Header
nyse_nationalequities_binarygateway_pillarstream_v6_1.seq_msg_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seq Msg Type: 2 Byte Unsigned Fixed Width Integer Enum with 33 values
  index, seq_msg_type = nyse_nationalequities_binarygateway_pillarstream_v6_1.seq_msg_type.dissect(buffer, index, packet, parent)

  -- Seq Msg Length: 2 Byte Unsigned Fixed Width Integer
  index, seq_msg_length = nyse_nationalequities_binarygateway_pillarstream_v6_1.seq_msg_length.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Seq Msg Header
nyse_nationalequities_binarygateway_pillarstream_v6_1.seq_msg_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.seq_msg_header, buffer(offset, 0))
    local index = nyse_nationalequities_binarygateway_pillarstream_v6_1.seq_msg_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.seq_msg_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nationalequities_binarygateway_pillarstream_v6_1.seq_msg_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Seq Msg Id: Pillar Stream Sequenced Message Identifier

nyse_nationalequities_binarygateway_pillarstream_v6_1.seq_msg_id = {}

-- Size: Seq Msg Id
nyse_nationalequities_binarygateway_pillarstream_v6_1.seq_msg_id.size =
  nyse_nationalequities_binarygateway_pillarstream_v6_1.stream_id.size + 
  nyse_nationalequities_binarygateway_pillarstream_v6_1.seq.size

-- Display: Seq Msg Id
nyse_nationalequities_binarygateway_pillarstream_v6_1.seq_msg_id.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Seq Msg Id
nyse_nationalequities_binarygateway_pillarstream_v6_1.seq_msg_id.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Stream Id: Struct of 2 fields
  index, stream_id = nyse_nationalequities_binarygateway_pillarstream_v6_1.stream_id.dissect(buffer, index, packet, parent)

  -- Seq: u64
  index, seq = nyse_nationalequities_binarygateway_pillarstream_v6_1.seq.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Seq Msg Id
nyse_nationalequities_binarygateway_pillarstream_v6_1.seq_msg_id.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.seq_msg_id, buffer(offset, 0))
    local index = nyse_nationalequities_binarygateway_pillarstream_v6_1.seq_msg_id.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.seq_msg_id.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nationalequities_binarygateway_pillarstream_v6_1.seq_msg_id.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Msg Header: Pillar Stream Message Header

nyse_nationalequities_binarygateway_pillarstream_v6_1.msg_header = {}

-- Size: Msg Header
nyse_nationalequities_binarygateway_pillarstream_v6_1.msg_header.size =
  nyse_nationalequities_binarygateway_pillarstream_v6_1.msg_type.size + 
  nyse_nationalequities_binarygateway_pillarstream_v6_1.msg_length.size

-- Display: Msg Header
nyse_nationalequities_binarygateway_pillarstream_v6_1.msg_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Msg Header
nyse_nationalequities_binarygateway_pillarstream_v6_1.msg_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Msg Type: 2 Byte Unsigned Fixed Width Integer Enum with 9 values
  index, msg_type = nyse_nationalequities_binarygateway_pillarstream_v6_1.msg_type.dissect(buffer, index, packet, parent)

  -- Msg Length: 2 Byte Unsigned Fixed Width Integer
  index, msg_length = nyse_nationalequities_binarygateway_pillarstream_v6_1.msg_length.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Msg Header
nyse_nationalequities_binarygateway_pillarstream_v6_1.msg_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.msg_header, buffer(offset, 0))
    local index = nyse_nationalequities_binarygateway_pillarstream_v6_1.msg_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.msg_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nationalequities_binarygateway_pillarstream_v6_1.msg_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Server Seq Msg: Used to transmit a stream message

nyse_nationalequities_binarygateway_pillarstream_v6_1.server_seq_msg = {}

-- Read runtime size of: Server Seq Msg
nyse_nationalequities_binarygateway_pillarstream_v6_1.server_seq_msg.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Msg Length
  local msg_length = buffer(offset + 2, 2):le_uint()

  return msg_length
end

-- Display: Server Seq Msg
nyse_nationalequities_binarygateway_pillarstream_v6_1.server_seq_msg.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Seq Msg
nyse_nationalequities_binarygateway_pillarstream_v6_1.server_seq_msg.fields = function(buffer, offset, packet, parent, size_of_server_seq_msg)
  local index = offset

  -- Msg Header: Struct of 2 fields
  index, msg_header = nyse_nationalequities_binarygateway_pillarstream_v6_1.msg_header.dissect(buffer, index, packet, parent)

  -- Seq Msg Id: Struct of 2 fields
  index, seq_msg_id = nyse_nationalequities_binarygateway_pillarstream_v6_1.seq_msg_id.dissect(buffer, index, packet, parent)

  -- Reserved 4: u32
  if show.padding then
    index, reserved_4 = nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_4.size
  end

  -- Timestamp: 8 Byte Unsigned Fixed Width Integer
  index, timestamp = nyse_nationalequities_binarygateway_pillarstream_v6_1.timestamp.dissect(buffer, index, packet, parent)

  -- Seq Msg Header: Struct of 2 fields
  index, seq_msg_header = nyse_nationalequities_binarygateway_pillarstream_v6_1.seq_msg_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Seq Msg Type
  local seq_msg_type = buffer(index - 4, 2):le_uint()

  -- Server Sequenced Message: Runtime Type with 21 branches
  index = nyse_nationalequities_binarygateway_pillarstream_v6_1.server_sequenced_message.dissect(buffer, index, packet, parent, seq_msg_type)

  return index
end

-- Dissect: Server Seq Msg
nyse_nationalequities_binarygateway_pillarstream_v6_1.server_seq_msg.dissect = function(buffer, offset, packet, parent, size_of_server_seq_msg)
  local size_of_server_seq_msg = nyse_nationalequities_binarygateway_pillarstream_v6_1.server_seq_msg.size(buffer, offset)
  local index = offset + size_of_server_seq_msg

  -- Optionally add group/struct element to protocol tree
  if show.session_messages then
    parent = tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.server_seq_msg, buffer(offset, 0))
    local current = nyse_nationalequities_binarygateway_pillarstream_v6_1.server_seq_msg.fields(buffer, offset, packet, parent, size_of_server_seq_msg)
    tree.set_len(parent, size_of_server_seq_msg)
    local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.server_seq_msg.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nyse_nationalequities_binarygateway_pillarstream_v6_1.server_seq_msg.fields(buffer, offset, packet, parent, size_of_server_seq_msg)

    return index
  end
end

-- ***********************************************************************
-- Close Response: Response to Close Message

nyse_nationalequities_binarygateway_pillarstream_v6_1.close_response = {}

-- Read runtime size of: Close Response
nyse_nationalequities_binarygateway_pillarstream_v6_1.close_response.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Msg Length
  local msg_length = buffer(offset + 2, 2):le_uint()

  return msg_length
end

-- Display: Close Response
nyse_nationalequities_binarygateway_pillarstream_v6_1.close_response.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Close Response
nyse_nationalequities_binarygateway_pillarstream_v6_1.close_response.fields = function(buffer, offset, packet, parent, size_of_close_response)
  local index = offset

  -- Msg Header: Struct of 2 fields
  index, msg_header = nyse_nationalequities_binarygateway_pillarstream_v6_1.msg_header.dissect(buffer, index, packet, parent)

  -- Stream Id: Struct of 2 fields
  index, stream_id = nyse_nationalequities_binarygateway_pillarstream_v6_1.stream_id.dissect(buffer, index, packet, parent)

  -- Status: 1 Byte Unsigned Fixed Width Integer Enum with 16 values
  index, status = nyse_nationalequities_binarygateway_pillarstream_v6_1.status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Close Response
nyse_nationalequities_binarygateway_pillarstream_v6_1.close_response.dissect = function(buffer, offset, packet, parent, size_of_close_response)
  local size_of_close_response = nyse_nationalequities_binarygateway_pillarstream_v6_1.close_response.size(buffer, offset)
  local index = offset + size_of_close_response

  -- Optionally add group/struct element to protocol tree
  if show.session_messages then
    parent = tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.close_response, buffer(offset, 0))
    local current = nyse_nationalequities_binarygateway_pillarstream_v6_1.close_response.fields(buffer, offset, packet, parent, size_of_close_response)
    tree.set_len(parent, size_of_close_response)
    local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.close_response.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nyse_nationalequities_binarygateway_pillarstream_v6_1.close_response.fields(buffer, offset, packet, parent, size_of_close_response)

    return index
  end
end

-- ***********************************************************************
-- Open Response: Response to Open

nyse_nationalequities_binarygateway_pillarstream_v6_1.open_response = {}

-- Read runtime size of: Open Response
nyse_nationalequities_binarygateway_pillarstream_v6_1.open_response.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Msg Length
  local msg_length = buffer(offset + 2, 2):le_uint()

  return msg_length
end

-- Display: Open Response
nyse_nationalequities_binarygateway_pillarstream_v6_1.open_response.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Open Response
nyse_nationalequities_binarygateway_pillarstream_v6_1.open_response.fields = function(buffer, offset, packet, parent, size_of_open_response)
  local index = offset

  -- Msg Header: Struct of 2 fields
  index, msg_header = nyse_nationalequities_binarygateway_pillarstream_v6_1.msg_header.dissect(buffer, index, packet, parent)

  -- Stream Id: Struct of 2 fields
  index, stream_id = nyse_nationalequities_binarygateway_pillarstream_v6_1.stream_id.dissect(buffer, index, packet, parent)

  -- Status: 1 Byte Unsigned Fixed Width Integer Enum with 16 values
  index, status = nyse_nationalequities_binarygateway_pillarstream_v6_1.status.dissect(buffer, index, packet, parent)

  -- Access: 1 Byte Unsigned Fixed Width Integer
  index, access = nyse_nationalequities_binarygateway_pillarstream_v6_1.access.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Open Response
nyse_nationalequities_binarygateway_pillarstream_v6_1.open_response.dissect = function(buffer, offset, packet, parent, size_of_open_response)
  local size_of_open_response = nyse_nationalequities_binarygateway_pillarstream_v6_1.open_response.size(buffer, offset)
  local index = offset + size_of_open_response

  -- Optionally add group/struct element to protocol tree
  if show.session_messages then
    parent = tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.open_response, buffer(offset, 0))
    local current = nyse_nationalequities_binarygateway_pillarstream_v6_1.open_response.fields(buffer, offset, packet, parent, size_of_open_response)
    tree.set_len(parent, size_of_open_response)
    local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.open_response.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nyse_nationalequities_binarygateway_pillarstream_v6_1.open_response.fields(buffer, offset, packet, parent, size_of_open_response)

    return index
  end
end

-- ***********************************************************************
-- Heartbeat: Heartbeat must be sent once a second

nyse_nationalequities_binarygateway_pillarstream_v6_1.heartbeat = {}

-- Read runtime size of: Heartbeat
nyse_nationalequities_binarygateway_pillarstream_v6_1.heartbeat.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Msg Length
  local msg_length = buffer(offset + 2, 2):le_uint()

  return msg_length
end

-- Display: Heartbeat
nyse_nationalequities_binarygateway_pillarstream_v6_1.heartbeat.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Heartbeat
nyse_nationalequities_binarygateway_pillarstream_v6_1.heartbeat.fields = function(buffer, offset, packet, parent, size_of_heartbeat)
  local index = offset

  -- Msg Header: Struct of 2 fields
  index, msg_header = nyse_nationalequities_binarygateway_pillarstream_v6_1.msg_header.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Heartbeat
nyse_nationalequities_binarygateway_pillarstream_v6_1.heartbeat.dissect = function(buffer, offset, packet, parent, size_of_heartbeat)
  local size_of_heartbeat = nyse_nationalequities_binarygateway_pillarstream_v6_1.heartbeat.size(buffer, offset)
  local index = offset + size_of_heartbeat

  -- Optionally add group/struct element to protocol tree
  if show.session_messages then
    parent = tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.heartbeat, buffer(offset, 0))
    local current = nyse_nationalequities_binarygateway_pillarstream_v6_1.heartbeat.fields(buffer, offset, packet, parent, size_of_heartbeat)
    tree.set_len(parent, size_of_heartbeat)
    local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.heartbeat.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nyse_nationalequities_binarygateway_pillarstream_v6_1.heartbeat.fields(buffer, offset, packet, parent, size_of_heartbeat)

    return index
  end
end

-- ***********************************************************************
-- Stream Avail: The message contains stream ID and sequence of next message on stream

nyse_nationalequities_binarygateway_pillarstream_v6_1.stream_avail = {}

-- Read runtime size of: Stream Avail
nyse_nationalequities_binarygateway_pillarstream_v6_1.stream_avail.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Msg Length
  local msg_length = buffer(offset + 2, 2):le_uint()

  return msg_length
end

-- Display: Stream Avail
nyse_nationalequities_binarygateway_pillarstream_v6_1.stream_avail.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Stream Avail
nyse_nationalequities_binarygateway_pillarstream_v6_1.stream_avail.fields = function(buffer, offset, packet, parent, size_of_stream_avail)
  local index = offset

  -- Msg Header: Struct of 2 fields
  index, msg_header = nyse_nationalequities_binarygateway_pillarstream_v6_1.msg_header.dissect(buffer, index, packet, parent)

  -- Stream Id: Struct of 2 fields
  index, stream_id = nyse_nationalequities_binarygateway_pillarstream_v6_1.stream_id.dissect(buffer, index, packet, parent)

  -- Next Seq: 8 Byte Unsigned Fixed Width Integer
  index, next_seq = nyse_nationalequities_binarygateway_pillarstream_v6_1.next_seq.dissect(buffer, index, packet, parent)

  -- Access: 1 Byte Unsigned Fixed Width Integer
  index, access = nyse_nationalequities_binarygateway_pillarstream_v6_1.access.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Stream Avail
nyse_nationalequities_binarygateway_pillarstream_v6_1.stream_avail.dissect = function(buffer, offset, packet, parent, size_of_stream_avail)
  local size_of_stream_avail = nyse_nationalequities_binarygateway_pillarstream_v6_1.stream_avail.size(buffer, offset)
  local index = offset + size_of_stream_avail

  -- Optionally add group/struct element to protocol tree
  if show.session_messages then
    parent = tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.stream_avail, buffer(offset, 0))
    local current = nyse_nationalequities_binarygateway_pillarstream_v6_1.stream_avail.fields(buffer, offset, packet, parent, size_of_stream_avail)
    tree.set_len(parent, size_of_stream_avail)
    local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.stream_avail.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nyse_nationalequities_binarygateway_pillarstream_v6_1.stream_avail.fields(buffer, offset, packet, parent, size_of_stream_avail)

    return index
  end
end

-- ***********************************************************************
-- Login Response: Pillar Stream Login Response Message Branch

nyse_nationalequities_binarygateway_pillarstream_v6_1.login_response = {}

-- Read runtime size of: Login Response
nyse_nationalequities_binarygateway_pillarstream_v6_1.login_response.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Msg Length
  local msg_length = buffer(offset + 2, 2):le_uint()

  return msg_length
end

-- Display: Login Response
nyse_nationalequities_binarygateway_pillarstream_v6_1.login_response.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Response
nyse_nationalequities_binarygateway_pillarstream_v6_1.login_response.fields = function(buffer, offset, packet, parent, size_of_login_response)
  local index = offset

  -- Msg Header: Struct of 2 fields
  index, msg_header = nyse_nationalequities_binarygateway_pillarstream_v6_1.msg_header.dissect(buffer, index, packet, parent)

  -- Username: char(16)
  index, username = nyse_nationalequities_binarygateway_pillarstream_v6_1.username.dissect(buffer, index, packet, parent)

  -- Status: 1 Byte Unsigned Fixed Width Integer Enum with 16 values
  index, status = nyse_nationalequities_binarygateway_pillarstream_v6_1.status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Response
nyse_nationalequities_binarygateway_pillarstream_v6_1.login_response.dissect = function(buffer, offset, packet, parent, size_of_login_response)
  local size_of_login_response = nyse_nationalequities_binarygateway_pillarstream_v6_1.login_response.size(buffer, offset)
  local index = offset + size_of_login_response

  -- Optionally add group/struct element to protocol tree
  if show.session_messages then
    parent = tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.login_response, buffer(offset, 0))
    local current = nyse_nationalequities_binarygateway_pillarstream_v6_1.login_response.fields(buffer, offset, packet, parent, size_of_login_response)
    tree.set_len(parent, size_of_login_response)
    local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.login_response.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nyse_nationalequities_binarygateway_pillarstream_v6_1.login_response.fields(buffer, offset, packet, parent, size_of_login_response)

    return index
  end
end

-- ***********************************************************************
-- Server Message: Branch

nyse_nationalequities_binarygateway_pillarstream_v6_1.server_message = {}

-- Dissect: Server Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.server_message.dissect = function(buffer, offset, packet, parent)
  local msg_type = buffer(offset, 2):le_uint()
  -- Dissect Login Response
  if msg_type == 0x0202 then
    return nyse_nationalequities_binarygateway_pillarstream_v6_1.login_response.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Stream Avail
  if msg_type == 0x0203 then
    return nyse_nationalequities_binarygateway_pillarstream_v6_1.stream_avail.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Heartbeat
  if msg_type == 0x0204 then
    return nyse_nationalequities_binarygateway_pillarstream_v6_1.heartbeat.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Open Response
  if msg_type == 0x0206 then
    return nyse_nationalequities_binarygateway_pillarstream_v6_1.open_response.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Close Response
  if msg_type == 0x0208 then
    return nyse_nationalequities_binarygateway_pillarstream_v6_1.close_response.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Server Seq Msg
  if msg_type == 0x0905 then
    return nyse_nationalequities_binarygateway_pillarstream_v6_1.server_seq_msg.dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Server Pillar Message: Pillar Stream message sent by Pillar

nyse_nationalequities_binarygateway_pillarstream_v6_1.server_pillar_message = {}

-- Verify required size of Tcp packet
nyse_nationalequities_binarygateway_pillarstream_v6_1.server_pillar_message.requiredsize = function(buffer)
  return buffer:len() >= nyse_nationalequities_binarygateway_pillarstream_v6_1.msg_type.size
end

-- Dissect Server Pillar Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.server_pillar_message.dissect = function(buffer, packet, parent)
  local index = 0

  -- Server Message: Runtime Type with 6 branches
  index = nyse_nationalequities_binarygateway_pillarstream_v6_1.server_message.dissect(buffer, index, packet, parent)

  return index
end

-- ***********************************************************************
-- Risk Action Request Message

nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_action_request_message = {}

-- Read runtime size of: Risk Action Request Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_action_request_message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Seq Msg Length
  local seq_msg_length = buffer(offset - 2, 2):le_uint()

  return seq_msg_length - 4
end

-- Display: Risk Action Request Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_action_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Risk Action Request Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_action_request_message.fields = function(buffer, offset, packet, parent, size_of_risk_action_request_message)
  local index = offset

  -- Symbol Id: u32
  index, symbol_id = nyse_nationalequities_binarygateway_pillarstream_v6_1.symbol_id.dissect(buffer, index, packet, parent)

  -- Mpid: zchar(4)
  index, mpid = nyse_nationalequities_binarygateway_pillarstream_v6_1.mpid.dissect(buffer, index, packet, parent)

  -- Market Maker NUL: zchar(10)
  index, market_maker_nul = nyse_nationalequities_binarygateway_pillarstream_v6_1.market_maker_nul.dissect(buffer, index, packet, parent)

  -- MPSubID 4: zchar(4)
  index, mpsubid_4 = nyse_nationalequities_binarygateway_pillarstream_v6_1.mpsubid_4.dissect(buffer, index, packet, parent)

  -- Reserved 4: u32
  if show.padding then
    index, reserved_4 = nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_4.size
  end

  -- Clearing Number: zchar(5)
  index, clearing_number = nyse_nationalequities_binarygateway_pillarstream_v6_1.clearing_number.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: u64
  index, cl_ord_id = nyse_nationalequities_binarygateway_pillarstream_v6_1.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Risk User Crd: u32
  index, risk_user_crd = nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_user_crd.dissect(buffer, index, packet, parent)

  -- Risk User Type: char
  index, risk_user_type = nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_user_type.dissect(buffer, index, packet, parent)

  -- Risk Control Type: u8
  index, risk_control_type = nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_control_type.dissect(buffer, index, packet, parent)

  -- Risk Action Type: u8
  index, risk_action_type = nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_action_type.dissect(buffer, index, packet, parent)

  -- Risk Range Id: u8
  index, risk_range_id = nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_range_id.dissect(buffer, index, packet, parent)

  -- Reserved 199: zchar(199)
  if show.padding then
    index, reserved_199 = nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_199.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_199.size
  end

  return index
end

-- Dissect: Risk Action Request Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_action_request_message.dissect = function(buffer, offset, packet, parent, size_of_risk_action_request_message)
  local size_of_risk_action_request_message = nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_action_request_message.size(buffer, offset)
  local index = offset + size_of_risk_action_request_message

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.risk_action_request_message, buffer(offset, 0))
    local current = nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_action_request_message.fields(buffer, offset, packet, parent, size_of_risk_action_request_message)
    tree.set_len(parent, size_of_risk_action_request_message)
    local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_action_request_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_action_request_message.fields(buffer, offset, packet, parent, size_of_risk_action_request_message)

    return index
  end
end

-- ***********************************************************************
-- Risk Limit Update Request Message: Risk limit update request used by Risk Admin to configure or
-- update risk controls for a specified risk entity. Field applicability depends on RiskControlType;
-- non-applicable fields should be set to 0 or ignored as documented.

nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_limit_update_request_message = {}

-- Read runtime size of: Risk Limit Update Request Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_limit_update_request_message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Seq Msg Length
  local seq_msg_length = buffer(offset - 2, 2):le_uint()

  return seq_msg_length - 4
end

-- Display: Risk Limit Update Request Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_limit_update_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Risk Limit Update Request Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_limit_update_request_message.fields = function(buffer, offset, packet, parent, size_of_risk_limit_update_request_message)
  local index = offset

  -- Symbol Id: u32
  index, symbol_id = nyse_nationalequities_binarygateway_pillarstream_v6_1.symbol_id.dissect(buffer, index, packet, parent)

  -- Mpid: zchar(4)
  index, mpid = nyse_nationalequities_binarygateway_pillarstream_v6_1.mpid.dissect(buffer, index, packet, parent)

  -- Market Maker NUL: zchar(10)
  index, market_maker_nul = nyse_nationalequities_binarygateway_pillarstream_v6_1.market_maker_nul.dissect(buffer, index, packet, parent)

  -- MPSubID 4: zchar(4)
  index, mpsubid_4 = nyse_nationalequities_binarygateway_pillarstream_v6_1.mpsubid_4.dissect(buffer, index, packet, parent)

  -- Reserved 4: u32
  if show.padding then
    index, reserved_4 = nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_4.size
  end

  -- Clearing Number: zchar(5)
  index, clearing_number = nyse_nationalequities_binarygateway_pillarstream_v6_1.clearing_number.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: u64
  index, cl_ord_id = nyse_nationalequities_binarygateway_pillarstream_v6_1.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Risk User Crd: u32
  index, risk_user_crd = nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_user_crd.dissect(buffer, index, packet, parent)

  -- Risk User Type: char
  index, risk_user_type = nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_user_type.dissect(buffer, index, packet, parent)

  -- Risk Control Type: u8
  index, risk_control_type = nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_control_type.dissect(buffer, index, packet, parent)

  -- Risk Control Activation: u8
  index, risk_control_activation = nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_control_activation.dissect(buffer, index, packet, parent)

  -- Usd Limit: i64
  index, usd_limit = nyse_nationalequities_binarygateway_pillarstream_v6_1.usd_limit.dissect(buffer, index, packet, parent)

  -- Time Limit: i32
  index, time_limit = nyse_nationalequities_binarygateway_pillarstream_v6_1.time_limit.dissect(buffer, index, packet, parent)

  -- Percentage Limit: i32
  index, percentage_limit = nyse_nationalequities_binarygateway_pillarstream_v6_1.percentage_limit.dissect(buffer, index, packet, parent)

  -- Count Limit: i32
  index, count_limit = nyse_nationalequities_binarygateway_pillarstream_v6_1.count_limit.dissect(buffer, index, packet, parent)

  -- Breach Action Request: u8
  index, breach_action_request = nyse_nationalequities_binarygateway_pillarstream_v6_1.breach_action_request.dissect(buffer, index, packet, parent)

  -- Ioc Attribution: u8
  index, ioc_attribution = nyse_nationalequities_binarygateway_pillarstream_v6_1.ioc_attribution.dissect(buffer, index, packet, parent)

  -- Risk Range Id: u8
  index, risk_range_id = nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_range_id.dissect(buffer, index, packet, parent)

  -- Risk Minimum Value: i64
  index, risk_minimum_value = nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_minimum_value.dissect(buffer, index, packet, parent)

  -- Price Scale: u8
  index, price_scale = nyse_nationalequities_binarygateway_pillarstream_v6_1.price_scale.dissect(buffer, index, packet, parent)

  -- Reserved 190: zchar(190)
  if show.padding then
    index, reserved_190 = nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_190.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_190.size
  end

  return index
end

-- Dissect: Risk Limit Update Request Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_limit_update_request_message.dissect = function(buffer, offset, packet, parent, size_of_risk_limit_update_request_message)
  local size_of_risk_limit_update_request_message = nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_limit_update_request_message.size(buffer, offset)
  local index = offset + size_of_risk_limit_update_request_message

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.risk_limit_update_request_message, buffer(offset, 0))
    local current = nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_limit_update_request_message.fields(buffer, offset, packet, parent, size_of_risk_limit_update_request_message)
    tree.set_len(parent, size_of_risk_limit_update_request_message)
    local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_limit_update_request_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_limit_update_request_message.fields(buffer, offset, packet, parent, size_of_risk_limit_update_request_message)

    return index
  end
end

-- ***********************************************************************
-- Manual Action Response Message: Response message used by a DMM to approve or reject a Manual
-- Action Request. Depending on the ManualResponseType, this message may result in order creation or
-- rejection with an optional reject reason.

nyse_nationalequities_binarygateway_pillarstream_v6_1.manual_action_response_message = {}

-- Read runtime size of: Manual Action Response Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.manual_action_response_message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Seq Msg Length
  local seq_msg_length = buffer(offset - 2, 2):le_uint()

  return seq_msg_length - 4
end

-- Display: Manual Action Response Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.manual_action_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Manual Action Response Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.manual_action_response_message.fields = function(buffer, offset, packet, parent, size_of_manual_action_response_message)
  local index = offset

  -- Symbol Id: u32
  index, symbol_id = nyse_nationalequities_binarygateway_pillarstream_v6_1.symbol_id.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: u64
  index, cl_ord_id = nyse_nationalequities_binarygateway_pillarstream_v6_1.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Manual Action Id: Struct of 2 fields
  index, manual_action_id = nyse_nationalequities_binarygateway_pillarstream_v6_1.manual_action_id.dissect(buffer, index, packet, parent)

  -- Sell Indicator: u8
  index, sell_indicator = nyse_nationalequities_binarygateway_pillarstream_v6_1.sell_indicator.dissect(buffer, index, packet, parent)

  -- Intraday Sell Short Qty: u32
  index, intraday_sell_short_qty = nyse_nationalequities_binarygateway_pillarstream_v6_1.intraday_sell_short_qty.dissect(buffer, index, packet, parent)

  -- MPSubID 1: char
  index, mpsubid_1 = nyse_nationalequities_binarygateway_pillarstream_v6_1.mpsubid_1.dissect(buffer, index, packet, parent)

  -- Locate Reqd U 81: u8
  index, locate_reqd_u_81 = nyse_nationalequities_binarygateway_pillarstream_v6_1.locate_reqd_u_81.dissect(buffer, index, packet, parent)

  -- Self Trade Type Bits: u8
  index, self_trade_type_bits = nyse_nationalequities_binarygateway_pillarstream_v6_1.self_trade_type_bits.dissect(buffer, index, packet, parent)

  -- User Data: zchar(8)
  index, user_data = nyse_nationalequities_binarygateway_pillarstream_v6_1.user_data.dissect(buffer, index, packet, parent)

  -- Manual Response Type: u8
  index, manual_response_type = nyse_nationalequities_binarygateway_pillarstream_v6_1.manual_response_type.dissect(buffer, index, packet, parent)

  -- Dmm Reject Reason: char(20)
  index, dmm_reject_reason = nyse_nationalequities_binarygateway_pillarstream_v6_1.dmm_reject_reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Manual Action Response Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.manual_action_response_message.dissect = function(buffer, offset, packet, parent, size_of_manual_action_response_message)
  local size_of_manual_action_response_message = nyse_nationalequities_binarygateway_pillarstream_v6_1.manual_action_response_message.size(buffer, offset)
  local index = offset + size_of_manual_action_response_message

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.manual_action_response_message, buffer(offset, 0))
    local current = nyse_nationalequities_binarygateway_pillarstream_v6_1.manual_action_response_message.fields(buffer, offset, packet, parent, size_of_manual_action_response_message)
    tree.set_len(parent, size_of_manual_action_response_message)
    local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.manual_action_response_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nyse_nationalequities_binarygateway_pillarstream_v6_1.manual_action_response_message.fields(buffer, offset, packet, parent, size_of_manual_action_response_message)

    return index
  end
end

-- ***********************************************************************
-- Tg End Message: This is used to define the ending boundary of a multi-message, which is a set of
-- messages originating from the firm that is intended to be read and processed atomically by
-- Pillar.

nyse_nationalequities_binarygateway_pillarstream_v6_1.tg_end_message = {}

-- Display: Tg End Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.tg_end_message.display = function(packet, parent, length)
  return "Tg End Message"
end


-- Dissect: Tg End Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.tg_end_message.dissect = function(buffer, offset, packet, parent)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.tg_end_message.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Tg Begin Message: This is used to define the beginning boundary of a multi-message originating
-- from the firm, which is a sequence of messages that is intended to be read and processed
-- atomically by Pillar.

nyse_nationalequities_binarygateway_pillarstream_v6_1.tg_begin_message = {}

-- Display: Tg Begin Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.tg_begin_message.display = function(packet, parent, length)
  return "Tg Begin Message"
end


-- Dissect: Tg Begin Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.tg_begin_message.dissect = function(buffer, offset, packet, parent)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.tg_begin_message.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Symbol Subscription Request Message: This message is sent by a NYSE Designated Market Maker to
-- designate a gateway session to receive auction price data, auction requests, manual action
-- requests, and echo messages of DMM manual order activity for a specified symbol.

nyse_nationalequities_binarygateway_pillarstream_v6_1.symbol_subscription_request_message = {}

-- Read runtime size of: Symbol Subscription Request Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.symbol_subscription_request_message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Seq Msg Length
  local seq_msg_length = buffer(offset - 2, 2):le_uint()

  return seq_msg_length - 4
end

-- Display: Symbol Subscription Request Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.symbol_subscription_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Symbol Subscription Request Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.symbol_subscription_request_message.fields = function(buffer, offset, packet, parent, size_of_symbol_subscription_request_message)
  local index = offset

  -- Symbol Id: u32
  index, symbol_id = nyse_nationalequities_binarygateway_pillarstream_v6_1.symbol_id.dissect(buffer, index, packet, parent)

  -- Username: char(16)
  index, username = nyse_nationalequities_binarygateway_pillarstream_v6_1.username.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Symbol Subscription Request Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.symbol_subscription_request_message.dissect = function(buffer, offset, packet, parent, size_of_symbol_subscription_request_message)
  local size_of_symbol_subscription_request_message = nyse_nationalequities_binarygateway_pillarstream_v6_1.symbol_subscription_request_message.size(buffer, offset)
  local index = offset + size_of_symbol_subscription_request_message

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.symbol_subscription_request_message, buffer(offset, 0))
    local current = nyse_nationalequities_binarygateway_pillarstream_v6_1.symbol_subscription_request_message.fields(buffer, offset, packet, parent, size_of_symbol_subscription_request_message)
    tree.set_len(parent, size_of_symbol_subscription_request_message)
    local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.symbol_subscription_request_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nyse_nationalequities_binarygateway_pillarstream_v6_1.symbol_subscription_request_message.fields(buffer, offset, packet, parent, size_of_symbol_subscription_request_message)

    return index
  end
end

-- ***********************************************************************
-- Bulk Cancel Request Message: This message is used to bulk cancel multiple orders based on the
-- specified combination of criteria. MPID must be valid for the session. Depending on
-- BulkCancelType, cancellation may apply at the session or MPID level. Certain order types are
-- always excluded from bulk cancellation.

nyse_nationalequities_binarygateway_pillarstream_v6_1.bulk_cancel_request_message = {}

-- Read runtime size of: Bulk Cancel Request Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.bulk_cancel_request_message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Seq Msg Length
  local seq_msg_length = buffer(offset - 2, 2):le_uint()

  return seq_msg_length - 4
end

-- Display: Bulk Cancel Request Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.bulk_cancel_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Bulk Cancel Request Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.bulk_cancel_request_message.fields = function(buffer, offset, packet, parent, size_of_bulk_cancel_request_message)
  local index = offset

  -- Symbol Id: u32
  index, symbol_id = nyse_nationalequities_binarygateway_pillarstream_v6_1.symbol_id.dissect(buffer, index, packet, parent)

  -- Mpid: zchar(4)
  index, mpid = nyse_nationalequities_binarygateway_pillarstream_v6_1.mpid.dissect(buffer, index, packet, parent)

  -- Mmid: u32
  index, mmid = nyse_nationalequities_binarygateway_pillarstream_v6_1.mmid.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: u64
  index, cl_ord_id = nyse_nationalequities_binarygateway_pillarstream_v6_1.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Deliver To Comp Id: zchar(5)
  index, deliver_to_comp_id = nyse_nationalequities_binarygateway_pillarstream_v6_1.deliver_to_comp_id.dissect(buffer, index, packet, parent)

  -- Bulk Cancel Type: u8
  index, bulk_cancel_type = nyse_nationalequities_binarygateway_pillarstream_v6_1.bulk_cancel_type.dissect(buffer, index, packet, parent)

  -- Side: u8
  index, side = nyse_nationalequities_binarygateway_pillarstream_v6_1.side.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Bulk Cancel Request Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.bulk_cancel_request_message.dissect = function(buffer, offset, packet, parent, size_of_bulk_cancel_request_message)
  local size_of_bulk_cancel_request_message = nyse_nationalequities_binarygateway_pillarstream_v6_1.bulk_cancel_request_message.size(buffer, offset)
  local index = offset + size_of_bulk_cancel_request_message

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.bulk_cancel_request_message, buffer(offset, 0))
    local current = nyse_nationalequities_binarygateway_pillarstream_v6_1.bulk_cancel_request_message.fields(buffer, offset, packet, parent, size_of_bulk_cancel_request_message)
    tree.set_len(parent, size_of_bulk_cancel_request_message)
    local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.bulk_cancel_request_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nyse_nationalequities_binarygateway_pillarstream_v6_1.bulk_cancel_request_message.fields(buffer, offset, packet, parent, size_of_bulk_cancel_request_message)

    return index
  end
end

-- ***********************************************************************
-- Order Modify Request Message: This message is used to reduce the total order quantity or change
-- the side of an existing order between Sell, Sell Short, and Sell Short Exempt while preserving
-- the order’s ranking and original OrderID. The modified order receives a new ClOrdID equal to the
-- ClOrdID of the Modify Request. Reducing the total quantity to 0 will cancel the order.

nyse_nationalequities_binarygateway_pillarstream_v6_1.order_modify_request_message = {}

-- Read runtime size of: Order Modify Request Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.order_modify_request_message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Seq Msg Length
  local seq_msg_length = buffer(offset - 2, 2):le_uint()

  return seq_msg_length - 4
end

-- Display: Order Modify Request Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.order_modify_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Modify Request Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.order_modify_request_message.fields = function(buffer, offset, packet, parent, size_of_order_modify_request_message)
  local index = offset

  -- Symbol Id: u32
  index, symbol_id = nyse_nationalequities_binarygateway_pillarstream_v6_1.symbol_id.dissect(buffer, index, packet, parent)

  -- Mpid: zchar(4)
  index, mpid = nyse_nationalequities_binarygateway_pillarstream_v6_1.mpid.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: u64
  index, cl_ord_id = nyse_nationalequities_binarygateway_pillarstream_v6_1.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Orig Cl Ord Id: u64
  index, orig_cl_ord_id = nyse_nationalequities_binarygateway_pillarstream_v6_1.orig_cl_ord_id.dissect(buffer, index, packet, parent)

  -- Order Qty: u32
  index, order_qty = nyse_nationalequities_binarygateway_pillarstream_v6_1.order_qty.dissect(buffer, index, packet, parent)

  -- Side: u8
  index, side = nyse_nationalequities_binarygateway_pillarstream_v6_1.side.dissect(buffer, index, packet, parent)

  -- Locate Reqd U 81: u8
  index, locate_reqd_u_81 = nyse_nationalequities_binarygateway_pillarstream_v6_1.locate_reqd_u_81.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Modify Request Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.order_modify_request_message.dissect = function(buffer, offset, packet, parent, size_of_order_modify_request_message)
  local size_of_order_modify_request_message = nyse_nationalequities_binarygateway_pillarstream_v6_1.order_modify_request_message.size(buffer, offset)
  local index = offset + size_of_order_modify_request_message

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.order_modify_request_message, buffer(offset, 0))
    local current = nyse_nationalequities_binarygateway_pillarstream_v6_1.order_modify_request_message.fields(buffer, offset, packet, parent, size_of_order_modify_request_message)
    tree.set_len(parent, size_of_order_modify_request_message)
    local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.order_modify_request_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nyse_nationalequities_binarygateway_pillarstream_v6_1.order_modify_request_message.fields(buffer, offset, packet, parent, size_of_order_modify_request_message)

    return index
  end
end

-- ***********************************************************************
-- Order Cancel Request Message: This message is used to cancel a single targeted order. Populate
-- the field OrigClOrdID with the ClOrdID of the order intended for cancellation.

nyse_nationalequities_binarygateway_pillarstream_v6_1.order_cancel_request_message = {}

-- Read runtime size of: Order Cancel Request Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.order_cancel_request_message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Seq Msg Length
  local seq_msg_length = buffer(offset - 2, 2):le_uint()

  return seq_msg_length - 4
end

-- Display: Order Cancel Request Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.order_cancel_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Cancel Request Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.order_cancel_request_message.fields = function(buffer, offset, packet, parent, size_of_order_cancel_request_message)
  local index = offset

  -- Symbol Id: u32
  index, symbol_id = nyse_nationalequities_binarygateway_pillarstream_v6_1.symbol_id.dissect(buffer, index, packet, parent)

  -- Mpid: zchar(4)
  index, mpid = nyse_nationalequities_binarygateway_pillarstream_v6_1.mpid.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: u64
  index, cl_ord_id = nyse_nationalequities_binarygateway_pillarstream_v6_1.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Orig Cl Ord Id: u64
  index, orig_cl_ord_id = nyse_nationalequities_binarygateway_pillarstream_v6_1.orig_cl_ord_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Cancel Request Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.order_cancel_request_message.dissect = function(buffer, offset, packet, parent, size_of_order_cancel_request_message)
  local size_of_order_cancel_request_message = nyse_nationalequities_binarygateway_pillarstream_v6_1.order_cancel_request_message.size(buffer, offset)
  local index = offset + size_of_order_cancel_request_message

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.order_cancel_request_message, buffer(offset, 0))
    local current = nyse_nationalequities_binarygateway_pillarstream_v6_1.order_cancel_request_message.fields(buffer, offset, packet, parent, size_of_order_cancel_request_message)
    tree.set_len(parent, size_of_order_cancel_request_message)
    local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.order_cancel_request_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nyse_nationalequities_binarygateway_pillarstream_v6_1.order_cancel_request_message.fields(buffer, offset, packet, parent, size_of_order_cancel_request_message)

    return index
  end
end

-- ***********************************************************************
-- New Order Single And Cancel Replace Request Message: This message type is used as both a New
-- Order message or a Cancel/Replacement message

nyse_nationalequities_binarygateway_pillarstream_v6_1.new_order_single_and_cancel_replace_request_message = {}

-- Read runtime size of: New Order Single And Cancel Replace Request Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.new_order_single_and_cancel_replace_request_message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Seq Msg Length
  local seq_msg_length = buffer(offset - 2, 2):le_uint()

  return seq_msg_length - 4
end

-- Display: New Order Single And Cancel Replace Request Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.new_order_single_and_cancel_replace_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: New Order Single And Cancel Replace Request Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.new_order_single_and_cancel_replace_request_message.fields = function(buffer, offset, packet, parent, size_of_new_order_single_and_cancel_replace_request_message)
  local index = offset

  -- Symbol Id: u32
  index, symbol_id = nyse_nationalequities_binarygateway_pillarstream_v6_1.symbol_id.dissect(buffer, index, packet, parent)

  -- Mpid: zchar(4)
  index, mpid = nyse_nationalequities_binarygateway_pillarstream_v6_1.mpid.dissect(buffer, index, packet, parent)

  -- Mmid: u32
  index, mmid = nyse_nationalequities_binarygateway_pillarstream_v6_1.mmid.dissect(buffer, index, packet, parent)

  -- MPSubID 1: char
  index, mpsubid_1 = nyse_nationalequities_binarygateway_pillarstream_v6_1.mpsubid_1.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: u64
  index, cl_ord_id = nyse_nationalequities_binarygateway_pillarstream_v6_1.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Orig Cl Ord Id: u64
  index, orig_cl_ord_id = nyse_nationalequities_binarygateway_pillarstream_v6_1.orig_cl_ord_id.dissect(buffer, index, packet, parent)

  -- Bitfield Order Instructions: Struct of 18 fields
  index, bitfield_order_instructions = nyse_nationalequities_binarygateway_pillarstream_v6_1.bitfield_order_instructions.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = nyse_nationalequities_binarygateway_pillarstream_v6_1.price.dissect(buffer, index, packet, parent)

  -- Order Qty: u32
  index, order_qty = nyse_nationalequities_binarygateway_pillarstream_v6_1.order_qty.dissect(buffer, index, packet, parent)

  -- Min Qty: u32
  index, min_qty = nyse_nationalequities_binarygateway_pillarstream_v6_1.min_qty.dissect(buffer, index, packet, parent)

  -- User Data: zchar(8)
  index, user_data = nyse_nationalequities_binarygateway_pillarstream_v6_1.user_data.dissect(buffer, index, packet, parent)

  -- Dependency element: Seq Msg Length
  local seq_msg_length = buffer(offset - 2, 2):le_uint()

  -- Runtime optional field: Optional Order Add On
  local optional_order_add_on = nil

  local optional_order_add_on_exists = seq_msg_length == 106

  if optional_order_add_on_exists then
    index, optional_order_add_on = nyse_nationalequities_binarygateway_pillarstream_v6_1.optional_order_add_on.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Optional Routing Strategy Add On
  local optional_routing_strategy_add_on = nil

  local optional_routing_strategy_add_on_exists = seq_msg_length == 97

  if optional_routing_strategy_add_on_exists then
    index, optional_routing_strategy_add_on = nyse_nationalequities_binarygateway_pillarstream_v6_1.optional_routing_strategy_add_on.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Optional Settlement Type Add On
  local optional_settlement_type_add_on = nil

  local optional_settlement_type_add_on_exists = seq_msg_length == 70

  if optional_settlement_type_add_on_exists then
    index, optional_settlement_type_add_on = nyse_nationalequities_binarygateway_pillarstream_v6_1.optional_settlement_type_add_on.dissect(buffer, index, packet, parent)
  end

  return index
end

-- Dissect: New Order Single And Cancel Replace Request Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.new_order_single_and_cancel_replace_request_message.dissect = function(buffer, offset, packet, parent, size_of_new_order_single_and_cancel_replace_request_message)
  local size_of_new_order_single_and_cancel_replace_request_message = nyse_nationalequities_binarygateway_pillarstream_v6_1.new_order_single_and_cancel_replace_request_message.size(buffer, offset)
  local index = offset + size_of_new_order_single_and_cancel_replace_request_message

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.new_order_single_and_cancel_replace_request_message, buffer(offset, 0))
    local current = nyse_nationalequities_binarygateway_pillarstream_v6_1.new_order_single_and_cancel_replace_request_message.fields(buffer, offset, packet, parent, size_of_new_order_single_and_cancel_replace_request_message)
    tree.set_len(parent, size_of_new_order_single_and_cancel_replace_request_message)
    local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.new_order_single_and_cancel_replace_request_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nyse_nationalequities_binarygateway_pillarstream_v6_1.new_order_single_and_cancel_replace_request_message.fields(buffer, offset, packet, parent, size_of_new_order_single_and_cancel_replace_request_message)

    return index
  end
end

-- ***********************************************************************
-- Sequenced Filler Message: This message type is used to increase the next expected sequence number
-- of a TG stream by 1 on a given gateway session.

nyse_nationalequities_binarygateway_pillarstream_v6_1.sequenced_filler_message = {}

-- Display: Sequenced Filler Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.sequenced_filler_message.display = function(packet, parent, length)
  return "Sequenced Filler Message"
end


-- Dissect: Sequenced Filler Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.sequenced_filler_message.dissect = function(buffer, offset, packet, parent)
  local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.sequenced_filler_message.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Session Configuration Request Message: This message may be sent by the firm to change their
-- configuration settings for a given gateway session, as defined by its Username). If accepted by
-- the gateway, the updated settings will be applied on a go forward basis only.

nyse_nationalequities_binarygateway_pillarstream_v6_1.session_configuration_request_message = {}

-- Read runtime size of: Session Configuration Request Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.session_configuration_request_message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Seq Msg Length
  local seq_msg_length = buffer(offset - 2, 2):le_uint()

  return seq_msg_length - 4
end

-- Display: Session Configuration Request Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.session_configuration_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Session Configuration Request Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.session_configuration_request_message.fields = function(buffer, offset, packet, parent, size_of_session_configuration_request_message)
  local index = offset

  -- Username: char(16)
  index, username = nyse_nationalequities_binarygateway_pillarstream_v6_1.username.dissect(buffer, index, packet, parent)

  -- Cancel On Disconnect: u8
  index, cancel_on_disconnect = nyse_nationalequities_binarygateway_pillarstream_v6_1.cancel_on_disconnect.dissect(buffer, index, packet, parent)

  -- Throttle Preference: u8
  index, throttle_preference = nyse_nationalequities_binarygateway_pillarstream_v6_1.throttle_preference.dissect(buffer, index, packet, parent)

  -- Self Trade Prevention: u8
  index, self_trade_prevention = nyse_nationalequities_binarygateway_pillarstream_v6_1.self_trade_prevention.dissect(buffer, index, packet, parent)

  -- Order Priority Update Ack Subscription: u8
  index, order_priority_update_ack_subscription = nyse_nationalequities_binarygateway_pillarstream_v6_1.order_priority_update_ack_subscription.dissect(buffer, index, packet, parent)

  -- Bold Designation: u8
  index, bold_designation = nyse_nationalequities_binarygateway_pillarstream_v6_1.bold_designation.dissect(buffer, index, packet, parent)

  -- Reserved 49: zchar(49)
  if show.padding then
    index, reserved_49 = nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_49.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_49.size
  end

  return index
end

-- Dissect: Session Configuration Request Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.session_configuration_request_message.dissect = function(buffer, offset, packet, parent, size_of_session_configuration_request_message)
  local size_of_session_configuration_request_message = nyse_nationalequities_binarygateway_pillarstream_v6_1.session_configuration_request_message.size(buffer, offset)
  local index = offset + size_of_session_configuration_request_message

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.session_configuration_request_message, buffer(offset, 0))
    local current = nyse_nationalequities_binarygateway_pillarstream_v6_1.session_configuration_request_message.fields(buffer, offset, packet, parent, size_of_session_configuration_request_message)
    tree.set_len(parent, size_of_session_configuration_request_message)
    local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.session_configuration_request_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nyse_nationalequities_binarygateway_pillarstream_v6_1.session_configuration_request_message.fields(buffer, offset, packet, parent, size_of_session_configuration_request_message)

    return index
  end
end

-- ***********************************************************************
-- Client Sequenced Message: Branch

nyse_nationalequities_binarygateway_pillarstream_v6_1.client_sequenced_message = {}

-- Dissect: Client Sequenced Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.client_sequenced_message.dissect = function(buffer, offset, packet, parent, seq_msg_type)
  -- Dissect Session Configuration Request Message
  if seq_msg_type == 0x0220 then
    return nyse_nationalequities_binarygateway_pillarstream_v6_1.session_configuration_request_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Sequenced Filler Message
  if seq_msg_type == 0x0282 then
    return nyse_nationalequities_binarygateway_pillarstream_v6_1.sequenced_filler_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect New Order Single And Cancel Replace Request Message
  if seq_msg_type == 0x0240 then
    return nyse_nationalequities_binarygateway_pillarstream_v6_1.new_order_single_and_cancel_replace_request_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Order Cancel Request Message
  if seq_msg_type == 0x0280 then
    return nyse_nationalequities_binarygateway_pillarstream_v6_1.order_cancel_request_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Order Modify Request Message
  if seq_msg_type == 0x0270 then
    return nyse_nationalequities_binarygateway_pillarstream_v6_1.order_modify_request_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Bulk Cancel Request Message
  if seq_msg_type == 0x0281 then
    return nyse_nationalequities_binarygateway_pillarstream_v6_1.bulk_cancel_request_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Symbol Subscription Request Message
  if seq_msg_type == 0x0346 then
    return nyse_nationalequities_binarygateway_pillarstream_v6_1.symbol_subscription_request_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Tg Begin Message
  if seq_msg_type == 0x0343 then
    return nyse_nationalequities_binarygateway_pillarstream_v6_1.tg_begin_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Tg End Message
  if seq_msg_type == 0x0344 then
    return nyse_nationalequities_binarygateway_pillarstream_v6_1.tg_end_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Manual Action Response Message
  if seq_msg_type == 0x0354 then
    return nyse_nationalequities_binarygateway_pillarstream_v6_1.manual_action_response_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Risk Limit Update Request Message
  if seq_msg_type == 0x0330 then
    return nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_limit_update_request_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Risk Action Request Message
  if seq_msg_type == 0x0331 then
    return nyse_nationalequities_binarygateway_pillarstream_v6_1.risk_action_request_message.dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Client Seq Msg: Used to transmit a stream message

nyse_nationalequities_binarygateway_pillarstream_v6_1.client_seq_msg = {}

-- Read runtime size of: Client Seq Msg
nyse_nationalequities_binarygateway_pillarstream_v6_1.client_seq_msg.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Msg Length
  local msg_length = buffer(offset + 2, 2):le_uint()

  return msg_length
end

-- Display: Client Seq Msg
nyse_nationalequities_binarygateway_pillarstream_v6_1.client_seq_msg.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Seq Msg
nyse_nationalequities_binarygateway_pillarstream_v6_1.client_seq_msg.fields = function(buffer, offset, packet, parent, size_of_client_seq_msg)
  local index = offset

  -- Msg Header: Struct of 2 fields
  index, msg_header = nyse_nationalequities_binarygateway_pillarstream_v6_1.msg_header.dissect(buffer, index, packet, parent)

  -- Seq Msg Id: Struct of 2 fields
  index, seq_msg_id = nyse_nationalequities_binarygateway_pillarstream_v6_1.seq_msg_id.dissect(buffer, index, packet, parent)

  -- Reserved 4: u32
  if show.padding then
    index, reserved_4 = nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_nationalequities_binarygateway_pillarstream_v6_1.reserved_4.size
  end

  -- Timestamp: 8 Byte Unsigned Fixed Width Integer
  index, timestamp = nyse_nationalequities_binarygateway_pillarstream_v6_1.timestamp.dissect(buffer, index, packet, parent)

  -- Seq Msg Header: Struct of 2 fields
  index, seq_msg_header = nyse_nationalequities_binarygateway_pillarstream_v6_1.seq_msg_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Seq Msg Type
  local seq_msg_type = buffer(index - 4, 2):le_uint()

  -- Client Sequenced Message: Runtime Type with 12 branches
  index = nyse_nationalequities_binarygateway_pillarstream_v6_1.client_sequenced_message.dissect(buffer, index, packet, parent, seq_msg_type)

  return index
end

-- Dissect: Client Seq Msg
nyse_nationalequities_binarygateway_pillarstream_v6_1.client_seq_msg.dissect = function(buffer, offset, packet, parent, size_of_client_seq_msg)
  local size_of_client_seq_msg = nyse_nationalequities_binarygateway_pillarstream_v6_1.client_seq_msg.size(buffer, offset)
  local index = offset + size_of_client_seq_msg

  -- Optionally add group/struct element to protocol tree
  if show.session_messages then
    parent = tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.client_seq_msg, buffer(offset, 0))
    local current = nyse_nationalequities_binarygateway_pillarstream_v6_1.client_seq_msg.fields(buffer, offset, packet, parent, size_of_client_seq_msg)
    tree.set_len(parent, size_of_client_seq_msg)
    local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.client_seq_msg.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nyse_nationalequities_binarygateway_pillarstream_v6_1.client_seq_msg.fields(buffer, offset, packet, parent, size_of_client_seq_msg)

    return index
  end
end

-- ***********************************************************************
-- Close: Request close stream

nyse_nationalequities_binarygateway_pillarstream_v6_1.close = {}

-- Read runtime size of: Close
nyse_nationalequities_binarygateway_pillarstream_v6_1.close.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Msg Length
  local msg_length = buffer(offset + 2, 2):le_uint()

  return msg_length
end

-- Display: Close
nyse_nationalequities_binarygateway_pillarstream_v6_1.close.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Close
nyse_nationalequities_binarygateway_pillarstream_v6_1.close.fields = function(buffer, offset, packet, parent, size_of_close)
  local index = offset

  -- Msg Header: Struct of 2 fields
  index, msg_header = nyse_nationalequities_binarygateway_pillarstream_v6_1.msg_header.dissect(buffer, index, packet, parent)

  -- Stream Id: Struct of 2 fields
  index, stream_id = nyse_nationalequities_binarygateway_pillarstream_v6_1.stream_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Close
nyse_nationalequities_binarygateway_pillarstream_v6_1.close.dissect = function(buffer, offset, packet, parent, size_of_close)
  local size_of_close = nyse_nationalequities_binarygateway_pillarstream_v6_1.close.size(buffer, offset)
  local index = offset + size_of_close

  -- Optionally add group/struct element to protocol tree
  if show.session_messages then
    parent = tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.close, buffer(offset, 0))
    local current = nyse_nationalequities_binarygateway_pillarstream_v6_1.close.fields(buffer, offset, packet, parent, size_of_close)
    tree.set_len(parent, size_of_close)
    local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.close.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nyse_nationalequities_binarygateway_pillarstream_v6_1.close.fields(buffer, offset, packet, parent, size_of_close)

    return index
  end
end

-- ***********************************************************************
-- Open: Request open a stream for reading or writing

nyse_nationalequities_binarygateway_pillarstream_v6_1.open = {}

-- Read runtime size of: Open
nyse_nationalequities_binarygateway_pillarstream_v6_1.open.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Msg Length
  local msg_length = buffer(offset + 2, 2):le_uint()

  return msg_length
end

-- Display: Open
nyse_nationalequities_binarygateway_pillarstream_v6_1.open.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Open
nyse_nationalequities_binarygateway_pillarstream_v6_1.open.fields = function(buffer, offset, packet, parent, size_of_open)
  local index = offset

  -- Msg Header: Struct of 2 fields
  index, msg_header = nyse_nationalequities_binarygateway_pillarstream_v6_1.msg_header.dissect(buffer, index, packet, parent)

  -- Stream Id: Struct of 2 fields
  index, stream_id = nyse_nationalequities_binarygateway_pillarstream_v6_1.stream_id.dissect(buffer, index, packet, parent)

  -- Start Seq: 8 Byte Unsigned Fixed Width Integer
  index, start_seq = nyse_nationalequities_binarygateway_pillarstream_v6_1.start_seq.dissect(buffer, index, packet, parent)

  -- End Seq: 8 Byte Unsigned Fixed Width Integer
  index, end_seq = nyse_nationalequities_binarygateway_pillarstream_v6_1.end_seq.dissect(buffer, index, packet, parent)

  -- Access: 1 Byte Unsigned Fixed Width Integer
  index, access = nyse_nationalequities_binarygateway_pillarstream_v6_1.access.dissect(buffer, index, packet, parent)

  -- Mode: 1 Byte Unsigned Fixed Width Integer
  index, mode = nyse_nationalequities_binarygateway_pillarstream_v6_1.mode.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Open
nyse_nationalequities_binarygateway_pillarstream_v6_1.open.dissect = function(buffer, offset, packet, parent, size_of_open)
  local size_of_open = nyse_nationalequities_binarygateway_pillarstream_v6_1.open.size(buffer, offset)
  local index = offset + size_of_open

  -- Optionally add group/struct element to protocol tree
  if show.session_messages then
    parent = tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.open, buffer(offset, 0))
    local current = nyse_nationalequities_binarygateway_pillarstream_v6_1.open.fields(buffer, offset, packet, parent, size_of_open)
    tree.set_len(parent, size_of_open)
    local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.open.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nyse_nationalequities_binarygateway_pillarstream_v6_1.open.fields(buffer, offset, packet, parent, size_of_open)

    return index
  end
end

-- ***********************************************************************
-- Login Message: Client must send Login before any other message

nyse_nationalequities_binarygateway_pillarstream_v6_1.login_message = {}

-- Read runtime size of: Login Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.login_message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Msg Length
  local msg_length = buffer(offset + 2, 2):le_uint()

  return msg_length
end

-- Display: Login Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.login_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.login_message.fields = function(buffer, offset, packet, parent, size_of_login_message)
  local index = offset

  -- Msg Header: Struct of 2 fields
  index, msg_header = nyse_nationalequities_binarygateway_pillarstream_v6_1.msg_header.dissect(buffer, index, packet, parent)

  -- Username: char(16)
  index, username = nyse_nationalequities_binarygateway_pillarstream_v6_1.username.dissect(buffer, index, packet, parent)

  -- Password: 32 Byte Ascii String
  index, password = nyse_nationalequities_binarygateway_pillarstream_v6_1.password.dissect(buffer, index, packet, parent)

  -- Mic: char(4)
  index, mic = nyse_nationalequities_binarygateway_pillarstream_v6_1.mic.dissect(buffer, index, packet, parent)

  -- Version: 20 Byte Ascii String
  index, version = nyse_nationalequities_binarygateway_pillarstream_v6_1.version.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.login_message.dissect = function(buffer, offset, packet, parent, size_of_login_message)
  local size_of_login_message = nyse_nationalequities_binarygateway_pillarstream_v6_1.login_message.size(buffer, offset)
  local index = offset + size_of_login_message

  -- Optionally add group/struct element to protocol tree
  if show.session_messages then
    parent = tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.fields.login_message, buffer(offset, 0))
    local current = nyse_nationalequities_binarygateway_pillarstream_v6_1.login_message.fields(buffer, offset, packet, parent, size_of_login_message)
    tree.set_len(parent, size_of_login_message)
    local display = nyse_nationalequities_binarygateway_pillarstream_v6_1.login_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nyse_nationalequities_binarygateway_pillarstream_v6_1.login_message.fields(buffer, offset, packet, parent, size_of_login_message)

    return index
  end
end

-- ***********************************************************************
-- Client Message: Branch

nyse_nationalequities_binarygateway_pillarstream_v6_1.client_message = {}

-- Dissect: Client Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.client_message.dissect = function(buffer, offset, packet, parent)
  local msg_type = buffer(offset, 2):le_uint()
  -- Dissect Login Message
  if msg_type == 0x0201 then
    return nyse_nationalequities_binarygateway_pillarstream_v6_1.login_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Heartbeat
  if msg_type == 0x0204 then
    return nyse_nationalequities_binarygateway_pillarstream_v6_1.heartbeat.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Open
  if msg_type == 0x0205 then
    return nyse_nationalequities_binarygateway_pillarstream_v6_1.open.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Close
  if msg_type == 0x0207 then
    return nyse_nationalequities_binarygateway_pillarstream_v6_1.close.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Client Seq Msg
  if msg_type == 0x0905 then
    return nyse_nationalequities_binarygateway_pillarstream_v6_1.client_seq_msg.dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Client Pillar Message: Pillar Stream message sent by the member firm

nyse_nationalequities_binarygateway_pillarstream_v6_1.client_pillar_message = {}

-- Verify required size of Tcp packet
nyse_nationalequities_binarygateway_pillarstream_v6_1.client_pillar_message.requiredsize = function(buffer)
  return buffer:len() >= nyse_nationalequities_binarygateway_pillarstream_v6_1.msg_type.size
end

-- Dissect Client Pillar Message
nyse_nationalequities_binarygateway_pillarstream_v6_1.client_pillar_message.dissect = function(buffer, packet, parent)
  local index = 0

  -- Client Message: Runtime Type with 5 branches
  index = nyse_nationalequities_binarygateway_pillarstream_v6_1.client_message.dissect(buffer, index, packet, parent)

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.init()
end

-- Connection roles for Nyse NationalEquities BinaryGateway PillarStream 6.1: Client is the initiator, Server is the acceptor
-- Initiator endpoint of each conversation, recorded from its first frame
local initiators = {}

-- Conversations whose first frame proved to be the acceptor's: the heuristic swaps the sides
local swapped = {}

-- Endpoint key of an address and port
local function endpoint(address, port)
  return tostring(address)..":"..tostring(port)
end


-- Conversation key, the same in both directions
local function conversation(packet)
  local source = endpoint(packet.src, packet.src_port)
  local destination = endpoint(packet.dst, packet.dst_port)

  if source < destination then
    return source.." "..destination
  end

  return destination.." "..source
end


-- Connection role of the frame's sender
nyse_nationalequities_binarygateway_pillarstream_v6_1.role = function(packet, buffer)
  if omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.prefs.assume_role == 1 then
    return "initiator"
  end

  if omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.prefs.assume_role == 2 then
    return "acceptor"
  end

  local acceptor_port = omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.prefs.acceptor_port

  if acceptor_port ~= 0 and packet.dst_port == acceptor_port then
    return "initiator"
  end

  if acceptor_port ~= 0 and packet.src_port == acceptor_port then
    return "acceptor"
  end

  local key = conversation(packet)
  local sender = endpoint(packet.src, packet.src_port)

  if initiators[key] == nil then
    initiators[key] = sender

    -- A first frame only the acceptor's messages match: the acceptor spoke first
    if buffer ~= nil and not nyse_nationalequities_binarygateway_pillarstream_v6_1.client_pillar_message.fingerprint(buffer) and nyse_nationalequities_binarygateway_pillarstream_v6_1.server_pillar_message.fingerprint(buffer) then
      swapped[key] = true
    end
  end

  local sender_initiated = initiators[key] == sender

  if omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.prefs.swap_sides then
    sender_initiated = not sender_initiated
  end

  if swapped[key] then
    sender_initiated = not sender_initiated
  end

  if sender_initiated then
    return "initiator"
  end

  return "acceptor"
end


-- Swap the resolved sides of the frame's conversation
nyse_nationalequities_binarygateway_pillarstream_v6_1.swap = function(packet)
  local key = conversation(packet)
  swapped[key] = not swapped[key]
end


-- Dissector for Nyse NationalEquities BinaryGateway PillarStream 6.1
function omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.name

  local role = nyse_nationalequities_binarygateway_pillarstream_v6_1.role(packet, buffer)

  if role == "initiator" then
    local length = buffer:len()
    local index = 0

    -- Dissect each message the segment carries
    while index < length do
      local remaining = length - index

      -- The message length lives in the header: wait for the header before reading it
      if remaining < nyse_nationalequities_binarygateway_pillarstream_v6_1.msg_header.size then
        packet.desegment_offset = index
        packet.desegment_len = DESEGMENT_ONE_MORE_SEGMENT
        return length
      end

      local size = buffer(index + 2, 2):le_uint()
      -- Stop where the size cannot hold what it is read from: no message after it can be found
      if size < 4 then
        parent:add_proto_expert_info(omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.experts.msg_length_too_small, "Client Pillar Message of "..size.." bytes ends inside its Msg Header")
        return length
      end

      -- A message split across segments: ask TCP for exactly the bytes still missing
      if remaining < size then
        packet.desegment_offset = index
        packet.desegment_len = size - remaining
        return length
      end

      local protocol = tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1, buffer(index, size), omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.description, "("..size.." Bytes)")
      nyse_nationalequities_binarygateway_pillarstream_v6_1.client_pillar_message.dissect(buffer(index, size):tvb(), packet, protocol)
      tree.set_len(protocol, size)
      index = index + size
    end

    return index
  end

  local length = buffer:len()
  local index = 0

  -- Dissect each message the segment carries
  while index < length do
    local remaining = length - index

    -- The message length lives in the header: wait for the header before reading it
    if remaining < nyse_nationalequities_binarygateway_pillarstream_v6_1.msg_header.size then
      packet.desegment_offset = index
      packet.desegment_len = DESEGMENT_ONE_MORE_SEGMENT
      return length
    end

    local size = buffer(index + 2, 2):le_uint()
    -- Stop where the size cannot hold what it is read from: no message after it can be found
    if size < 4 then
      parent:add_proto_expert_info(omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.experts.msg_length_too_small, "Server Pillar Message of "..size.." bytes ends inside its Msg Header")
      return length
    end

    -- A message split across segments: ask TCP for exactly the bytes still missing
    if remaining < size then
      packet.desegment_offset = index
      packet.desegment_len = size - remaining
      return length
    end

    local protocol = tree.add(parent, omi_nyse_nationalequities_binarygateway_pillarstream_v6_1, buffer(index, size), omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.description, "("..size.." Bytes)")
    nyse_nationalequities_binarygateway_pillarstream_v6_1.server_pillar_message.dissect(buffer(index, size):tvb(), packet, protocol)
    tree.set_len(protocol, size)
    index = index + size
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Client Pillar Message: would its message dispatch accept this frame?
nyse_nationalequities_binarygateway_pillarstream_v6_1.client_pillar_message.fingerprint = function(buffer)
  if buffer:len() < 2 then
    return false
  end

  local msg_type = buffer(0, 2):le_uint()

  -- Login Message
  if msg_type == 0x0201 then
    return true
  end

  -- Heartbeat
  if msg_type == 0x0204 then
    return true
  end

  -- Open
  if msg_type == 0x0205 then
    return true
  end

  -- Close
  if msg_type == 0x0207 then
    return true
  end

  -- Client Seq Msg: carries the application messages, which tell this protocol from others sharing the session framing
  if msg_type == 0x0905 then
    if buffer:len() < 34 then
      return false
    end

    local seq_msg_type = buffer(32, 2):le_uint()

    -- Session Configuration Request Message
    if seq_msg_type == 0x0220 then
      return true
    end

    -- Sequenced Filler Message
    if seq_msg_type == 0x0282 then
      return true
    end

    -- New Order Single And Cancel Replace Request Message
    if seq_msg_type == 0x0240 then
      return true
    end

    -- Order Cancel Request Message
    if seq_msg_type == 0x0280 then
      return true
    end

    -- Order Modify Request Message
    if seq_msg_type == 0x0270 then
      return true
    end

    -- Bulk Cancel Request Message
    if seq_msg_type == 0x0281 then
      return true
    end

    -- Symbol Subscription Request Message
    if seq_msg_type == 0x0346 then
      return true
    end

    -- Tg Begin Message
    if seq_msg_type == 0x0343 then
      return true
    end

    -- Tg End Message
    if seq_msg_type == 0x0344 then
      return true
    end

    -- Manual Action Response Message
    if seq_msg_type == 0x0354 then
      return true
    end

    -- Risk Limit Update Request Message
    if seq_msg_type == 0x0330 then
      return true
    end

    -- Risk Action Request Message
    if seq_msg_type == 0x0331 then
      return true
    end

    return false
  end

  return false
end

-- Fingerprint of Server Pillar Message: would its message dispatch accept this frame?
nyse_nationalequities_binarygateway_pillarstream_v6_1.server_pillar_message.fingerprint = function(buffer)
  if buffer:len() < 2 then
    return false
  end

  local msg_type = buffer(0, 2):le_uint()

  -- Login Response
  if msg_type == 0x0202 then
    return true
  end

  -- Stream Avail
  if msg_type == 0x0203 then
    return true
  end

  -- Heartbeat
  if msg_type == 0x0204 then
    return true
  end

  -- Open Response
  if msg_type == 0x0206 then
    return true
  end

  -- Close Response
  if msg_type == 0x0208 then
    return true
  end

  -- Server Seq Msg: carries the application messages, which tell this protocol from others sharing the session framing
  if msg_type == 0x0905 then
    if buffer:len() < 34 then
      return false
    end

    local seq_msg_type = buffer(32, 2):le_uint()

    -- Equities Symbol Reference Data Message
    if seq_msg_type == 0x0232 then
      return true
    end

    -- Dmm Symbol Reference Data Message
    if seq_msg_type == 0x0832 then
      return true
    end

    -- Minimum Price Variant Class Reference Data Message
    if seq_msg_type == 0x0230 then
      return true
    end

    -- Minimum Price Variant Level Reference Data Message
    if seq_msg_type == 0x0231 then
      return true
    end

    -- Mpid Configuration Message
    if seq_msg_type == 0x0272 then
      return true
    end

    -- Mmid Configuration Message
    if seq_msg_type == 0x0273 then
      return true
    end

    -- Session Configuration Acknowledgement Message
    if seq_msg_type == 0x0221 then
      return true
    end

    -- Order And Cancel Replace Acknowledgement Message
    if seq_msg_type == 0x0260 then
      return true
    end

    -- Order Modify Cancel Request Acknowledgment And Urout Message
    if seq_msg_type == 0x0271 then
      return true
    end

    -- Order Priority Update Acknowledgment Message
    if seq_msg_type == 0x0262 then
      return true
    end

    -- Execution Report Message
    if seq_msg_type == 0x0290 then
      return true
    end

    -- Trade Bust Correct Message
    if seq_msg_type == 0x0292 then
      return true
    end

    -- Application Layer Reject Message
    if seq_msg_type == 0x0263 then
      return true
    end

    -- Symbol Subscription Acknowledgement Message
    if seq_msg_type == 0x0347 then
      return true
    end

    -- Gt Begin Message
    if seq_msg_type == 0x0349 then
      return true
    end

    -- Gt End Message
    if seq_msg_type == 0x0350 then
      return true
    end

    -- Auction Price Data Message
    if seq_msg_type == 0x0352 then
      return true
    end

    -- Auction Request Message
    if seq_msg_type == 0x0348 then
      return true
    end

    -- Manual Action Request Message
    if seq_msg_type == 0x0353 then
      return true
    end

    -- Risk Control Acknowledgement Message
    if seq_msg_type == 0x0332 then
      return true
    end

    -- Risk Control Alert Message
    if seq_msg_type == 0x0333 then
      return true
    end

    return false
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Nyse NationalEquities BinaryGateway PillarStream 6.1 (Tcp)
local function omi_nyse_nationalequities_binarygateway_pillarstream_v6_1_tcp_initiator_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nyse_nationalequities_binarygateway_pillarstream_v6_1.client_pillar_message.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp client pillar message message dispatch
  if not nyse_nationalequities_binarygateway_pillarstream_v6_1.client_pillar_message.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nyse_nationalequities_binarygateway_pillarstream_v6_1
  omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Nyse NationalEquities BinaryGateway PillarStream 6.1 (Tcp)
local function omi_nyse_nationalequities_binarygateway_pillarstream_v6_1_tcp_acceptor_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nyse_nationalequities_binarygateway_pillarstream_v6_1.server_pillar_message.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp server pillar message message dispatch
  if not nyse_nationalequities_binarygateway_pillarstream_v6_1.server_pillar_message.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nyse_nationalequities_binarygateway_pillarstream_v6_1
  omi_nyse_nationalequities_binarygateway_pillarstream_v6_1.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Nyse NationalEquities BinaryGateway PillarStream 6.1 (Tcp): apply the heuristic of the sender's connection role
local function omi_nyse_nationalequities_binarygateway_pillarstream_v6_1_tcp_heuristic(buffer, packet, parent)
  local role = nyse_nationalequities_binarygateway_pillarstream_v6_1.role(packet)
  local initiator = omi_nyse_nationalequities_binarygateway_pillarstream_v6_1_tcp_initiator_heuristic
  local acceptor = omi_nyse_nationalequities_binarygateway_pillarstream_v6_1_tcp_acceptor_heuristic

  local first, second = initiator, acceptor

  if role == "acceptor" then
    first, second = acceptor, initiator
  end

  if first(buffer, packet, parent) then
    return true
  end

  -- The other side may have sent this conversation's first frame: swap, and swap back if it cannot claim either
  nyse_nationalequities_binarygateway_pillarstream_v6_1.swap(packet)

  if second(buffer, packet, parent) then
    return true
  end

  nyse_nationalequities_binarygateway_pillarstream_v6_1.swap(packet)

  return false
end

-- Register Heuristics for Nyse NationalEquities BinaryGateway PillarStream 6.1
omi_nyse_nationalequities_binarygateway_pillarstream_v6_1:register_heuristic("tcp", omi_nyse_nationalequities_binarygateway_pillarstream_v6_1_tcp_heuristic)

-- Register Nyse NationalEquities BinaryGateway PillarStream 6.1 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_nyse_nationalequities_binarygateway_pillarstream_v6_1)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: New York Stock Exchange
--   Version: 6.1
--   Since: 6.0
--   Date: Tuesday, September 22, 2026
--   Specification: NYSE_Pillar_Gateway_Binary_Protocol_Specification.pdf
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
