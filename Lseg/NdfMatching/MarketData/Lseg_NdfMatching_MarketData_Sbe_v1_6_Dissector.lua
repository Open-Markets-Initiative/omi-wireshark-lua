-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Lseg NdfMatching MarketData Sbe 1.6 Protocol
local omi_lseg_ndfmatching_marketdata_sbe_v1_6 = Proto("Omi.Lseg.NdfMatching.MarketData.Sbe.v1.6", "Lseg NdfMatching MarketData Sbe 1.6")

-- Protocol table
local lseg_ndfmatching_marketdata_sbe_v1_6 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Lseg NdfMatching MarketData Sbe 1.6 Fields
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.aggressor_side = ProtoField.new("Aggressor Side", "lseg.ndfmatching.marketdata.sbe.v1.6.aggressorside", ftypes.STRING, nil, nil, nil, "AggressorSide")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.appl_id = ProtoField.new("Appl Id", "lseg.ndfmatching.marketdata.sbe.v1.6.applid", ftypes.STRING, nil, nil, nil, "ApplID")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.appl_seq_no = ProtoField.new("Appl Seq No", "lseg.ndfmatching.marketdata.sbe.v1.6.applseqno", ftypes.UINT64, nil, nil, nil, "ApplSeqNo")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.block_length = ProtoField.new("Block Length", "lseg.ndfmatching.marketdata.sbe.v1.6.blocklength", ftypes.UINT16, nil, nil, nil, "blockLength")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.book_depth_price_threshold = ProtoField.new("Book Depth Price Threshold", "lseg.ndfmatching.marketdata.sbe.v1.6.bookdepthpricethreshold", ftypes.DOUBLE, nil, nil, nil, "BookDepthPriceThreshold")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.book_state_id = ProtoField.new("Book State Id", "lseg.ndfmatching.marketdata.sbe.v1.6.bookstateid", ftypes.UINT64, nil, nil, nil, "BookStateID")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.classification = ProtoField.new("Classification", "lseg.ndfmatching.marketdata.sbe.v1.6.classification", ftypes.STRING, nil, nil, nil, "TopicMessage")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.conflation_id = ProtoField.new("Conflation Id", "lseg.ndfmatching.marketdata.sbe.v1.6.conflationid", ftypes.UINT64, nil, nil, nil, "ConflationID")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.conflation_id_optional = ProtoField.new("Conflation Id Optional", "lseg.ndfmatching.marketdata.sbe.v1.6.conflationidoptional", ftypes.UINT64, nil, nil, nil, "ConflationID")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.credentials = ProtoField.new("Credentials", "lseg.ndfmatching.marketdata.sbe.v1.6.credentials", ftypes.STRING, nil, nil, nil, "NegotiateMessage")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.credit_code = ProtoField.new("Credit Code", "lseg.ndfmatching.marketdata.sbe.v1.6.creditcode", ftypes.STRING, nil, nil, nil, "CreditCode")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.credit_state_id = ProtoField.new("Credit State Id", "lseg.ndfmatching.marketdata.sbe.v1.6.creditstateid", ftypes.UINT64, nil, nil, nil, "CreditStateID")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.currency_1 = ProtoField.new("Currency 1", "lseg.ndfmatching.marketdata.sbe.v1.6.currency1", ftypes.STRING, nil, nil, nil, "Currency1")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.currency_2 = ProtoField.new("Currency 2", "lseg.ndfmatching.marketdata.sbe.v1.6.currency2", ftypes.STRING, nil, nil, nil, "Currency2")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.decryption_key = ProtoField.new("Decryption Key", "lseg.ndfmatching.marketdata.sbe.v1.6.decryptionkey", ftypes.STRING, nil, nil, nil, "DecryptionKey data struct")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.decryption_key_data = ProtoField.new("Decryption Key Data", "lseg.ndfmatching.marketdata.sbe.v1.6.decryptionkeydata", ftypes.BYTES)
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.decryption_key_length = ProtoField.new("Decryption Key Length", "lseg.ndfmatching.marketdata.sbe.v1.6.decryptionkeylength", ftypes.UINT16)
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.depth_of_book = ProtoField.new("Depth Of Book", "lseg.ndfmatching.marketdata.sbe.v1.6.depthofbook", ftypes.UINT32, nil, nil, nil, "DepthOfBook")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.encoding_type = ProtoField.new("Encoding Type", "lseg.ndfmatching.marketdata.sbe.v1.6.encodingtype", ftypes.UINT16, nil, nil, nil, "Always Big Endian, represented by unicode char 0x5BE0")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.encrypted_payload = ProtoField.new("Encrypted Payload", "lseg.ndfmatching.marketdata.sbe.v1.6.encryptedpayload", ftypes.STRING, nil, nil, nil, "EncryptedPayload data struct")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.encrypted_payload_data = ProtoField.new("Encrypted Payload Data", "lseg.ndfmatching.marketdata.sbe.v1.6.encryptedpayloaddata", ftypes.BYTES)
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.encrypted_payload_length = ProtoField.new("Encrypted Payload Length", "lseg.ndfmatching.marketdata.sbe.v1.6.encryptedpayloadlength", ftypes.UINT16)
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.encryption_type = ProtoField.new("Encryption Type", "lseg.ndfmatching.marketdata.sbe.v1.6.encryptiontype", ftypes.UINT8, nil, nil, nil, "EncryptionType")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.ex_destination = ProtoField.new("Ex Destination", "lseg.ndfmatching.marketdata.sbe.v1.6.exdestination", ftypes.UINT8, nil, nil, nil, "ExDestination")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.fixing_date = ProtoField.new("Fixing Date", "lseg.ndfmatching.marketdata.sbe.v1.6.fixingdate", ftypes.UINT16, nil, nil, nil, "FixingDate")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.flow = ProtoField.new("Flow", "lseg.ndfmatching.marketdata.sbe.v1.6.flow", ftypes.STRING)
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.group_size_encoding = ProtoField.new("Group Size Encoding", "lseg.ndfmatching.marketdata.sbe.v1.6.groupsizeencoding", ftypes.STRING, nil, nil, nil, "groupSizeEncoding")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.iceberg_tip_delay_id = ProtoField.new("Iceberg Tip Delay Id", "lseg.ndfmatching.marketdata.sbe.v1.6.icebergtipdelayid", ftypes.STRING, nil, nil, nil, "IcebergTipDelayID")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.keep_alive_interval = ProtoField.new("Keep Alive Interval", "lseg.ndfmatching.marketdata.sbe.v1.6.keepaliveinterval", ftypes.UINT32, nil, nil, nil, "KeepAliveInterval")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.last_fragment = ProtoField.new("Last Fragment", "lseg.ndfmatching.marketdata.sbe.v1.6.lastfragment", ftypes.UINT8, nil, nil, nil, "LastFragment")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.last_rpt_requested = ProtoField.new("Last Rpt Requested", "lseg.ndfmatching.marketdata.sbe.v1.6.lastrptrequested", ftypes.UINT8, nil, nil, nil, "LastRptRequested")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.last_seq_no = ProtoField.new("Last Seq No", "lseg.ndfmatching.marketdata.sbe.v1.6.lastseqno", ftypes.UINT64, nil, nil, nil, "LastSeqNo")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.leg_id = ProtoField.new("Leg Id", "lseg.ndfmatching.marketdata.sbe.v1.6.legid", ftypes.UINT8, nil, nil, nil, "LegID")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.leg_security_id = ProtoField.new("Leg Security Id", "lseg.ndfmatching.marketdata.sbe.v1.6.legsecurityid", ftypes.STRING, nil, nil, nil, "LegSecurityID")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.leg_security_id_source = ProtoField.new("Leg Security Id Source", "lseg.ndfmatching.marketdata.sbe.v1.6.legsecurityidsource", ftypes.STRING, nil, nil, nil, "LegSecurityIDSource")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.leg_settl_date = ProtoField.new("Leg Settl Date", "lseg.ndfmatching.marketdata.sbe.v1.6.legsettldate", ftypes.UINT16, nil, nil, nil, "LegSettlDate")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.leg_settl_type = ProtoField.new("Leg Settl Type", "lseg.ndfmatching.marketdata.sbe.v1.6.legsettltype", ftypes.STRING, nil, nil, nil, "LegSettlType")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.lot_size = ProtoField.new("Lot Size", "lseg.ndfmatching.marketdata.sbe.v1.6.lotsize", ftypes.DOUBLE, nil, nil, nil, "LotSize")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.market_data_incremental_refresh_message_m_d_inc_grp_group = ProtoField.new("Market Data Incremental Refresh Message M D Inc Grp Group", "lseg.ndfmatching.marketdata.sbe.v1.6.marketdataincrementalrefreshmessagemdincgrpgroup", ftypes.STRING, nil, nil, nil, "MDIncGrp")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.market_data_incremental_refresh_message_m_d_inc_grp_groups = ProtoField.new("Market Data Incremental Refresh Message M D Inc Grp Groups", "lseg.ndfmatching.marketdata.sbe.v1.6.marketdataincrementalrefreshmessagemdincgrpgroups", ftypes.STRING, nil, nil, nil, "MDIncGrp Block")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.market_data_incremental_refresh_message_parties_group = ProtoField.new("Market Data Incremental Refresh Message Parties Group", "lseg.ndfmatching.marketdata.sbe.v1.6.marketdataincrementalrefreshmessagepartiesgroup", ftypes.STRING, nil, nil, nil, "Parties")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.market_data_incremental_refresh_message_parties_groups = ProtoField.new("Market Data Incremental Refresh Message Parties Groups", "lseg.ndfmatching.marketdata.sbe.v1.6.marketdataincrementalrefreshmessagepartiesgroups", ftypes.STRING, nil, nil, nil, "Parties Block")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.market_data_request_message_m_d_entry_type_grp_group = ProtoField.new("Market Data Request Message M D Entry Type Grp Group", "lseg.ndfmatching.marketdata.sbe.v1.6.marketdatarequestmessagemdentrytypegrpgroup", ftypes.STRING, nil, nil, nil, "MDEntryTypeGrp")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.market_data_request_message_m_d_entry_type_grp_groups = ProtoField.new("Market Data Request Message M D Entry Type Grp Groups", "lseg.ndfmatching.marketdata.sbe.v1.6.marketdatarequestmessagemdentrytypegrpgroups", ftypes.STRING, nil, nil, nil, "MDEntryTypeGrp Block")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.market_data_request_message_related_sym_grp_group = ProtoField.new("Market Data Request Message Related Sym Grp Group", "lseg.ndfmatching.marketdata.sbe.v1.6.marketdatarequestmessagerelatedsymgrpgroup", ftypes.STRING, nil, nil, nil, "RelatedSymGrp")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.market_data_request_message_related_sym_grp_groups = ProtoField.new("Market Data Request Message Related Sym Grp Groups", "lseg.ndfmatching.marketdata.sbe.v1.6.marketdatarequestmessagerelatedsymgrpgroups", ftypes.STRING, nil, nil, nil, "RelatedSymGrp Block")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.market_data_snapshot_full_refresh_message_m_d_entries_group = ProtoField.new("Market Data Snapshot Full Refresh Message M D Entries Group", "lseg.ndfmatching.marketdata.sbe.v1.6.marketdatasnapshotfullrefreshmessagemdentriesgroup", ftypes.STRING, nil, nil, nil, "MDEntries")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.market_data_snapshot_full_refresh_message_m_d_entries_groups = ProtoField.new("Market Data Snapshot Full Refresh Message M D Entries Groups", "lseg.ndfmatching.marketdata.sbe.v1.6.marketdatasnapshotfullrefreshmessagemdentriesgroups", ftypes.STRING, nil, nil, nil, "MDEntries Block")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.market_data_snapshot_full_refresh_message_parties_group = ProtoField.new("Market Data Snapshot Full Refresh Message Parties Group", "lseg.ndfmatching.marketdata.sbe.v1.6.marketdatasnapshotfullrefreshmessagepartiesgroup", ftypes.STRING, nil, nil, nil, "Parties")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.market_data_snapshot_full_refresh_message_parties_groups = ProtoField.new("Market Data Snapshot Full Refresh Message Parties Groups", "lseg.ndfmatching.marketdata.sbe.v1.6.marketdatasnapshotfullrefreshmessagepartiesgroups", ftypes.STRING, nil, nil, nil, "Parties Block")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.market_segment_id = ProtoField.new("Market Segment Id", "lseg.ndfmatching.marketdata.sbe.v1.6.marketsegmentid", ftypes.UINT8, nil, nil, nil, "MarketSegmentID")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.max_iceberg_order_tip_size = ProtoField.new("Max Iceberg Order Tip Size", "lseg.ndfmatching.marketdata.sbe.v1.6.maxicebergordertipsize", ftypes.DOUBLE, nil, nil, nil, "MaxIcebergOrderTipSize")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.max_replenish_delay = ProtoField.new("Max Replenish Delay", "lseg.ndfmatching.marketdata.sbe.v1.6.maxreplenishdelay", ftypes.INT32, nil, nil, nil, "MaxReplenishDelay")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.maximum_value = ProtoField.new("Maximum Value", "lseg.ndfmatching.marketdata.sbe.v1.6.maximumvalue", ftypes.DOUBLE, nil, nil, nil, "MaximumValue")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.md_entry_calculation_period = ProtoField.new("Md Entry Calculation Period", "lseg.ndfmatching.marketdata.sbe.v1.6.mdentrycalculationperiod", ftypes.INT32, nil, nil, nil, "MDEntryCalculationPeriod")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.md_entry_closing_time_utc = ProtoField.new("Md Entry Closing Time", "lseg.ndfmatching.marketdata.sbe.v1.6.mdentryclosingtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "MDEntryClosingTime")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.md_entry_closing_time = ProtoField.new("Md Entry Closing Time", "lseg.ndfmatching.marketdata.sbe.v1.6.mdentryclosingtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "MDEntryClosingTime")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.md_entry_id = ProtoField.new("Md Entry Id", "lseg.ndfmatching.marketdata.sbe.v1.6.mdentryid", ftypes.STRING, nil, nil, nil, "MDEntryID")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.md_entry_position_no = ProtoField.new("Md Entry Position No", "lseg.ndfmatching.marketdata.sbe.v1.6.mdentrypositionno", ftypes.UINT32, nil, nil, nil, "MDEntryPositionNo")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.md_entry_px = ProtoField.new("Md Entry Px", "lseg.ndfmatching.marketdata.sbe.v1.6.mdentrypx", ftypes.DOUBLE, nil, nil, nil, "MDEntryPx")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.md_entry_size = ProtoField.new("Md Entry Size", "lseg.ndfmatching.marketdata.sbe.v1.6.mdentrysize", ftypes.DOUBLE, nil, nil, nil, "MDEntrySize")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.md_entry_time_utc = ProtoField.new("Md Entry Time", "lseg.ndfmatching.marketdata.sbe.v1.6.mdentrytime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "MDEntryTime")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.md_entry_time = ProtoField.new("Md Entry Time", "lseg.ndfmatching.marketdata.sbe.v1.6.mdentrytime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "MDEntryTime")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.md_entry_type = ProtoField.new("Md Entry Type", "lseg.ndfmatching.marketdata.sbe.v1.6.mdentrytype", ftypes.STRING, nil, nil, nil, "MDEntryType")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.md_entry_type_optional = ProtoField.new("Md Entry Type Optional", "lseg.ndfmatching.marketdata.sbe.v1.6.mdentrytypeoptional", ftypes.STRING, nil, nil, nil, "MDEntryType")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.md_halt_reason = ProtoField.new("Md Halt Reason", "lseg.ndfmatching.marketdata.sbe.v1.6.mdhaltreason", ftypes.UINT8, nil, nil, nil, "MDHaltReason")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.md_instance_id = ProtoField.new("Md Instance Id", "lseg.ndfmatching.marketdata.sbe.v1.6.mdinstanceid", ftypes.UINT8, nil, nil, nil, "MDInstanceID")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.md_partition_id = ProtoField.new("Md Partition Id", "lseg.ndfmatching.marketdata.sbe.v1.6.mdpartitionid", ftypes.UINT8, nil, nil, nil, "MDPartitionID")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.md_price_level = ProtoField.new("Md Price Level", "lseg.ndfmatching.marketdata.sbe.v1.6.mdpricelevel", ftypes.UINT32, nil, nil, nil, "MDPriceLevel")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.md_primary_port = ProtoField.new("Md Primary Port", "lseg.ndfmatching.marketdata.sbe.v1.6.mdprimaryport", ftypes.UINT16, nil, nil, nil, "MDPrimaryPort")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.md_req_id = ProtoField.new("Md Req Id", "lseg.ndfmatching.marketdata.sbe.v1.6.mdreqid", ftypes.STRING, nil, nil, nil, "MDReqID")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.md_req_rej_reason = ProtoField.new("Md Req Rej Reason", "lseg.ndfmatching.marketdata.sbe.v1.6.mdreqrejreason", ftypes.STRING, nil, nil, nil, "MDReqRejReason data struct")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.md_req_rej_reason_data = ProtoField.new("Md Req Rej Reason Data", "lseg.ndfmatching.marketdata.sbe.v1.6.mdreqrejreasondata", ftypes.STRING)
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.md_req_rej_reason_length = ProtoField.new("Md Req Rej Reason Length", "lseg.ndfmatching.marketdata.sbe.v1.6.mdreqrejreasonlength", ftypes.UINT16)
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.md_secondary_port = ProtoField.new("Md Secondary Port", "lseg.ndfmatching.marketdata.sbe.v1.6.mdsecondaryport", ftypes.UINT16, nil, nil, nil, "MDSecondaryPort")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.md_security_trading_status = ProtoField.new("Md Security Trading Status", "lseg.ndfmatching.marketdata.sbe.v1.6.mdsecuritytradingstatus", ftypes.UINT8, nil, nil, nil, "MDSecurityTradingStatus")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.md_security_trading_status_optional = ProtoField.new("Md Security Trading Status Optional", "lseg.ndfmatching.marketdata.sbe.v1.6.mdsecuritytradingstatusoptional", ftypes.UINT8, nil, nil, nil, "MDSecurityTradingStatus")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.md_sub_book_type = ProtoField.new("Md Sub Book Type", "lseg.ndfmatching.marketdata.sbe.v1.6.mdsubbooktype", ftypes.UINT8, nil, nil, nil, "MDSubBookType")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.md_sub_book_type_optional = ProtoField.new("Md Sub Book Type Optional", "lseg.ndfmatching.marketdata.sbe.v1.6.mdsubbooktypeoptional", ftypes.UINT8, nil, nil, nil, "MDSubBookType")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.md_update_action = ProtoField.new("Md Update Action", "lseg.ndfmatching.marketdata.sbe.v1.6.mdupdateaction", ftypes.STRING, nil, nil, nil, "MDUpdateAction")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.message_event_source = ProtoField.new("Message Event Source", "lseg.ndfmatching.marketdata.sbe.v1.6.messageeventsource", ftypes.UINT8, nil, nil, nil, "MessageEventSource")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.message_length = ProtoField.new("Message Length", "lseg.ndfmatching.marketdata.sbe.v1.6.messagelength", ftypes.UINT32, nil, nil, nil, "Total message length")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.message_type = ProtoField.new("Message Type", "lseg.ndfmatching.marketdata.sbe.v1.6.messagetype", ftypes.STRING, nil, nil, nil, "MessageType")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.min_iceberg_order_tip_size = ProtoField.new("Min Iceberg Order Tip Size", "lseg.ndfmatching.marketdata.sbe.v1.6.minicebergordertipsize", ftypes.DOUBLE, nil, nil, nil, "MinIcebergOrderTipSize")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.min_qty = ProtoField.new("Min Qty", "lseg.ndfmatching.marketdata.sbe.v1.6.minqty", ftypes.DOUBLE, nil, nil, nil, "MinQty")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.min_replenish_delay = ProtoField.new("Min Replenish Delay", "lseg.ndfmatching.marketdata.sbe.v1.6.minreplenishdelay", ftypes.INT32, nil, nil, nil, "MinReplenishDelay")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.minimum_quote_life = ProtoField.new("Minimum Quote Life", "lseg.ndfmatching.marketdata.sbe.v1.6.minimumquotelife", ftypes.UINT32, nil, nil, nil, "MinimumQuoteLife")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.minimum_value = ProtoField.new("Minimum Value", "lseg.ndfmatching.marketdata.sbe.v1.6.minimumvalue", ftypes.DOUBLE, nil, nil, nil, "MinimumValue")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.new_password = ProtoField.new("New Password", "lseg.ndfmatching.marketdata.sbe.v1.6.newpassword", ftypes.STRING, nil, nil, nil, "NewPassword")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.next_seq_no = ProtoField.new("Next Seq No", "lseg.ndfmatching.marketdata.sbe.v1.6.nextseqno", ftypes.UINT64, nil, nil, nil, "NextSeqNo")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.nonce = ProtoField.new("Nonce", "lseg.ndfmatching.marketdata.sbe.v1.6.nonce", ftypes.BYTES)
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.num_groups = ProtoField.new("Num Groups", "lseg.ndfmatching.marketdata.sbe.v1.6.numgroups", ftypes.UINT16, nil, nil, nil, "numGroups")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.num_in_group = ProtoField.new("Num In Group", "lseg.ndfmatching.marketdata.sbe.v1.6.numingroup", ftypes.UINT16, nil, nil, nil, "numInGroup")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.num_var_data_fields = ProtoField.new("Num Var Data Fields", "lseg.ndfmatching.marketdata.sbe.v1.6.numvardatafields", ftypes.UINT16, nil, nil, nil, "numVarDataFields")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.number_of_orders = ProtoField.new("Number Of Orders", "lseg.ndfmatching.marketdata.sbe.v1.6.numberoforders", ftypes.UINT32, nil, nil, nil, "NumberOfOrders")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.ord_p_fill = ProtoField.new("Ord P Fill", "lseg.ndfmatching.marketdata.sbe.v1.6.ordpfill", ftypes.UINT8, nil, nil, nil, "OrdPFill")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.party_id = ProtoField.new("Party Id", "lseg.ndfmatching.marketdata.sbe.v1.6.partyid", ftypes.STRING, nil, nil, nil, "PartyID")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.party_id_source = ProtoField.new("Party Id Source", "lseg.ndfmatching.marketdata.sbe.v1.6.partyidsource", ftypes.STRING, nil, nil, nil, "PartyIDSource")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.party_role = ProtoField.new("Party Role", "lseg.ndfmatching.marketdata.sbe.v1.6.partyrole", ftypes.UINT8, nil, nil, nil, "PartyRole")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.password = ProtoField.new("Password", "lseg.ndfmatching.marketdata.sbe.v1.6.password", ftypes.STRING)
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.rate_precision = ProtoField.new("Rate Precision", "lseg.ndfmatching.marketdata.sbe.v1.6.rateprecision", ftypes.INT64, nil, nil, nil, "RatePrecision")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.reason = ProtoField.new("Reason", "lseg.ndfmatching.marketdata.sbe.v1.6.reason", ftypes.STRING, nil, nil, nil, "Reason data struct")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.reason_data = ProtoField.new("Reason Data", "lseg.ndfmatching.marketdata.sbe.v1.6.reasondata", ftypes.STRING)
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.reason_length = ProtoField.new("Reason Length", "lseg.ndfmatching.marketdata.sbe.v1.6.reasonlength", ftypes.UINT16)
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.reject_code = ProtoField.new("Reject Code", "lseg.ndfmatching.marketdata.sbe.v1.6.rejectcode", ftypes.STRING, nil, nil, nil, "RejectCode")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.right_dps = ProtoField.new("Right Dps", "lseg.ndfmatching.marketdata.sbe.v1.6.rightdps", ftypes.UINT8, nil, nil, nil, "RightDps")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.schema_id = ProtoField.new("Schema Id", "lseg.ndfmatching.marketdata.sbe.v1.6.schemaid", ftypes.UINT16, nil, nil, nil, "Specific to the XML schema file")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.screened_md_request_type = ProtoField.new("Screened Md Request Type", "lseg.ndfmatching.marketdata.sbe.v1.6.screenedmdrequesttype", ftypes.UINT8, nil, nil, nil, "ScreenedMDRequestType")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.screened_md_type = ProtoField.new("Screened Md Type", "lseg.ndfmatching.marketdata.sbe.v1.6.screenedmdtype", ftypes.UINT8, nil, nil, nil, "ScreenedMDType")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.security_alt_id = ProtoField.new("Security Alt Id", "lseg.ndfmatching.marketdata.sbe.v1.6.securityaltid", ftypes.STRING, nil, nil, nil, "SecurityAltID")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.security_alt_id_source = ProtoField.new("Security Alt Id Source", "lseg.ndfmatching.marketdata.sbe.v1.6.securityaltidsource", ftypes.STRING, nil, nil, nil, "SecurityAltIDSource")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.security_definition_message_iceberg_tip_delay_grp_group = ProtoField.new("Security Definition Message Iceberg Tip Delay Grp Group", "lseg.ndfmatching.marketdata.sbe.v1.6.securitydefinitionmessageicebergtipdelaygrpgroup", ftypes.STRING, nil, nil, nil, "IcebergTipDelayGrp")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.security_definition_message_iceberg_tip_delay_grp_groups = ProtoField.new("Security Definition Message Iceberg Tip Delay Grp Groups", "lseg.ndfmatching.marketdata.sbe.v1.6.securitydefinitionmessageicebergtipdelaygrpgroups", ftypes.STRING, nil, nil, nil, "IcebergTipDelayGrp Block")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.security_definition_message_legs_grp_group = ProtoField.new("Security Definition Message Legs Grp Group", "lseg.ndfmatching.marketdata.sbe.v1.6.securitydefinitionmessagelegsgrpgroup", ftypes.STRING, nil, nil, nil, "LegsGrp")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.security_definition_message_legs_grp_groups = ProtoField.new("Security Definition Message Legs Grp Groups", "lseg.ndfmatching.marketdata.sbe.v1.6.securitydefinitionmessagelegsgrpgroups", ftypes.STRING, nil, nil, nil, "LegsGrp Block")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.security_definition_message_rate_precision_grp_group = ProtoField.new("Security Definition Message Rate Precision Grp Group", "lseg.ndfmatching.marketdata.sbe.v1.6.securitydefinitionmessagerateprecisiongrpgroup", ftypes.STRING, nil, nil, nil, "RatePrecisionGrp")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.security_definition_message_rate_precision_grp_groups = ProtoField.new("Security Definition Message Rate Precision Grp Groups", "lseg.ndfmatching.marketdata.sbe.v1.6.securitydefinitionmessagerateprecisiongrpgroups", ftypes.STRING, nil, nil, nil, "RatePrecisionGrp Block")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.security_definition_message_sec_alt_i_d_grp_group = ProtoField.new("Security Definition Message Sec Alt I D Grp Group", "lseg.ndfmatching.marketdata.sbe.v1.6.securitydefinitionmessagesecaltidgrpgroup", ftypes.STRING, nil, nil, nil, "SecAltIDGrp")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.security_definition_message_sec_alt_i_d_grp_groups = ProtoField.new("Security Definition Message Sec Alt I D Grp Groups", "lseg.ndfmatching.marketdata.sbe.v1.6.securitydefinitionmessagesecaltidgrpgroups", ftypes.STRING, nil, nil, nil, "SecAltIDGrp Block")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.security_id = ProtoField.new("Security Id", "lseg.ndfmatching.marketdata.sbe.v1.6.securityid", ftypes.STRING, nil, nil, nil, "SecurityID")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.security_id_optional = ProtoField.new("Security Id Optional", "lseg.ndfmatching.marketdata.sbe.v1.6.securityidoptional", ftypes.STRING, nil, nil, nil, "SecurityID")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.security_reject_reason = ProtoField.new("Security Reject Reason", "lseg.ndfmatching.marketdata.sbe.v1.6.securityrejectreason", ftypes.STRING, nil, nil, nil, "SecurityRejectReason")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.security_req_id = ProtoField.new("Security Req Id", "lseg.ndfmatching.marketdata.sbe.v1.6.securityreqid", ftypes.STRING, nil, nil, nil, "SecurityReqID")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.security_request_type = ProtoField.new("Security Request Type", "lseg.ndfmatching.marketdata.sbe.v1.6.securityrequesttype", ftypes.STRING, nil, nil, nil, "SecurityRequestType")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.security_response_type = ProtoField.new("Security Response Type", "lseg.ndfmatching.marketdata.sbe.v1.6.securityresponsetype", ftypes.STRING, nil, nil, nil, "SecurityResponseType")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.security_status = ProtoField.new("Security Status", "lseg.ndfmatching.marketdata.sbe.v1.6.securitystatus", ftypes.STRING, nil, nil, nil, "SecurityStatus")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.security_type = ProtoField.new("Security Type", "lseg.ndfmatching.marketdata.sbe.v1.6.securitytype", ftypes.STRING, nil, nil, nil, "SecurityType")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.session_id = ProtoField.new("Session Id", "lseg.ndfmatching.marketdata.sbe.v1.6.sessionid", ftypes.STRING, nil, nil, nil, "SessionID")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.settl_date = ProtoField.new("Settl Date", "lseg.ndfmatching.marketdata.sbe.v1.6.settldate", ftypes.UINT16, nil, nil, nil, "SettlDate")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.settl_type = ProtoField.new("Settl Type", "lseg.ndfmatching.marketdata.sbe.v1.6.settltype", ftypes.STRING, nil, nil, nil, "SettlType")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.subscription_request_type_subscription_request_type_enum = ProtoField.new("Subscription Request Type Subscription Request Type Enum", "lseg.ndfmatching.marketdata.sbe.v1.6.subscriptionrequesttypesubscriptionrequesttypeenum", ftypes.STRING, nil, nil, nil, "SubscriptionRequestType")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.subscription_request_type_subscription_request_type_enum_sec_def = ProtoField.new("Subscription Request Type Subscription Request Type Enum Sec Def", "lseg.ndfmatching.marketdata.sbe.v1.6.subscriptionrequesttypesubscriptionrequesttypeenumsecdef", ftypes.STRING, nil, nil, nil, "SubscriptionRequestType")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.symbol = ProtoField.new("Symbol", "lseg.ndfmatching.marketdata.sbe.v1.6.symbol", ftypes.STRING)
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.template_id = ProtoField.new("Template Id", "lseg.ndfmatching.marketdata.sbe.v1.6.templateid", ftypes.UINT16, nil, nil, nil, "Identifier of the message type")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.termination_code = ProtoField.new("Termination Code", "lseg.ndfmatching.marketdata.sbe.v1.6.terminationcode", ftypes.STRING, nil, nil, nil, "TerminationCode")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.timed_order_max_duration = ProtoField.new("Timed Order Max Duration", "lseg.ndfmatching.marketdata.sbe.v1.6.timedordermaxduration", ftypes.UINT32, nil, nil, nil, "TimedOrderMaxDuration")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.timed_order_min_duration = ProtoField.new("Timed Order Min Duration", "lseg.ndfmatching.marketdata.sbe.v1.6.timedorderminduration", ftypes.UINT32, nil, nil, nil, "TimedOrderMinDuration")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.timestamp_utc = ProtoField.new("Timestamp", "lseg.ndfmatching.marketdata.sbe.v1.6.timestamp.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC)
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.timestamp = ProtoField.new("Timestamp", "lseg.ndfmatching.marketdata.sbe.v1.6.timestamp", ftypes.ABSOLUTE_TIME, nil, base.LOCAL)
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.transact_time_utc = ProtoField.new("Transact Time", "lseg.ndfmatching.marketdata.sbe.v1.6.transacttime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "TransactTime")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.transact_time = ProtoField.new("Transact Time", "lseg.ndfmatching.marketdata.sbe.v1.6.transacttime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "TransactTime")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.user_name = ProtoField.new("User Name", "lseg.ndfmatching.marketdata.sbe.v1.6.username", ftypes.STRING, nil, nil, nil, "UserName")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.version = ProtoField.new("Version", "lseg.ndfmatching.marketdata.sbe.v1.6.version", ftypes.UINT16, nil, nil, nil, "References the schema version")

-- Lseg NdfMatching MarketData Sbe 1.6 Framing
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.message = ProtoField.new("Message", "lseg.ndfmatching.marketdata.sbe.v1.6.message", ftypes.STRING, nil, nil, nil, "One Simple Open Framing Header framed Sbe message")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.packet = ProtoField.new("Packet", "lseg.ndfmatching.marketdata.sbe.v1.6.packet", ftypes.STRING, nil, nil, nil, "Lseg NDF Matching Sbe Udp Packet")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.sbe_header = ProtoField.new("Sbe Header", "lseg.ndfmatching.marketdata.sbe.v1.6.sbeheader", ftypes.STRING, nil, nil, nil, "Simple Binary Encoding Header")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.sof_header = ProtoField.new("Sof Header", "lseg.ndfmatching.marketdata.sbe.v1.6.sofheader", ftypes.STRING, nil, nil, nil, "Simple Open Framing Header")

-- Lseg NdfMatching MarketData 1.6 Application Messages
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.context_message = ProtoField.new("Context Message", "lseg.ndfmatching.marketdata.sbe.v1.6.contextmessage", ftypes.STRING, nil, nil, nil, "ContextMessage")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.encrypted_wrap_message = ProtoField.new("Encrypted Wrap Message", "lseg.ndfmatching.marketdata.sbe.v1.6.encryptedwrapmessage", ftypes.STRING, nil, nil, nil, "EncryptedWrapMessage")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.end_of_conflation_message = ProtoField.new("End Of Conflation Message", "lseg.ndfmatching.marketdata.sbe.v1.6.endofconflationmessage", ftypes.STRING, nil, nil, nil, "EndOfConflationMessage")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.establish_message = ProtoField.new("Establish Message", "lseg.ndfmatching.marketdata.sbe.v1.6.establishmessage", ftypes.STRING, nil, nil, nil, "EstablishMessage")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.finished_sending_message = ProtoField.new("Finished Sending Message", "lseg.ndfmatching.marketdata.sbe.v1.6.finishedsendingmessage", ftypes.STRING, nil, nil, nil, "FinishedSendingMessage")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.heartbeat_message = ProtoField.new("Heartbeat Message", "lseg.ndfmatching.marketdata.sbe.v1.6.heartbeatmessage", ftypes.STRING, nil, nil, nil, "HeartbeatMessage")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.market_data_incremental_refresh_message = ProtoField.new("Market Data Incremental Refresh Message", "lseg.ndfmatching.marketdata.sbe.v1.6.marketdataincrementalrefreshmessage", ftypes.STRING, nil, nil, nil, "MarketDataIncrementalRefreshMessage")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.market_data_request_message = ProtoField.new("Market Data Request Message", "lseg.ndfmatching.marketdata.sbe.v1.6.marketdatarequestmessage", ftypes.STRING, nil, nil, nil, "MarketDataRequestMessage")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.market_data_request_rejection_message = ProtoField.new("Market Data Request Rejection Message", "lseg.ndfmatching.marketdata.sbe.v1.6.marketdatarequestrejectionmessage", ftypes.STRING, nil, nil, nil, "MarketDataRequestRejectionMessage")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.market_data_snapshot_full_refresh_message = ProtoField.new("Market Data Snapshot Full Refresh Message", "lseg.ndfmatching.marketdata.sbe.v1.6.marketdatasnapshotfullrefreshmessage", ftypes.STRING, nil, nil, nil, "MarketDataSnapshotFullRefreshMessage")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.negotiate_message = ProtoField.new("Negotiate Message", "lseg.ndfmatching.marketdata.sbe.v1.6.negotiatemessage", ftypes.STRING, nil, nil, nil, "NegotiateMessage")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.security_definition_message = ProtoField.new("Security Definition Message", "lseg.ndfmatching.marketdata.sbe.v1.6.securitydefinitionmessage", ftypes.STRING, nil, nil, nil, "SecurityDefinitionMessage")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.security_definition_request_message = ProtoField.new("Security Definition Request Message", "lseg.ndfmatching.marketdata.sbe.v1.6.securitydefinitionrequestmessage", ftypes.STRING, nil, nil, nil, "SecurityDefinitionRequestMessage")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.security_status_message = ProtoField.new("Security Status Message", "lseg.ndfmatching.marketdata.sbe.v1.6.securitystatusmessage", ftypes.STRING, nil, nil, nil, "SecurityStatusMessage")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.session_reject_message = ProtoField.new("Session Reject Message", "lseg.ndfmatching.marketdata.sbe.v1.6.sessionrejectmessage", ftypes.STRING, nil, nil, nil, "SessionRejectMessage")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.terminate_message = ProtoField.new("Terminate Message", "lseg.ndfmatching.marketdata.sbe.v1.6.terminatemessage", ftypes.STRING, nil, nil, nil, "TerminateMessage")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.topic_message = ProtoField.new("Topic Message", "lseg.ndfmatching.marketdata.sbe.v1.6.topicmessage", ftypes.STRING, nil, nil, nil, "TopicMessage")

-- Lseg NdfMatching MarketData Sbe 1.6 Generated Fields
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.market_data_incremental_refresh_message_m_d_inc_grp_group_index = ProtoField.new("Market Data Incremental Refresh Message M D Inc Grp Group Index", "lseg.ndfmatching.marketdata.sbe.v1.6.marketdataincrementalrefreshmessagemdincgrpgroupindex", ftypes.UINT16)
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.market_data_incremental_refresh_message_parties_group_index = ProtoField.new("Market Data Incremental Refresh Message Parties Group Index", "lseg.ndfmatching.marketdata.sbe.v1.6.marketdataincrementalrefreshmessagepartiesgroupindex", ftypes.UINT16)
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.market_data_request_message_m_d_entry_type_grp_group_index = ProtoField.new("Market Data Request Message M D Entry Type Grp Group Index", "lseg.ndfmatching.marketdata.sbe.v1.6.marketdatarequestmessagemdentrytypegrpgroupindex", ftypes.UINT16)
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.market_data_request_message_related_sym_grp_group_index = ProtoField.new("Market Data Request Message Related Sym Grp Group Index", "lseg.ndfmatching.marketdata.sbe.v1.6.marketdatarequestmessagerelatedsymgrpgroupindex", ftypes.UINT16)
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.market_data_snapshot_full_refresh_message_m_d_entries_group_index = ProtoField.new("Market Data Snapshot Full Refresh Message M D Entries Group Index", "lseg.ndfmatching.marketdata.sbe.v1.6.marketdatasnapshotfullrefreshmessagemdentriesgroupindex", ftypes.UINT16)
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.market_data_snapshot_full_refresh_message_parties_group_index = ProtoField.new("Market Data Snapshot Full Refresh Message Parties Group Index", "lseg.ndfmatching.marketdata.sbe.v1.6.marketdatasnapshotfullrefreshmessagepartiesgroupindex", ftypes.UINT16)
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.security_definition_message_iceberg_tip_delay_grp_group_index = ProtoField.new("Security Definition Message Iceberg Tip Delay Grp Group Index", "lseg.ndfmatching.marketdata.sbe.v1.6.securitydefinitionmessageicebergtipdelaygrpgroupindex", ftypes.UINT16)
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.security_definition_message_legs_grp_group_index = ProtoField.new("Security Definition Message Legs Grp Group Index", "lseg.ndfmatching.marketdata.sbe.v1.6.securitydefinitionmessagelegsgrpgroupindex", ftypes.UINT16)
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.security_definition_message_rate_precision_grp_group_index = ProtoField.new("Security Definition Message Rate Precision Grp Group Index", "lseg.ndfmatching.marketdata.sbe.v1.6.securitydefinitionmessagerateprecisiongrpgroupindex", ftypes.UINT16)
omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.security_definition_message_sec_alt_i_d_grp_group_index = ProtoField.new("Security Definition Message Sec Alt I D Grp Group Index", "lseg.ndfmatching.marketdata.sbe.v1.6.securitydefinitionmessagesecaltidgrpgroupindex", ftypes.UINT16)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_lseg_ndfmatching_marketdata_sbe_v1_6.experts.undecoded = ProtoExpert.new("lseg.ndfmatching.marketdata.sbe.v1.6.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_lseg_ndfmatching_marketdata_sbe_v1_6.experts.trailing_bytes = ProtoExpert.new("lseg.ndfmatching.marketdata.sbe.v1.6.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_lseg_ndfmatching_marketdata_sbe_v1_6.experts.message_length_too_small = ProtoExpert.new("lseg.ndfmatching.marketdata.sbe.v1.6.messagelengthtoosmall", "Message Length too small to reach the end of its Sof Header", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Lseg NdfMatching MarketData Sbe 1.6 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
lseg_ndfmatching_marketdata_sbe_v1_6.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Lseg NdfMatching MarketData Sbe 1.6 Element Dissection Options
show.structs = true
show.application_messages = true
show.repeating_groups = true
show.headers = true
show.indexes = true

-- Register Lseg NdfMatching MarketData Sbe 1.6 Show Options
omi_lseg_ndfmatching_marketdata_sbe_v1_6.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.prefs.show_repeating_groups = Pref.bool("Show Repeating Groups", show.repeating_groups, "Parse and add Repeating Groups to protocol tree")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_lseg_ndfmatching_marketdata_sbe_v1_6.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

omi_lseg_ndfmatching_marketdata_sbe_v1_6.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_lseg_ndfmatching_marketdata_sbe_v1_6.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_lseg_ndfmatching_marketdata_sbe_v1_6.prefs.show_application_messages then
    show.application_messages = omi_lseg_ndfmatching_marketdata_sbe_v1_6.prefs.show_application_messages
  end
  if show.headers ~= omi_lseg_ndfmatching_marketdata_sbe_v1_6.prefs.show_headers then
    show.headers = omi_lseg_ndfmatching_marketdata_sbe_v1_6.prefs.show_headers
  end
  if show.repeating_groups ~= omi_lseg_ndfmatching_marketdata_sbe_v1_6.prefs.show_repeating_groups then
    show.repeating_groups = omi_lseg_ndfmatching_marketdata_sbe_v1_6.prefs.show_repeating_groups
  end
  if show.structs ~= omi_lseg_ndfmatching_marketdata_sbe_v1_6.prefs.show_structs then
    show.structs = omi_lseg_ndfmatching_marketdata_sbe_v1_6.prefs.show_structs
  end
  if show.indexes ~= omi_lseg_ndfmatching_marketdata_sbe_v1_6.prefs.show_indexes then
    show.indexes = omi_lseg_ndfmatching_marketdata_sbe_v1_6.prefs.show_indexes
  end
  if lseg_ndfmatching_marketdata_sbe_v1_6.timestamp_format ~= omi_lseg_ndfmatching_marketdata_sbe_v1_6.prefs.timestamp_format then
    lseg_ndfmatching_marketdata_sbe_v1_6.timestamp_format = omi_lseg_ndfmatching_marketdata_sbe_v1_6.prefs.timestamp_format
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
-- Lseg NdfMatching MarketData Sbe 1.6 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Aggressor Side

lseg_ndfmatching_marketdata_sbe_v1_6.aggressor_side = {}

-- Size: Aggressor Side
lseg_ndfmatching_marketdata_sbe_v1_6.aggressor_side.size = 1

-- Display: Aggressor Side
lseg_ndfmatching_marketdata_sbe_v1_6.aggressor_side.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Aggressor Side: No Value"
  end

  if value == "1" then
    return "Aggressor Side: Buyer (1)"
  end
  if value == "2" then
    return "Aggressor Side: Seller (2)"
  end
  if value == 0 then
    return "Aggressor Side: No Value"
  end

  return "Aggressor Side: Unknown("..value..")"
end

-- Dissect: Aggressor Side
lseg_ndfmatching_marketdata_sbe_v1_6.aggressor_side.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.aggressor_side.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = lseg_ndfmatching_marketdata_sbe_v1_6.aggressor_side.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Aggressor Side: No Value"
  end

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.aggressor_side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Appl Id

lseg_ndfmatching_marketdata_sbe_v1_6.appl_id = {}

-- Size: Appl Id
lseg_ndfmatching_marketdata_sbe_v1_6.appl_id.size = 8

-- Display: Appl Id
lseg_ndfmatching_marketdata_sbe_v1_6.appl_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Appl Id: No Value"
  end

  return "Appl Id: "..value
end

-- Dissect: Appl Id
lseg_ndfmatching_marketdata_sbe_v1_6.appl_id.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.appl_id.size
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

  local display = lseg_ndfmatching_marketdata_sbe_v1_6.appl_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.appl_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Appl Seq No

lseg_ndfmatching_marketdata_sbe_v1_6.appl_seq_no = {}

-- Size: Appl Seq No
lseg_ndfmatching_marketdata_sbe_v1_6.appl_seq_no.size = 8

-- Parse: Appl Seq No
lseg_ndfmatching_marketdata_sbe_v1_6.appl_seq_no.parse = TvbRange.uint64

-- Display: Appl Seq No
lseg_ndfmatching_marketdata_sbe_v1_6.appl_seq_no.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Appl Seq No: No Value"
  end

  return "Appl Seq No: "..value
end

-- Dissect: Appl Seq No
lseg_ndfmatching_marketdata_sbe_v1_6.appl_seq_no.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.appl_seq_no.size
  local range = buffer(offset, length)
  local value = lseg_ndfmatching_marketdata_sbe_v1_6.appl_seq_no.parse(range)
  local display = lseg_ndfmatching_marketdata_sbe_v1_6.appl_seq_no.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.appl_seq_no, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Block Length

lseg_ndfmatching_marketdata_sbe_v1_6.block_length = {}

-- Size: Block Length
lseg_ndfmatching_marketdata_sbe_v1_6.block_length.size = 2

-- Parse: Block Length
lseg_ndfmatching_marketdata_sbe_v1_6.block_length.parse = TvbRange.uint

-- Display: Block Length
lseg_ndfmatching_marketdata_sbe_v1_6.block_length.display = function(value)
  return "Block Length: "..value
end

-- Dissect: Block Length
lseg_ndfmatching_marketdata_sbe_v1_6.block_length.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.block_length.size
  local range = buffer(offset, length)
  local value = lseg_ndfmatching_marketdata_sbe_v1_6.block_length.parse(range)
  local display = lseg_ndfmatching_marketdata_sbe_v1_6.block_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.block_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Book Depth Price Threshold

lseg_ndfmatching_marketdata_sbe_v1_6.book_depth_price_threshold = {}

-- Size: Book Depth Price Threshold
lseg_ndfmatching_marketdata_sbe_v1_6.book_depth_price_threshold.size = 8

-- Parse: Book Depth Price Threshold
lseg_ndfmatching_marketdata_sbe_v1_6.book_depth_price_threshold.parse = TvbRange.int64

-- Display: Book Depth Price Threshold
lseg_ndfmatching_marketdata_sbe_v1_6.book_depth_price_threshold.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Book Depth Price Threshold: No Value"
  end

  return "Book Depth Price Threshold: "..value
end

-- Translate: Book Depth Price Threshold
lseg_ndfmatching_marketdata_sbe_v1_6.book_depth_price_threshold.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/10000
end

-- Dissect: Book Depth Price Threshold
lseg_ndfmatching_marketdata_sbe_v1_6.book_depth_price_threshold.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.book_depth_price_threshold.size
  local range = buffer(offset, length)
  local raw = lseg_ndfmatching_marketdata_sbe_v1_6.book_depth_price_threshold.parse(range)
  local value = lseg_ndfmatching_marketdata_sbe_v1_6.book_depth_price_threshold.translate(raw)
  local display = lseg_ndfmatching_marketdata_sbe_v1_6.book_depth_price_threshold.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.book_depth_price_threshold, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Book State Id

lseg_ndfmatching_marketdata_sbe_v1_6.book_state_id = {}

-- Size: Book State Id
lseg_ndfmatching_marketdata_sbe_v1_6.book_state_id.size = 8

-- Parse: Book State Id
lseg_ndfmatching_marketdata_sbe_v1_6.book_state_id.parse = TvbRange.uint64

-- Display: Book State Id
lseg_ndfmatching_marketdata_sbe_v1_6.book_state_id.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Book State Id: No Value"
  end

  return "Book State Id: "..value
end

-- Dissect: Book State Id
lseg_ndfmatching_marketdata_sbe_v1_6.book_state_id.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.book_state_id.size
  local range = buffer(offset, length)
  local value = lseg_ndfmatching_marketdata_sbe_v1_6.book_state_id.parse(range)
  local display = lseg_ndfmatching_marketdata_sbe_v1_6.book_state_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.book_state_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Conflation Id

lseg_ndfmatching_marketdata_sbe_v1_6.conflation_id = {}

-- Size: Conflation Id
lseg_ndfmatching_marketdata_sbe_v1_6.conflation_id.size = 8

-- Parse: Conflation Id
lseg_ndfmatching_marketdata_sbe_v1_6.conflation_id.parse = TvbRange.uint64

-- Display: Conflation Id
lseg_ndfmatching_marketdata_sbe_v1_6.conflation_id.display = function(value)
  return "Conflation Id: "..value
end

-- Dissect: Conflation Id
lseg_ndfmatching_marketdata_sbe_v1_6.conflation_id.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.conflation_id.size
  local range = buffer(offset, length)
  local value = lseg_ndfmatching_marketdata_sbe_v1_6.conflation_id.parse(range)
  local display = lseg_ndfmatching_marketdata_sbe_v1_6.conflation_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.conflation_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Conflation Id Optional: ConflationID

lseg_ndfmatching_marketdata_sbe_v1_6.conflation_id_optional = {}

-- Size: Conflation Id Optional
lseg_ndfmatching_marketdata_sbe_v1_6.conflation_id_optional.size = 8

-- Parse: Conflation Id Optional
lseg_ndfmatching_marketdata_sbe_v1_6.conflation_id_optional.parse = TvbRange.uint64

-- Display: Conflation Id Optional
lseg_ndfmatching_marketdata_sbe_v1_6.conflation_id_optional.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Conflation Id Optional: No Value"
  end

  return "Conflation Id Optional: "..value
end

-- Dissect: Conflation Id Optional
lseg_ndfmatching_marketdata_sbe_v1_6.conflation_id_optional.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.conflation_id_optional.size
  local range = buffer(offset, length)
  local value = lseg_ndfmatching_marketdata_sbe_v1_6.conflation_id_optional.parse(range)
  local display = lseg_ndfmatching_marketdata_sbe_v1_6.conflation_id_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.conflation_id_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Credit Code

lseg_ndfmatching_marketdata_sbe_v1_6.credit_code = {}

-- Size: Credit Code
lseg_ndfmatching_marketdata_sbe_v1_6.credit_code.size = 4

-- Display: Credit Code
lseg_ndfmatching_marketdata_sbe_v1_6.credit_code.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Credit Code: No Value"
  end

  return "Credit Code: "..value
end

-- Dissect: Credit Code
lseg_ndfmatching_marketdata_sbe_v1_6.credit_code.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.credit_code.size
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

  local display = lseg_ndfmatching_marketdata_sbe_v1_6.credit_code.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Credit Code: No Value"
  end

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.credit_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Credit State Id

lseg_ndfmatching_marketdata_sbe_v1_6.credit_state_id = {}

-- Size: Credit State Id
lseg_ndfmatching_marketdata_sbe_v1_6.credit_state_id.size = 8

-- Parse: Credit State Id
lseg_ndfmatching_marketdata_sbe_v1_6.credit_state_id.parse = TvbRange.uint64

-- Display: Credit State Id
lseg_ndfmatching_marketdata_sbe_v1_6.credit_state_id.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Credit State Id: No Value"
  end

  return "Credit State Id: "..value
end

-- Dissect: Credit State Id
lseg_ndfmatching_marketdata_sbe_v1_6.credit_state_id.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.credit_state_id.size
  local range = buffer(offset, length)
  local value = lseg_ndfmatching_marketdata_sbe_v1_6.credit_state_id.parse(range)
  local display = lseg_ndfmatching_marketdata_sbe_v1_6.credit_state_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.credit_state_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Currency 1

lseg_ndfmatching_marketdata_sbe_v1_6.currency_1 = {}

-- Size: Currency 1
lseg_ndfmatching_marketdata_sbe_v1_6.currency_1.size = 3

-- Display: Currency 1
lseg_ndfmatching_marketdata_sbe_v1_6.currency_1.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Currency 1: No Value"
  end

  return "Currency 1: "..value
end

-- Dissect: Currency 1
lseg_ndfmatching_marketdata_sbe_v1_6.currency_1.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.currency_1.size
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

  local display = lseg_ndfmatching_marketdata_sbe_v1_6.currency_1.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Currency 1: No Value"
  end

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.currency_1, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Currency 2

lseg_ndfmatching_marketdata_sbe_v1_6.currency_2 = {}

-- Size: Currency 2
lseg_ndfmatching_marketdata_sbe_v1_6.currency_2.size = 3

-- Display: Currency 2
lseg_ndfmatching_marketdata_sbe_v1_6.currency_2.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Currency 2: No Value"
  end

  return "Currency 2: "..value
end

-- Dissect: Currency 2
lseg_ndfmatching_marketdata_sbe_v1_6.currency_2.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.currency_2.size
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

  local display = lseg_ndfmatching_marketdata_sbe_v1_6.currency_2.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Currency 2: No Value"
  end

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.currency_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Decryption Key Data

lseg_ndfmatching_marketdata_sbe_v1_6.decryption_key_data = {}

-- Display: Decryption Key Data
lseg_ndfmatching_marketdata_sbe_v1_6.decryption_key_data.display = function(value)
  return "Decryption Key Data: "..value
end

-- Dissect runtime sized field: Decryption Key Data
lseg_ndfmatching_marketdata_sbe_v1_6.decryption_key_data.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:bytes():tohex(false, " ")
  local display = lseg_ndfmatching_marketdata_sbe_v1_6.decryption_key_data.display(value, packet, parent, size)

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.decryption_key_data, range, range:raw(), display)

  return offset + size, value
end

-- ***********************************************************************
-- Decryption Key Length

lseg_ndfmatching_marketdata_sbe_v1_6.decryption_key_length = {}

-- Size: Decryption Key Length
lseg_ndfmatching_marketdata_sbe_v1_6.decryption_key_length.size = 2

-- Parse: Decryption Key Length
lseg_ndfmatching_marketdata_sbe_v1_6.decryption_key_length.parse = TvbRange.uint

-- Display: Decryption Key Length
lseg_ndfmatching_marketdata_sbe_v1_6.decryption_key_length.display = function(value)
  return "Decryption Key Length: "..value
end

-- Dissect: Decryption Key Length
lseg_ndfmatching_marketdata_sbe_v1_6.decryption_key_length.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.decryption_key_length.size
  local range = buffer(offset, length)
  local value = lseg_ndfmatching_marketdata_sbe_v1_6.decryption_key_length.parse(range)
  local display = lseg_ndfmatching_marketdata_sbe_v1_6.decryption_key_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.decryption_key_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Depth Of Book

lseg_ndfmatching_marketdata_sbe_v1_6.depth_of_book = {}

-- Size: Depth Of Book
lseg_ndfmatching_marketdata_sbe_v1_6.depth_of_book.size = 4

-- Parse: Depth Of Book
lseg_ndfmatching_marketdata_sbe_v1_6.depth_of_book.parse = TvbRange.uint

-- Display: Depth Of Book
lseg_ndfmatching_marketdata_sbe_v1_6.depth_of_book.display = function(value)
  -- Check if field has value
  if value == 4294967295 then
    return "Depth Of Book: No Value"
  end

  return "Depth Of Book: "..value
end

-- Dissect: Depth Of Book
lseg_ndfmatching_marketdata_sbe_v1_6.depth_of_book.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.depth_of_book.size
  local range = buffer(offset, length)
  local value = lseg_ndfmatching_marketdata_sbe_v1_6.depth_of_book.parse(range)
  local display = lseg_ndfmatching_marketdata_sbe_v1_6.depth_of_book.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.depth_of_book, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Encoding Type: Always Big Endian, represented by unicode char 0x5BE0

lseg_ndfmatching_marketdata_sbe_v1_6.encoding_type = {}

-- Size: Encoding Type
lseg_ndfmatching_marketdata_sbe_v1_6.encoding_type.size = 2

-- Parse: Encoding Type
lseg_ndfmatching_marketdata_sbe_v1_6.encoding_type.parse = TvbRange.uint

-- Display: Encoding Type
lseg_ndfmatching_marketdata_sbe_v1_6.encoding_type.labels = {
  [23520] = "Encoding Type: Sbe Big Endian (23520)",
}

lseg_ndfmatching_marketdata_sbe_v1_6.encoding_type.display = function(value)
  return lseg_ndfmatching_marketdata_sbe_v1_6.encoding_type.labels[value] or "Encoding Type: Unknown("..value..")"
end

-- Dissect: Encoding Type
lseg_ndfmatching_marketdata_sbe_v1_6.encoding_type.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.encoding_type.size
  local range = buffer(offset, length)
  local value = lseg_ndfmatching_marketdata_sbe_v1_6.encoding_type.parse(range)
  local display = lseg_ndfmatching_marketdata_sbe_v1_6.encoding_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.encoding_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Encrypted Payload Data

lseg_ndfmatching_marketdata_sbe_v1_6.encrypted_payload_data = {}

-- Display: Encrypted Payload Data
lseg_ndfmatching_marketdata_sbe_v1_6.encrypted_payload_data.display = function(value)
  return "Encrypted Payload Data: "..value
end

-- Dissect runtime sized field: Encrypted Payload Data
lseg_ndfmatching_marketdata_sbe_v1_6.encrypted_payload_data.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:bytes():tohex(false, " ")
  local display = lseg_ndfmatching_marketdata_sbe_v1_6.encrypted_payload_data.display(value, packet, parent, size)

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.encrypted_payload_data, range, range:raw(), display)

  return offset + size, value
end

-- ***********************************************************************
-- Encrypted Payload Length

lseg_ndfmatching_marketdata_sbe_v1_6.encrypted_payload_length = {}

-- Size: Encrypted Payload Length
lseg_ndfmatching_marketdata_sbe_v1_6.encrypted_payload_length.size = 2

-- Parse: Encrypted Payload Length
lseg_ndfmatching_marketdata_sbe_v1_6.encrypted_payload_length.parse = TvbRange.uint

-- Display: Encrypted Payload Length
lseg_ndfmatching_marketdata_sbe_v1_6.encrypted_payload_length.display = function(value)
  return "Encrypted Payload Length: "..value
end

-- Dissect: Encrypted Payload Length
lseg_ndfmatching_marketdata_sbe_v1_6.encrypted_payload_length.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.encrypted_payload_length.size
  local range = buffer(offset, length)
  local value = lseg_ndfmatching_marketdata_sbe_v1_6.encrypted_payload_length.parse(range)
  local display = lseg_ndfmatching_marketdata_sbe_v1_6.encrypted_payload_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.encrypted_payload_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Encryption Type

lseg_ndfmatching_marketdata_sbe_v1_6.encryption_type = {}

-- Size: Encryption Type
lseg_ndfmatching_marketdata_sbe_v1_6.encryption_type.size = 1

-- Parse: Encryption Type
lseg_ndfmatching_marketdata_sbe_v1_6.encryption_type.parse = TvbRange.uint

-- Display: Encryption Type
lseg_ndfmatching_marketdata_sbe_v1_6.encryption_type.labels = {
  [0] = "Encryption Type: None (0)",
  [1] = "Encryption Type: Aes 128 (1)",
}

lseg_ndfmatching_marketdata_sbe_v1_6.encryption_type.display = function(value)
  return lseg_ndfmatching_marketdata_sbe_v1_6.encryption_type.labels[value] or "Encryption Type: Unknown("..value..")"
end

-- Dissect: Encryption Type
lseg_ndfmatching_marketdata_sbe_v1_6.encryption_type.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.encryption_type.size
  local range = buffer(offset, length)
  local value = lseg_ndfmatching_marketdata_sbe_v1_6.encryption_type.parse(range)
  local display = lseg_ndfmatching_marketdata_sbe_v1_6.encryption_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.encryption_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ex Destination

lseg_ndfmatching_marketdata_sbe_v1_6.ex_destination = {}

-- Size: Ex Destination
lseg_ndfmatching_marketdata_sbe_v1_6.ex_destination.size = 1

-- Parse: Ex Destination
lseg_ndfmatching_marketdata_sbe_v1_6.ex_destination.parse = TvbRange.uint

-- Display: Ex Destination
lseg_ndfmatching_marketdata_sbe_v1_6.ex_destination.labels = {
  [101] = "Ex Destination: None (101)",
  [102] = "Ex Destination: Rmo (102)",
  [103] = "Ex Destination: Sef (103)",
  [104] = "Ex Destination: Mtf (104)",
  [105] = "Ex Destination: Local (105)",
}

lseg_ndfmatching_marketdata_sbe_v1_6.ex_destination.display = function(value)
  return lseg_ndfmatching_marketdata_sbe_v1_6.ex_destination.labels[value] or "Ex Destination: Unknown("..value..")"
end

-- Dissect: Ex Destination
lseg_ndfmatching_marketdata_sbe_v1_6.ex_destination.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.ex_destination.size
  local range = buffer(offset, length)
  local value = lseg_ndfmatching_marketdata_sbe_v1_6.ex_destination.parse(range)
  local display = lseg_ndfmatching_marketdata_sbe_v1_6.ex_destination.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.ex_destination, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Fixing Date

lseg_ndfmatching_marketdata_sbe_v1_6.fixing_date = {}

-- Size: Fixing Date
lseg_ndfmatching_marketdata_sbe_v1_6.fixing_date.size = 2

-- Parse: Fixing Date
lseg_ndfmatching_marketdata_sbe_v1_6.fixing_date.parse = TvbRange.uint

-- Display: Fixing Date
lseg_ndfmatching_marketdata_sbe_v1_6.fixing_date.display = function(value)
  -- Check if field has value
  if value == 65535 then
    return "Fixing Date: No Value"
  end

  return string.format("Fixing Date: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: Fixing Date
lseg_ndfmatching_marketdata_sbe_v1_6.fixing_date.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.fixing_date.size
  local range = buffer(offset, length)
  local value = lseg_ndfmatching_marketdata_sbe_v1_6.fixing_date.parse(range)
  local display = lseg_ndfmatching_marketdata_sbe_v1_6.fixing_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.fixing_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Flow

lseg_ndfmatching_marketdata_sbe_v1_6.flow = {}

-- Size: Flow
lseg_ndfmatching_marketdata_sbe_v1_6.flow.size = 1

-- Display: Flow
lseg_ndfmatching_marketdata_sbe_v1_6.flow.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Flow: No Value"
  end

  if value == "R" then
    return "Flow: Recoverable (R)"
  end
  if value == "U" then
    return "Flow: Unsequenced (U)"
  end
  if value == "I" then
    return "Flow: Idempotent (I)"
  end
  if value == "N" then
    return "Flow: None (N)"
  end

  return "Flow: Unknown("..value..")"
end

-- Dissect: Flow
lseg_ndfmatching_marketdata_sbe_v1_6.flow.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.flow.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = lseg_ndfmatching_marketdata_sbe_v1_6.flow.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.flow, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Iceberg Tip Delay Id

lseg_ndfmatching_marketdata_sbe_v1_6.iceberg_tip_delay_id = {}

-- Size: Iceberg Tip Delay Id
lseg_ndfmatching_marketdata_sbe_v1_6.iceberg_tip_delay_id.size = 10

-- Display: Iceberg Tip Delay Id
lseg_ndfmatching_marketdata_sbe_v1_6.iceberg_tip_delay_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Iceberg Tip Delay Id: No Value"
  end

  return "Iceberg Tip Delay Id: "..value
end

-- Dissect: Iceberg Tip Delay Id
lseg_ndfmatching_marketdata_sbe_v1_6.iceberg_tip_delay_id.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.iceberg_tip_delay_id.size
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

  local display = lseg_ndfmatching_marketdata_sbe_v1_6.iceberg_tip_delay_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Iceberg Tip Delay Id: No Value"
  end

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.iceberg_tip_delay_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Keep Alive Interval

lseg_ndfmatching_marketdata_sbe_v1_6.keep_alive_interval = {}

-- Size: Keep Alive Interval
lseg_ndfmatching_marketdata_sbe_v1_6.keep_alive_interval.size = 4

-- Parse: Keep Alive Interval
lseg_ndfmatching_marketdata_sbe_v1_6.keep_alive_interval.parse = TvbRange.uint

-- Display: Keep Alive Interval
lseg_ndfmatching_marketdata_sbe_v1_6.keep_alive_interval.display = function(value)
  return "Keep Alive Interval: "..value
end

-- Dissect: Keep Alive Interval
lseg_ndfmatching_marketdata_sbe_v1_6.keep_alive_interval.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.keep_alive_interval.size
  local range = buffer(offset, length)
  local value = lseg_ndfmatching_marketdata_sbe_v1_6.keep_alive_interval.parse(range)
  local display = lseg_ndfmatching_marketdata_sbe_v1_6.keep_alive_interval.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.keep_alive_interval, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Fragment

lseg_ndfmatching_marketdata_sbe_v1_6.last_fragment = {}

-- Size: Last Fragment
lseg_ndfmatching_marketdata_sbe_v1_6.last_fragment.size = 1

-- Parse: Last Fragment
lseg_ndfmatching_marketdata_sbe_v1_6.last_fragment.parse = TvbRange.uint

-- Display: Last Fragment
lseg_ndfmatching_marketdata_sbe_v1_6.last_fragment.display = function(value)
  if value == 0 then
    return "Last Fragment: False (0)"
  end
  if value == 1 then
    return "Last Fragment: True (1)"
  end
  if value == 255 then
    return "Last Fragment: No Value"
  end

  return "Last Fragment: Unknown("..value..")"
end

-- Dissect: Last Fragment
lseg_ndfmatching_marketdata_sbe_v1_6.last_fragment.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.last_fragment.size
  local range = buffer(offset, length)
  local value = lseg_ndfmatching_marketdata_sbe_v1_6.last_fragment.parse(range)
  local display = lseg_ndfmatching_marketdata_sbe_v1_6.last_fragment.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.last_fragment, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Rpt Requested

lseg_ndfmatching_marketdata_sbe_v1_6.last_rpt_requested = {}

-- Size: Last Rpt Requested
lseg_ndfmatching_marketdata_sbe_v1_6.last_rpt_requested.size = 1

-- Parse: Last Rpt Requested
lseg_ndfmatching_marketdata_sbe_v1_6.last_rpt_requested.parse = TvbRange.uint

-- Display: Last Rpt Requested
lseg_ndfmatching_marketdata_sbe_v1_6.last_rpt_requested.display = function(value)
  if value == 0 then
    return "Last Rpt Requested: False (0)"
  end
  if value == 1 then
    return "Last Rpt Requested: True (1)"
  end
  if value == 255 then
    return "Last Rpt Requested: No Value"
  end

  return "Last Rpt Requested: Unknown("..value..")"
end

-- Dissect: Last Rpt Requested
lseg_ndfmatching_marketdata_sbe_v1_6.last_rpt_requested.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.last_rpt_requested.size
  local range = buffer(offset, length)
  local value = lseg_ndfmatching_marketdata_sbe_v1_6.last_rpt_requested.parse(range)
  local display = lseg_ndfmatching_marketdata_sbe_v1_6.last_rpt_requested.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.last_rpt_requested, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Seq No

lseg_ndfmatching_marketdata_sbe_v1_6.last_seq_no = {}

-- Size: Last Seq No
lseg_ndfmatching_marketdata_sbe_v1_6.last_seq_no.size = 8

-- Parse: Last Seq No
lseg_ndfmatching_marketdata_sbe_v1_6.last_seq_no.parse = TvbRange.uint64

-- Display: Last Seq No
lseg_ndfmatching_marketdata_sbe_v1_6.last_seq_no.display = function(value)
  return "Last Seq No: "..value
end

-- Dissect: Last Seq No
lseg_ndfmatching_marketdata_sbe_v1_6.last_seq_no.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.last_seq_no.size
  local range = buffer(offset, length)
  local value = lseg_ndfmatching_marketdata_sbe_v1_6.last_seq_no.parse(range)
  local display = lseg_ndfmatching_marketdata_sbe_v1_6.last_seq_no.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.last_seq_no, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Id

lseg_ndfmatching_marketdata_sbe_v1_6.leg_id = {}

-- Size: Leg Id
lseg_ndfmatching_marketdata_sbe_v1_6.leg_id.size = 1

-- Parse: Leg Id
lseg_ndfmatching_marketdata_sbe_v1_6.leg_id.parse = TvbRange.uint

-- Display: Leg Id
lseg_ndfmatching_marketdata_sbe_v1_6.leg_id.display = function(value)
  if value == 1 then
    return "Leg Id: Near Leg (1)"
  end
  if value == 2 then
    return "Leg Id: Far Leg (2)"
  end
  if value == 255 then
    return "Leg Id: No Value"
  end

  return "Leg Id: Unknown("..value..")"
end

-- Dissect: Leg Id
lseg_ndfmatching_marketdata_sbe_v1_6.leg_id.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.leg_id.size
  local range = buffer(offset, length)
  local value = lseg_ndfmatching_marketdata_sbe_v1_6.leg_id.parse(range)
  local display = lseg_ndfmatching_marketdata_sbe_v1_6.leg_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.leg_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Security Id

lseg_ndfmatching_marketdata_sbe_v1_6.leg_security_id = {}

-- Size: Leg Security Id
lseg_ndfmatching_marketdata_sbe_v1_6.leg_security_id.size = 12

-- Display: Leg Security Id
lseg_ndfmatching_marketdata_sbe_v1_6.leg_security_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Leg Security Id: No Value"
  end

  return "Leg Security Id: "..value
end

-- Dissect: Leg Security Id
lseg_ndfmatching_marketdata_sbe_v1_6.leg_security_id.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.leg_security_id.size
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

  local display = lseg_ndfmatching_marketdata_sbe_v1_6.leg_security_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Leg Security Id: No Value"
  end

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.leg_security_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Security Id Source

lseg_ndfmatching_marketdata_sbe_v1_6.leg_security_id_source = {}

-- Size: Leg Security Id Source
lseg_ndfmatching_marketdata_sbe_v1_6.leg_security_id_source.size = 1

-- Display: Leg Security Id Source
lseg_ndfmatching_marketdata_sbe_v1_6.leg_security_id_source.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Leg Security Id Source: No Value"
  end

  if value == "4" then
    return "Leg Security Id Source: Isin (4)"
  end
  if value == 0 then
    return "Leg Security Id Source: No Value"
  end

  return "Leg Security Id Source: Unknown("..value..")"
end

-- Dissect: Leg Security Id Source
lseg_ndfmatching_marketdata_sbe_v1_6.leg_security_id_source.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.leg_security_id_source.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = lseg_ndfmatching_marketdata_sbe_v1_6.leg_security_id_source.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Leg Security Id Source: No Value"
  end

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.leg_security_id_source, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Settl Date

lseg_ndfmatching_marketdata_sbe_v1_6.leg_settl_date = {}

-- Size: Leg Settl Date
lseg_ndfmatching_marketdata_sbe_v1_6.leg_settl_date.size = 2

-- Parse: Leg Settl Date
lseg_ndfmatching_marketdata_sbe_v1_6.leg_settl_date.parse = TvbRange.uint

-- Display: Leg Settl Date
lseg_ndfmatching_marketdata_sbe_v1_6.leg_settl_date.display = function(value)
  -- Check if field has value
  if value == 65535 then
    return "Leg Settl Date: No Value"
  end

  return string.format("Leg Settl Date: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: Leg Settl Date
lseg_ndfmatching_marketdata_sbe_v1_6.leg_settl_date.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.leg_settl_date.size
  local range = buffer(offset, length)
  local value = lseg_ndfmatching_marketdata_sbe_v1_6.leg_settl_date.parse(range)
  local display = lseg_ndfmatching_marketdata_sbe_v1_6.leg_settl_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.leg_settl_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Settl Type

lseg_ndfmatching_marketdata_sbe_v1_6.leg_settl_type = {}

-- Size: Leg Settl Type
lseg_ndfmatching_marketdata_sbe_v1_6.leg_settl_type.size = 4

-- Display: Leg Settl Type
lseg_ndfmatching_marketdata_sbe_v1_6.leg_settl_type.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Leg Settl Type: No Value"
  end

  return "Leg Settl Type: "..value
end

-- Dissect: Leg Settl Type
lseg_ndfmatching_marketdata_sbe_v1_6.leg_settl_type.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.leg_settl_type.size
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

  local display = lseg_ndfmatching_marketdata_sbe_v1_6.leg_settl_type.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Leg Settl Type: No Value"
  end

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.leg_settl_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Lot Size

lseg_ndfmatching_marketdata_sbe_v1_6.lot_size = {}

-- Size: Lot Size
lseg_ndfmatching_marketdata_sbe_v1_6.lot_size.size = 8

-- Parse: Lot Size
lseg_ndfmatching_marketdata_sbe_v1_6.lot_size.parse = TvbRange.int64

-- Display: Lot Size
lseg_ndfmatching_marketdata_sbe_v1_6.lot_size.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Lot Size: No Value"
  end

  return "Lot Size: "..value
end

-- Translate: Lot Size
lseg_ndfmatching_marketdata_sbe_v1_6.lot_size.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/100
end

-- Dissect: Lot Size
lseg_ndfmatching_marketdata_sbe_v1_6.lot_size.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.lot_size.size
  local range = buffer(offset, length)
  local raw = lseg_ndfmatching_marketdata_sbe_v1_6.lot_size.parse(range)
  local value = lseg_ndfmatching_marketdata_sbe_v1_6.lot_size.translate(raw)
  local display = lseg_ndfmatching_marketdata_sbe_v1_6.lot_size.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.lot_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Segment Id

lseg_ndfmatching_marketdata_sbe_v1_6.market_segment_id = {}

-- Size: Market Segment Id
lseg_ndfmatching_marketdata_sbe_v1_6.market_segment_id.size = 1

-- Parse: Market Segment Id
lseg_ndfmatching_marketdata_sbe_v1_6.market_segment_id.parse = TvbRange.uint

-- Display: Market Segment Id
lseg_ndfmatching_marketdata_sbe_v1_6.market_segment_id.labels = {
  [101] = "Market Segment Id: Regular (101)",
  [102] = "Market Segment Id: Small (102)",
}

lseg_ndfmatching_marketdata_sbe_v1_6.market_segment_id.display = function(value)
  return lseg_ndfmatching_marketdata_sbe_v1_6.market_segment_id.labels[value] or "Market Segment Id: Unknown("..value..")"
end

-- Dissect: Market Segment Id
lseg_ndfmatching_marketdata_sbe_v1_6.market_segment_id.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.market_segment_id.size
  local range = buffer(offset, length)
  local value = lseg_ndfmatching_marketdata_sbe_v1_6.market_segment_id.parse(range)
  local display = lseg_ndfmatching_marketdata_sbe_v1_6.market_segment_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.market_segment_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Max Iceberg Order Tip Size

lseg_ndfmatching_marketdata_sbe_v1_6.max_iceberg_order_tip_size = {}

-- Size: Max Iceberg Order Tip Size
lseg_ndfmatching_marketdata_sbe_v1_6.max_iceberg_order_tip_size.size = 8

-- Parse: Max Iceberg Order Tip Size
lseg_ndfmatching_marketdata_sbe_v1_6.max_iceberg_order_tip_size.parse = TvbRange.int64

-- Display: Max Iceberg Order Tip Size
lseg_ndfmatching_marketdata_sbe_v1_6.max_iceberg_order_tip_size.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Max Iceberg Order Tip Size: No Value"
  end

  return "Max Iceberg Order Tip Size: "..value
end

-- Translate: Max Iceberg Order Tip Size
lseg_ndfmatching_marketdata_sbe_v1_6.max_iceberg_order_tip_size.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/100
end

-- Dissect: Max Iceberg Order Tip Size
lseg_ndfmatching_marketdata_sbe_v1_6.max_iceberg_order_tip_size.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.max_iceberg_order_tip_size.size
  local range = buffer(offset, length)
  local raw = lseg_ndfmatching_marketdata_sbe_v1_6.max_iceberg_order_tip_size.parse(range)
  local value = lseg_ndfmatching_marketdata_sbe_v1_6.max_iceberg_order_tip_size.translate(raw)
  local display = lseg_ndfmatching_marketdata_sbe_v1_6.max_iceberg_order_tip_size.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.max_iceberg_order_tip_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Max Replenish Delay

lseg_ndfmatching_marketdata_sbe_v1_6.max_replenish_delay = {}

-- Size: Max Replenish Delay
lseg_ndfmatching_marketdata_sbe_v1_6.max_replenish_delay.size = 4

-- Parse: Max Replenish Delay
lseg_ndfmatching_marketdata_sbe_v1_6.max_replenish_delay.parse = TvbRange.int

-- Display: Max Replenish Delay
lseg_ndfmatching_marketdata_sbe_v1_6.max_replenish_delay.display = function(value)
  -- Check if field has value
  if value == -2147483648 then
    return "Max Replenish Delay: No Value"
  end

  return "Max Replenish Delay: "..value
end

-- Dissect: Max Replenish Delay
lseg_ndfmatching_marketdata_sbe_v1_6.max_replenish_delay.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.max_replenish_delay.size
  local range = buffer(offset, length)
  local value = lseg_ndfmatching_marketdata_sbe_v1_6.max_replenish_delay.parse(range)
  local display = lseg_ndfmatching_marketdata_sbe_v1_6.max_replenish_delay.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.max_replenish_delay, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Maximum Value

lseg_ndfmatching_marketdata_sbe_v1_6.maximum_value = {}

-- Size: Maximum Value
lseg_ndfmatching_marketdata_sbe_v1_6.maximum_value.size = 8

-- Parse: Maximum Value
lseg_ndfmatching_marketdata_sbe_v1_6.maximum_value.parse = TvbRange.int64

-- Display: Maximum Value
lseg_ndfmatching_marketdata_sbe_v1_6.maximum_value.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Maximum Value: No Value"
  end

  return "Maximum Value: "..value
end

-- Translate: Maximum Value
lseg_ndfmatching_marketdata_sbe_v1_6.maximum_value.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/100000000
end

-- Dissect: Maximum Value
lseg_ndfmatching_marketdata_sbe_v1_6.maximum_value.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.maximum_value.size
  local range = buffer(offset, length)
  local raw = lseg_ndfmatching_marketdata_sbe_v1_6.maximum_value.parse(range)
  local value = lseg_ndfmatching_marketdata_sbe_v1_6.maximum_value.translate(raw)
  local display = lseg_ndfmatching_marketdata_sbe_v1_6.maximum_value.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.maximum_value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Entry Calculation Period

lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_calculation_period = {}

-- Size: Md Entry Calculation Period
lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_calculation_period.size = 4

-- Parse: Md Entry Calculation Period
lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_calculation_period.parse = TvbRange.int

-- Display: Md Entry Calculation Period
lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_calculation_period.display = function(value)
  -- Check if field has value
  if value == -2147483648 then
    return "Md Entry Calculation Period: No Value"
  end

  return "Md Entry Calculation Period: "..value
end

-- Dissect: Md Entry Calculation Period
lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_calculation_period.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_calculation_period.size
  local range = buffer(offset, length)
  local value = lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_calculation_period.parse(range)
  local display = lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_calculation_period.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.md_entry_calculation_period, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Entry Closing Time

lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_closing_time = {}

-- Size: Md Entry Closing Time
lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_closing_time.size = 8

-- Parse: Md Entry Closing Time
lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_closing_time.parse = TvbRange.uint64

-- Dissect: Md Entry Closing Time
lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_closing_time.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_closing_time.size
  local range = buffer(offset, length)
  local value = lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_closing_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.md_entry_closing_time
  if lseg_ndfmatching_marketdata_sbe_v1_6.timestamp_format == 3 then field = omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.md_entry_closing_time_utc end

  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Md Entry Closing Time: No Value")
    return offset + length, value
  end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Md Entry Id

lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_id = {}

-- Size: Md Entry Id
lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_id.size = 20

-- Display: Md Entry Id
lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Md Entry Id: No Value"
  end

  return "Md Entry Id: "..value
end

-- Dissect: Md Entry Id
lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_id.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_id.size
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

  local display = lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Md Entry Id: No Value"
  end

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.md_entry_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Entry Position No

lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_position_no = {}

-- Size: Md Entry Position No
lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_position_no.size = 4

-- Parse: Md Entry Position No
lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_position_no.parse = TvbRange.uint

-- Display: Md Entry Position No
lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_position_no.display = function(value)
  -- Check if field has value
  if value == 4294967295 then
    return "Md Entry Position No: No Value"
  end

  return "Md Entry Position No: "..value
end

-- Dissect: Md Entry Position No
lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_position_no.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_position_no.size
  local range = buffer(offset, length)
  local value = lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_position_no.parse(range)
  local display = lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_position_no.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.md_entry_position_no, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Entry Px

lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_px = {}

-- Size: Md Entry Px
lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_px.size = 8

-- Parse: Md Entry Px
lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_px.parse = TvbRange.int64

-- Display: Md Entry Px
lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_px.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Md Entry Px: No Value"
  end

  return "Md Entry Px: "..value
end

-- Translate: Md Entry Px
lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_px.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/100000000
end

-- Dissect: Md Entry Px
lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_px.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_px.size
  local range = buffer(offset, length)
  local raw = lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_px.parse(range)
  local value = lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_px.translate(raw)
  local display = lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_px.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.md_entry_px, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Entry Size

lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_size = {}

-- Size: Md Entry Size
lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_size.size = 8

-- Parse: Md Entry Size
lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_size.parse = TvbRange.int64

-- Display: Md Entry Size
lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_size.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Md Entry Size: No Value"
  end

  return "Md Entry Size: "..value
end

-- Translate: Md Entry Size
lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_size.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/100
end

-- Dissect: Md Entry Size
lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_size.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_size.size
  local range = buffer(offset, length)
  local raw = lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_size.parse(range)
  local value = lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_size.translate(raw)
  local display = lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_size.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.md_entry_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Entry Time

lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_time = {}

-- Size: Md Entry Time
lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_time.size = 8

-- Parse: Md Entry Time
lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_time.parse = TvbRange.uint64

-- Dissect: Md Entry Time
lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_time.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_time.size
  local range = buffer(offset, length)
  local value = lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.md_entry_time
  if lseg_ndfmatching_marketdata_sbe_v1_6.timestamp_format == 3 then field = omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.md_entry_time_utc end

  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Md Entry Time: No Value")
    return offset + length, value
  end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Md Entry Type

lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_type = {}

-- Size: Md Entry Type
lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_type.size = 1

-- Display: Md Entry Type
lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_type.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Md Entry Type: No Value"
  end

  if value == "0" then
    return "Md Entry Type: Bid (0)"
  end
  if value == "1" then
    return "Md Entry Type: Offer (1)"
  end
  if value == "2" then
    return "Md Entry Type: Trade (2)"
  end
  if value == "4" then
    return "Md Entry Type: Opening Price (4)"
  end
  if value == "5" then
    return "Md Entry Type: Closing Price (5)"
  end
  if value == "7" then
    return "Md Entry Type: High Price (7)"
  end
  if value == "8" then
    return "Md Entry Type: Low Price (8)"
  end
  if value == "9" then
    return "Md Entry Type: Vwap (9)"
  end
  if value == "g" then
    return "Md Entry Type: Last Traded Price (g)"
  end
  if value == "J" then
    return "Md Entry Type: Null Market (J)"
  end

  return "Md Entry Type: Unknown("..value..")"
end

-- Dissect: Md Entry Type
lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_type.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.md_entry_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Entry Type Optional: MDEntryType

lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_type_optional = {}

-- Size: Md Entry Type Optional
lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_type_optional.size = 1

-- Display: Md Entry Type Optional
lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_type_optional.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Md Entry Type Optional: No Value"
  end

  if value == "0" then
    return "Md Entry Type Optional: Bid (0)"
  end
  if value == "1" then
    return "Md Entry Type Optional: Offer (1)"
  end
  if value == "2" then
    return "Md Entry Type Optional: Trade (2)"
  end
  if value == "4" then
    return "Md Entry Type Optional: Opening Price (4)"
  end
  if value == "5" then
    return "Md Entry Type Optional: Closing Price (5)"
  end
  if value == "7" then
    return "Md Entry Type Optional: High Price (7)"
  end
  if value == "8" then
    return "Md Entry Type Optional: Low Price (8)"
  end
  if value == "9" then
    return "Md Entry Type Optional: Vwap (9)"
  end
  if value == "g" then
    return "Md Entry Type Optional: Last Traded Price (g)"
  end
  if value == "J" then
    return "Md Entry Type Optional: Null Market (J)"
  end
  if value == 0 then
    return "Md Entry Type Optional: No Value"
  end

  return "Md Entry Type Optional: Unknown("..value..")"
end

-- Dissect: Md Entry Type Optional
lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_type_optional.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_type_optional.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_type_optional.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Md Entry Type Optional: No Value"
  end

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.md_entry_type_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Halt Reason

lseg_ndfmatching_marketdata_sbe_v1_6.md_halt_reason = {}

-- Size: Md Halt Reason
lseg_ndfmatching_marketdata_sbe_v1_6.md_halt_reason.size = 1

-- Parse: Md Halt Reason
lseg_ndfmatching_marketdata_sbe_v1_6.md_halt_reason.parse = TvbRange.uint

-- Display: Md Halt Reason
lseg_ndfmatching_marketdata_sbe_v1_6.md_halt_reason.display = function(value)
  if value == 4 then
    return "Md Halt Reason: News Pending (4)"
  end
  if value == 100 then
    return "Md Halt Reason: Other (100)"
  end
  if value == 101 then
    return "Md Halt Reason: Circuit Breaker (101)"
  end
  if value == 102 then
    return "Md Halt Reason: Fast Market (102)"
  end
  if value == 103 then
    return "Md Halt Reason: System Problem (103)"
  end
  if value == 104 then
    return "Md Halt Reason: Instrument Status Change (104)"
  end
  if value == 105 then
    return "Md Halt Reason: System Failure (105)"
  end
  if value == 106 then
    return "Md Halt Reason: Invalid Instrument Setup (106)"
  end
  if value == 107 then
    return "Md Halt Reason: Clearing Halt (107)"
  end
  if value == 255 then
    return "Md Halt Reason: No Value"
  end

  return "Md Halt Reason: Unknown("..value..")"
end

-- Dissect: Md Halt Reason
lseg_ndfmatching_marketdata_sbe_v1_6.md_halt_reason.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.md_halt_reason.size
  local range = buffer(offset, length)
  local value = lseg_ndfmatching_marketdata_sbe_v1_6.md_halt_reason.parse(range)
  local display = lseg_ndfmatching_marketdata_sbe_v1_6.md_halt_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.md_halt_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Instance Id

lseg_ndfmatching_marketdata_sbe_v1_6.md_instance_id = {}

-- Size: Md Instance Id
lseg_ndfmatching_marketdata_sbe_v1_6.md_instance_id.size = 1

-- Parse: Md Instance Id
lseg_ndfmatching_marketdata_sbe_v1_6.md_instance_id.parse = TvbRange.uint

-- Display: Md Instance Id
lseg_ndfmatching_marketdata_sbe_v1_6.md_instance_id.display = function(value)
  return "Md Instance Id: "..value
end

-- Dissect: Md Instance Id
lseg_ndfmatching_marketdata_sbe_v1_6.md_instance_id.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.md_instance_id.size
  local range = buffer(offset, length)
  local value = lseg_ndfmatching_marketdata_sbe_v1_6.md_instance_id.parse(range)
  local display = lseg_ndfmatching_marketdata_sbe_v1_6.md_instance_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.md_instance_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Partition Id

lseg_ndfmatching_marketdata_sbe_v1_6.md_partition_id = {}

-- Size: Md Partition Id
lseg_ndfmatching_marketdata_sbe_v1_6.md_partition_id.size = 1

-- Parse: Md Partition Id
lseg_ndfmatching_marketdata_sbe_v1_6.md_partition_id.parse = TvbRange.uint

-- Display: Md Partition Id
lseg_ndfmatching_marketdata_sbe_v1_6.md_partition_id.display = function(value)
  return "Md Partition Id: "..value
end

-- Dissect: Md Partition Id
lseg_ndfmatching_marketdata_sbe_v1_6.md_partition_id.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.md_partition_id.size
  local range = buffer(offset, length)
  local value = lseg_ndfmatching_marketdata_sbe_v1_6.md_partition_id.parse(range)
  local display = lseg_ndfmatching_marketdata_sbe_v1_6.md_partition_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.md_partition_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Price Level

lseg_ndfmatching_marketdata_sbe_v1_6.md_price_level = {}

-- Size: Md Price Level
lseg_ndfmatching_marketdata_sbe_v1_6.md_price_level.size = 4

-- Parse: Md Price Level
lseg_ndfmatching_marketdata_sbe_v1_6.md_price_level.parse = TvbRange.uint

-- Display: Md Price Level
lseg_ndfmatching_marketdata_sbe_v1_6.md_price_level.display = function(value)
  -- Check if field has value
  if value == 4294967295 then
    return "Md Price Level: No Value"
  end

  return "Md Price Level: "..value
end

-- Dissect: Md Price Level
lseg_ndfmatching_marketdata_sbe_v1_6.md_price_level.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.md_price_level.size
  local range = buffer(offset, length)
  local value = lseg_ndfmatching_marketdata_sbe_v1_6.md_price_level.parse(range)
  local display = lseg_ndfmatching_marketdata_sbe_v1_6.md_price_level.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.md_price_level, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Primary Port

lseg_ndfmatching_marketdata_sbe_v1_6.md_primary_port = {}

-- Size: Md Primary Port
lseg_ndfmatching_marketdata_sbe_v1_6.md_primary_port.size = 2

-- Parse: Md Primary Port
lseg_ndfmatching_marketdata_sbe_v1_6.md_primary_port.parse = TvbRange.uint

-- Display: Md Primary Port
lseg_ndfmatching_marketdata_sbe_v1_6.md_primary_port.display = function(value)
  -- Check if field has value
  if value == 65535 then
    return "Md Primary Port: No Value"
  end

  return "Md Primary Port: "..value
end

-- Dissect: Md Primary Port
lseg_ndfmatching_marketdata_sbe_v1_6.md_primary_port.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.md_primary_port.size
  local range = buffer(offset, length)
  local value = lseg_ndfmatching_marketdata_sbe_v1_6.md_primary_port.parse(range)
  local display = lseg_ndfmatching_marketdata_sbe_v1_6.md_primary_port.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.md_primary_port, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Req Id

lseg_ndfmatching_marketdata_sbe_v1_6.md_req_id = {}

-- Size: Md Req Id
lseg_ndfmatching_marketdata_sbe_v1_6.md_req_id.size = 8

-- Display: Md Req Id
lseg_ndfmatching_marketdata_sbe_v1_6.md_req_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Md Req Id: No Value"
  end

  return "Md Req Id: "..value
end

-- Dissect: Md Req Id
lseg_ndfmatching_marketdata_sbe_v1_6.md_req_id.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.md_req_id.size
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

  local display = lseg_ndfmatching_marketdata_sbe_v1_6.md_req_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.md_req_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Req Rej Reason Data

lseg_ndfmatching_marketdata_sbe_v1_6.md_req_rej_reason_data = {}

-- Display: Md Req Rej Reason Data
lseg_ndfmatching_marketdata_sbe_v1_6.md_req_rej_reason_data.display = function(value)
  return "Md Req Rej Reason Data: "..value
end

-- Dissect runtime sized field: Md Req Rej Reason Data
lseg_ndfmatching_marketdata_sbe_v1_6.md_req_rej_reason_data.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string(ENC_UTF_8)
  local display = lseg_ndfmatching_marketdata_sbe_v1_6.md_req_rej_reason_data.display(value, packet, parent, size)

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.md_req_rej_reason_data, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Md Req Rej Reason Length

lseg_ndfmatching_marketdata_sbe_v1_6.md_req_rej_reason_length = {}

-- Size: Md Req Rej Reason Length
lseg_ndfmatching_marketdata_sbe_v1_6.md_req_rej_reason_length.size = 2

-- Parse: Md Req Rej Reason Length
lseg_ndfmatching_marketdata_sbe_v1_6.md_req_rej_reason_length.parse = TvbRange.uint

-- Display: Md Req Rej Reason Length
lseg_ndfmatching_marketdata_sbe_v1_6.md_req_rej_reason_length.display = function(value)
  return "Md Req Rej Reason Length: "..value
end

-- Dissect: Md Req Rej Reason Length
lseg_ndfmatching_marketdata_sbe_v1_6.md_req_rej_reason_length.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.md_req_rej_reason_length.size
  local range = buffer(offset, length)
  local value = lseg_ndfmatching_marketdata_sbe_v1_6.md_req_rej_reason_length.parse(range)
  local display = lseg_ndfmatching_marketdata_sbe_v1_6.md_req_rej_reason_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.md_req_rej_reason_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Secondary Port

lseg_ndfmatching_marketdata_sbe_v1_6.md_secondary_port = {}

-- Size: Md Secondary Port
lseg_ndfmatching_marketdata_sbe_v1_6.md_secondary_port.size = 2

-- Parse: Md Secondary Port
lseg_ndfmatching_marketdata_sbe_v1_6.md_secondary_port.parse = TvbRange.uint

-- Display: Md Secondary Port
lseg_ndfmatching_marketdata_sbe_v1_6.md_secondary_port.display = function(value)
  -- Check if field has value
  if value == 65535 then
    return "Md Secondary Port: No Value"
  end

  return "Md Secondary Port: "..value
end

-- Dissect: Md Secondary Port
lseg_ndfmatching_marketdata_sbe_v1_6.md_secondary_port.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.md_secondary_port.size
  local range = buffer(offset, length)
  local value = lseg_ndfmatching_marketdata_sbe_v1_6.md_secondary_port.parse(range)
  local display = lseg_ndfmatching_marketdata_sbe_v1_6.md_secondary_port.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.md_secondary_port, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Security Trading Status

lseg_ndfmatching_marketdata_sbe_v1_6.md_security_trading_status = {}

-- Size: Md Security Trading Status
lseg_ndfmatching_marketdata_sbe_v1_6.md_security_trading_status.size = 1

-- Parse: Md Security Trading Status
lseg_ndfmatching_marketdata_sbe_v1_6.md_security_trading_status.parse = TvbRange.uint

-- Display: Md Security Trading Status
lseg_ndfmatching_marketdata_sbe_v1_6.md_security_trading_status.labels = {
  [2] = "Md Security Trading Status: Halt (2)",
  [17] = "Md Security Trading Status: Regular Trading (17)",
  [26] = "Md Security Trading Status: Post Close (26)",
  [100] = "Md Security Trading Status: Pre Trading (100)",
  [111] = "Md Security Trading Status: Pause (111)",
  [199] = "Md Security Trading Status: No Active Session (199)",
}

lseg_ndfmatching_marketdata_sbe_v1_6.md_security_trading_status.display = function(value)
  return lseg_ndfmatching_marketdata_sbe_v1_6.md_security_trading_status.labels[value] or "Md Security Trading Status: Unknown("..value..")"
end

-- Dissect: Md Security Trading Status
lseg_ndfmatching_marketdata_sbe_v1_6.md_security_trading_status.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.md_security_trading_status.size
  local range = buffer(offset, length)
  local value = lseg_ndfmatching_marketdata_sbe_v1_6.md_security_trading_status.parse(range)
  local display = lseg_ndfmatching_marketdata_sbe_v1_6.md_security_trading_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.md_security_trading_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Security Trading Status Optional: MDSecurityTradingStatus

lseg_ndfmatching_marketdata_sbe_v1_6.md_security_trading_status_optional = {}

-- Size: Md Security Trading Status Optional
lseg_ndfmatching_marketdata_sbe_v1_6.md_security_trading_status_optional.size = 1

-- Parse: Md Security Trading Status Optional
lseg_ndfmatching_marketdata_sbe_v1_6.md_security_trading_status_optional.parse = TvbRange.uint

-- Display: Md Security Trading Status Optional
lseg_ndfmatching_marketdata_sbe_v1_6.md_security_trading_status_optional.display = function(value)
  if value == 2 then
    return "Md Security Trading Status Optional: Halt (2)"
  end
  if value == 17 then
    return "Md Security Trading Status Optional: Regular Trading (17)"
  end
  if value == 26 then
    return "Md Security Trading Status Optional: Post Close (26)"
  end
  if value == 100 then
    return "Md Security Trading Status Optional: Pre Trading (100)"
  end
  if value == 111 then
    return "Md Security Trading Status Optional: Pause (111)"
  end
  if value == 199 then
    return "Md Security Trading Status Optional: No Active Session (199)"
  end
  if value == 255 then
    return "Md Security Trading Status Optional: No Value"
  end

  return "Md Security Trading Status Optional: Unknown("..value..")"
end

-- Dissect: Md Security Trading Status Optional
lseg_ndfmatching_marketdata_sbe_v1_6.md_security_trading_status_optional.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.md_security_trading_status_optional.size
  local range = buffer(offset, length)
  local value = lseg_ndfmatching_marketdata_sbe_v1_6.md_security_trading_status_optional.parse(range)
  local display = lseg_ndfmatching_marketdata_sbe_v1_6.md_security_trading_status_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.md_security_trading_status_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Sub Book Type

lseg_ndfmatching_marketdata_sbe_v1_6.md_sub_book_type = {}

-- Size: Md Sub Book Type
lseg_ndfmatching_marketdata_sbe_v1_6.md_sub_book_type.size = 1

-- Parse: Md Sub Book Type
lseg_ndfmatching_marketdata_sbe_v1_6.md_sub_book_type.parse = TvbRange.uint

-- Display: Md Sub Book Type
lseg_ndfmatching_marketdata_sbe_v1_6.md_sub_book_type.labels = {
  [1] = "Md Sub Book Type: Matching (1)",
}

lseg_ndfmatching_marketdata_sbe_v1_6.md_sub_book_type.display = function(value)
  return lseg_ndfmatching_marketdata_sbe_v1_6.md_sub_book_type.labels[value] or "Md Sub Book Type: Unknown("..value..")"
end

-- Dissect: Md Sub Book Type
lseg_ndfmatching_marketdata_sbe_v1_6.md_sub_book_type.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.md_sub_book_type.size
  local range = buffer(offset, length)
  local value = lseg_ndfmatching_marketdata_sbe_v1_6.md_sub_book_type.parse(range)
  local display = lseg_ndfmatching_marketdata_sbe_v1_6.md_sub_book_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.md_sub_book_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Sub Book Type Optional: MDSubBookType

lseg_ndfmatching_marketdata_sbe_v1_6.md_sub_book_type_optional = {}

-- Size: Md Sub Book Type Optional
lseg_ndfmatching_marketdata_sbe_v1_6.md_sub_book_type_optional.size = 1

-- Parse: Md Sub Book Type Optional
lseg_ndfmatching_marketdata_sbe_v1_6.md_sub_book_type_optional.parse = TvbRange.uint

-- Display: Md Sub Book Type Optional
lseg_ndfmatching_marketdata_sbe_v1_6.md_sub_book_type_optional.display = function(value)
  if value == 255 then
    return "Md Sub Book Type Optional: No Value"
  end
  if value == 1 then
    return "Md Sub Book Type Optional: Matching (1)"
  end

  return "Md Sub Book Type Optional: Unknown("..value..")"
end

-- Dissect: Md Sub Book Type Optional
lseg_ndfmatching_marketdata_sbe_v1_6.md_sub_book_type_optional.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.md_sub_book_type_optional.size
  local range = buffer(offset, length)
  local value = lseg_ndfmatching_marketdata_sbe_v1_6.md_sub_book_type_optional.parse(range)
  local display = lseg_ndfmatching_marketdata_sbe_v1_6.md_sub_book_type_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.md_sub_book_type_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Update Action

lseg_ndfmatching_marketdata_sbe_v1_6.md_update_action = {}

-- Size: Md Update Action
lseg_ndfmatching_marketdata_sbe_v1_6.md_update_action.size = 1

-- Display: Md Update Action
lseg_ndfmatching_marketdata_sbe_v1_6.md_update_action.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Md Update Action: No Value"
  end

  if value == "0" then
    return "Md Update Action: New (0)"
  end
  if value == "1" then
    return "Md Update Action: Change (1)"
  end
  if value == "2" then
    return "Md Update Action: Delete (2)"
  end

  return "Md Update Action: Unknown("..value..")"
end

-- Dissect: Md Update Action
lseg_ndfmatching_marketdata_sbe_v1_6.md_update_action.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.md_update_action.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = lseg_ndfmatching_marketdata_sbe_v1_6.md_update_action.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.md_update_action, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Event Source

lseg_ndfmatching_marketdata_sbe_v1_6.message_event_source = {}

-- Size: Message Event Source
lseg_ndfmatching_marketdata_sbe_v1_6.message_event_source.size = 1

-- Parse: Message Event Source
lseg_ndfmatching_marketdata_sbe_v1_6.message_event_source.parse = TvbRange.uint

-- Display: Message Event Source
lseg_ndfmatching_marketdata_sbe_v1_6.message_event_source.display = function(value)
  if value == 0 then
    return "Message Event Source: Normal (0)"
  end
  if value == 1 then
    return "Message Event Source: Md Replenishment (1)"
  end
  if value == 2 then
    return "Message Event Source: Buffered Connection (2)"
  end
  if value == 3 then
    return "Message Event Source: Periodic Md Update (3)"
  end
  if value == 255 then
    return "Message Event Source: No Value"
  end

  return "Message Event Source: Unknown("..value..")"
end

-- Dissect: Message Event Source
lseg_ndfmatching_marketdata_sbe_v1_6.message_event_source.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.message_event_source.size
  local range = buffer(offset, length)
  local value = lseg_ndfmatching_marketdata_sbe_v1_6.message_event_source.parse(range)
  local display = lseg_ndfmatching_marketdata_sbe_v1_6.message_event_source.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.message_event_source, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: Total message length

lseg_ndfmatching_marketdata_sbe_v1_6.message_length = {}

-- Size: Message Length
lseg_ndfmatching_marketdata_sbe_v1_6.message_length.size = 4

-- Parse: Message Length
lseg_ndfmatching_marketdata_sbe_v1_6.message_length.parse = TvbRange.uint

-- Display: Message Length
lseg_ndfmatching_marketdata_sbe_v1_6.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
lseg_ndfmatching_marketdata_sbe_v1_6.message_length.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.message_length.size
  local range = buffer(offset, length)
  local value = lseg_ndfmatching_marketdata_sbe_v1_6.message_length.parse(range)
  local display = lseg_ndfmatching_marketdata_sbe_v1_6.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type

lseg_ndfmatching_marketdata_sbe_v1_6.message_type = {}

-- Size: Message Type
lseg_ndfmatching_marketdata_sbe_v1_6.message_type.size = 1

-- Display: Message Type
lseg_ndfmatching_marketdata_sbe_v1_6.message_type.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Message Type: No Value"
  end

  if value == "N" then
    return "Message Type: Negotiate (N)"
  end
  if value == "O" then
    return "Message Type: Negotiation Response (O)"
  end
  if value == "P" then
    return "Message Type: Negotiation Reject (P)"
  end
  if value == "E" then
    return "Message Type: Establish (E)"
  end
  if value == "F" then
    return "Message Type: Establishment Ack (F)"
  end
  if value == "G" then
    return "Message Type: Establishment Reject (G)"
  end
  if value == "T" then
    return "Message Type: Terminate (T)"
  end
  if value == "H" then
    return "Message Type: Unsequenced Heartbeat (H)"
  end
  if value == "A" then
    return "Message Type: Topic (A)"
  end
  if value == "C" then
    return "Message Type: Context (C)"
  end
  if value == "B" then
    return "Message Type: Finished Sending (B)"
  end

  return "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
lseg_ndfmatching_marketdata_sbe_v1_6.message_type.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.message_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = lseg_ndfmatching_marketdata_sbe_v1_6.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Min Iceberg Order Tip Size

lseg_ndfmatching_marketdata_sbe_v1_6.min_iceberg_order_tip_size = {}

-- Size: Min Iceberg Order Tip Size
lseg_ndfmatching_marketdata_sbe_v1_6.min_iceberg_order_tip_size.size = 8

-- Parse: Min Iceberg Order Tip Size
lseg_ndfmatching_marketdata_sbe_v1_6.min_iceberg_order_tip_size.parse = TvbRange.int64

-- Display: Min Iceberg Order Tip Size
lseg_ndfmatching_marketdata_sbe_v1_6.min_iceberg_order_tip_size.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Min Iceberg Order Tip Size: No Value"
  end

  return "Min Iceberg Order Tip Size: "..value
end

-- Translate: Min Iceberg Order Tip Size
lseg_ndfmatching_marketdata_sbe_v1_6.min_iceberg_order_tip_size.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/100
end

-- Dissect: Min Iceberg Order Tip Size
lseg_ndfmatching_marketdata_sbe_v1_6.min_iceberg_order_tip_size.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.min_iceberg_order_tip_size.size
  local range = buffer(offset, length)
  local raw = lseg_ndfmatching_marketdata_sbe_v1_6.min_iceberg_order_tip_size.parse(range)
  local value = lseg_ndfmatching_marketdata_sbe_v1_6.min_iceberg_order_tip_size.translate(raw)
  local display = lseg_ndfmatching_marketdata_sbe_v1_6.min_iceberg_order_tip_size.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.min_iceberg_order_tip_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Min Qty

lseg_ndfmatching_marketdata_sbe_v1_6.min_qty = {}

-- Size: Min Qty
lseg_ndfmatching_marketdata_sbe_v1_6.min_qty.size = 8

-- Parse: Min Qty
lseg_ndfmatching_marketdata_sbe_v1_6.min_qty.parse = TvbRange.int64

-- Display: Min Qty
lseg_ndfmatching_marketdata_sbe_v1_6.min_qty.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Min Qty: No Value"
  end

  return "Min Qty: "..value
end

-- Translate: Min Qty
lseg_ndfmatching_marketdata_sbe_v1_6.min_qty.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/100
end

-- Dissect: Min Qty
lseg_ndfmatching_marketdata_sbe_v1_6.min_qty.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.min_qty.size
  local range = buffer(offset, length)
  local raw = lseg_ndfmatching_marketdata_sbe_v1_6.min_qty.parse(range)
  local value = lseg_ndfmatching_marketdata_sbe_v1_6.min_qty.translate(raw)
  local display = lseg_ndfmatching_marketdata_sbe_v1_6.min_qty.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.min_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Min Replenish Delay

lseg_ndfmatching_marketdata_sbe_v1_6.min_replenish_delay = {}

-- Size: Min Replenish Delay
lseg_ndfmatching_marketdata_sbe_v1_6.min_replenish_delay.size = 4

-- Parse: Min Replenish Delay
lseg_ndfmatching_marketdata_sbe_v1_6.min_replenish_delay.parse = TvbRange.int

-- Display: Min Replenish Delay
lseg_ndfmatching_marketdata_sbe_v1_6.min_replenish_delay.display = function(value)
  -- Check if field has value
  if value == -2147483648 then
    return "Min Replenish Delay: No Value"
  end

  return "Min Replenish Delay: "..value
end

-- Dissect: Min Replenish Delay
lseg_ndfmatching_marketdata_sbe_v1_6.min_replenish_delay.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.min_replenish_delay.size
  local range = buffer(offset, length)
  local value = lseg_ndfmatching_marketdata_sbe_v1_6.min_replenish_delay.parse(range)
  local display = lseg_ndfmatching_marketdata_sbe_v1_6.min_replenish_delay.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.min_replenish_delay, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Minimum Quote Life

lseg_ndfmatching_marketdata_sbe_v1_6.minimum_quote_life = {}

-- Size: Minimum Quote Life
lseg_ndfmatching_marketdata_sbe_v1_6.minimum_quote_life.size = 4

-- Parse: Minimum Quote Life
lseg_ndfmatching_marketdata_sbe_v1_6.minimum_quote_life.parse = TvbRange.uint

-- Display: Minimum Quote Life
lseg_ndfmatching_marketdata_sbe_v1_6.minimum_quote_life.display = function(value)
  -- Check if field has value
  if value == 4294967295 then
    return "Minimum Quote Life: No Value"
  end

  return "Minimum Quote Life: "..value
end

-- Dissect: Minimum Quote Life
lseg_ndfmatching_marketdata_sbe_v1_6.minimum_quote_life.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.minimum_quote_life.size
  local range = buffer(offset, length)
  local value = lseg_ndfmatching_marketdata_sbe_v1_6.minimum_quote_life.parse(range)
  local display = lseg_ndfmatching_marketdata_sbe_v1_6.minimum_quote_life.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.minimum_quote_life, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Minimum Value

lseg_ndfmatching_marketdata_sbe_v1_6.minimum_value = {}

-- Size: Minimum Value
lseg_ndfmatching_marketdata_sbe_v1_6.minimum_value.size = 8

-- Parse: Minimum Value
lseg_ndfmatching_marketdata_sbe_v1_6.minimum_value.parse = TvbRange.int64

-- Display: Minimum Value
lseg_ndfmatching_marketdata_sbe_v1_6.minimum_value.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Minimum Value: No Value"
  end

  return "Minimum Value: "..value
end

-- Translate: Minimum Value
lseg_ndfmatching_marketdata_sbe_v1_6.minimum_value.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/100000000
end

-- Dissect: Minimum Value
lseg_ndfmatching_marketdata_sbe_v1_6.minimum_value.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.minimum_value.size
  local range = buffer(offset, length)
  local raw = lseg_ndfmatching_marketdata_sbe_v1_6.minimum_value.parse(range)
  local value = lseg_ndfmatching_marketdata_sbe_v1_6.minimum_value.translate(raw)
  local display = lseg_ndfmatching_marketdata_sbe_v1_6.minimum_value.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.minimum_value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- New Password

lseg_ndfmatching_marketdata_sbe_v1_6.new_password = {}

-- Size: New Password
lseg_ndfmatching_marketdata_sbe_v1_6.new_password.size = 15

-- Display: New Password
lseg_ndfmatching_marketdata_sbe_v1_6.new_password.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "New Password: No Value"
  end

  return "New Password: "..value
end

-- Dissect: New Password
lseg_ndfmatching_marketdata_sbe_v1_6.new_password.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.new_password.size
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

  local display = lseg_ndfmatching_marketdata_sbe_v1_6.new_password.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "New Password: No Value"
  end

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.new_password, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Next Seq No

lseg_ndfmatching_marketdata_sbe_v1_6.next_seq_no = {}

-- Size: Next Seq No
lseg_ndfmatching_marketdata_sbe_v1_6.next_seq_no.size = 8

-- Parse: Next Seq No
lseg_ndfmatching_marketdata_sbe_v1_6.next_seq_no.parse = TvbRange.uint64

-- Display: Next Seq No
lseg_ndfmatching_marketdata_sbe_v1_6.next_seq_no.display = function(value)
  return "Next Seq No: "..value
end

-- Dissect: Next Seq No
lseg_ndfmatching_marketdata_sbe_v1_6.next_seq_no.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.next_seq_no.size
  local range = buffer(offset, length)
  local value = lseg_ndfmatching_marketdata_sbe_v1_6.next_seq_no.parse(range)
  local display = lseg_ndfmatching_marketdata_sbe_v1_6.next_seq_no.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.next_seq_no, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Nonce

lseg_ndfmatching_marketdata_sbe_v1_6.nonce = {}

-- Size: Nonce
lseg_ndfmatching_marketdata_sbe_v1_6.nonce.size = 16

-- Parse: Nonce
lseg_ndfmatching_marketdata_sbe_v1_6.nonce.parse = TvbRange.bytes

-- Display: Nonce
lseg_ndfmatching_marketdata_sbe_v1_6.nonce.display = function(value)
  return "Nonce: "..value
end

-- Dissect: Nonce
lseg_ndfmatching_marketdata_sbe_v1_6.nonce.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.nonce.size
  local range = buffer(offset, length)
  local value = lseg_ndfmatching_marketdata_sbe_v1_6.nonce.parse(range):tohex(false, " ")
  local display = lseg_ndfmatching_marketdata_sbe_v1_6.nonce.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.nonce, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Num Groups

lseg_ndfmatching_marketdata_sbe_v1_6.num_groups = {}

-- Size: Num Groups
lseg_ndfmatching_marketdata_sbe_v1_6.num_groups.size = 2

-- Parse: Num Groups
lseg_ndfmatching_marketdata_sbe_v1_6.num_groups.parse = TvbRange.uint

-- Display: Num Groups
lseg_ndfmatching_marketdata_sbe_v1_6.num_groups.display = function(value)
  return "Num Groups: "..value
end

-- Dissect: Num Groups
lseg_ndfmatching_marketdata_sbe_v1_6.num_groups.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.num_groups.size
  local range = buffer(offset, length)
  local value = lseg_ndfmatching_marketdata_sbe_v1_6.num_groups.parse(range)
  local display = lseg_ndfmatching_marketdata_sbe_v1_6.num_groups.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.num_groups, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Num In Group

lseg_ndfmatching_marketdata_sbe_v1_6.num_in_group = {}

-- Size: Num In Group
lseg_ndfmatching_marketdata_sbe_v1_6.num_in_group.size = 2

-- Parse: Num In Group
lseg_ndfmatching_marketdata_sbe_v1_6.num_in_group.parse = TvbRange.uint

-- Display: Num In Group
lseg_ndfmatching_marketdata_sbe_v1_6.num_in_group.display = function(value)
  return "Num In Group: "..value
end

-- Dissect: Num In Group
lseg_ndfmatching_marketdata_sbe_v1_6.num_in_group.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.num_in_group.size
  local range = buffer(offset, length)
  local value = lseg_ndfmatching_marketdata_sbe_v1_6.num_in_group.parse(range)
  local display = lseg_ndfmatching_marketdata_sbe_v1_6.num_in_group.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.num_in_group, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Num Var Data Fields

lseg_ndfmatching_marketdata_sbe_v1_6.num_var_data_fields = {}

-- Size: Num Var Data Fields
lseg_ndfmatching_marketdata_sbe_v1_6.num_var_data_fields.size = 2

-- Parse: Num Var Data Fields
lseg_ndfmatching_marketdata_sbe_v1_6.num_var_data_fields.parse = TvbRange.uint

-- Display: Num Var Data Fields
lseg_ndfmatching_marketdata_sbe_v1_6.num_var_data_fields.display = function(value)
  return "Num Var Data Fields: "..value
end

-- Dissect: Num Var Data Fields
lseg_ndfmatching_marketdata_sbe_v1_6.num_var_data_fields.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.num_var_data_fields.size
  local range = buffer(offset, length)
  local value = lseg_ndfmatching_marketdata_sbe_v1_6.num_var_data_fields.parse(range)
  local display = lseg_ndfmatching_marketdata_sbe_v1_6.num_var_data_fields.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.num_var_data_fields, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Orders

lseg_ndfmatching_marketdata_sbe_v1_6.number_of_orders = {}

-- Size: Number Of Orders
lseg_ndfmatching_marketdata_sbe_v1_6.number_of_orders.size = 4

-- Parse: Number Of Orders
lseg_ndfmatching_marketdata_sbe_v1_6.number_of_orders.parse = TvbRange.uint

-- Display: Number Of Orders
lseg_ndfmatching_marketdata_sbe_v1_6.number_of_orders.display = function(value)
  -- Check if field has value
  if value == 4294967295 then
    return "Number Of Orders: No Value"
  end

  return "Number Of Orders: "..value
end

-- Dissect: Number Of Orders
lseg_ndfmatching_marketdata_sbe_v1_6.number_of_orders.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.number_of_orders.size
  local range = buffer(offset, length)
  local value = lseg_ndfmatching_marketdata_sbe_v1_6.number_of_orders.parse(range)
  local display = lseg_ndfmatching_marketdata_sbe_v1_6.number_of_orders.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.number_of_orders, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ord P Fill

lseg_ndfmatching_marketdata_sbe_v1_6.ord_p_fill = {}

-- Size: Ord P Fill
lseg_ndfmatching_marketdata_sbe_v1_6.ord_p_fill.size = 1

-- Parse: Ord P Fill
lseg_ndfmatching_marketdata_sbe_v1_6.ord_p_fill.parse = TvbRange.uint

-- Display: Ord P Fill
lseg_ndfmatching_marketdata_sbe_v1_6.ord_p_fill.display = function(value)
  if value == 0 then
    return "Ord P Fill: False (0)"
  end
  if value == 1 then
    return "Ord P Fill: True (1)"
  end
  if value == 255 then
    return "Ord P Fill: No Value"
  end

  return "Ord P Fill: Unknown("..value..")"
end

-- Dissect: Ord P Fill
lseg_ndfmatching_marketdata_sbe_v1_6.ord_p_fill.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.ord_p_fill.size
  local range = buffer(offset, length)
  local value = lseg_ndfmatching_marketdata_sbe_v1_6.ord_p_fill.parse(range)
  local display = lseg_ndfmatching_marketdata_sbe_v1_6.ord_p_fill.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.ord_p_fill, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Party Id

lseg_ndfmatching_marketdata_sbe_v1_6.party_id = {}

-- Size: Party Id
lseg_ndfmatching_marketdata_sbe_v1_6.party_id.size = 8

-- Display: Party Id
lseg_ndfmatching_marketdata_sbe_v1_6.party_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Party Id: No Value"
  end

  return "Party Id: "..value
end

-- Dissect: Party Id
lseg_ndfmatching_marketdata_sbe_v1_6.party_id.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.party_id.size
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

  local display = lseg_ndfmatching_marketdata_sbe_v1_6.party_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Party Id: No Value"
  end

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.party_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Party Id Source

lseg_ndfmatching_marketdata_sbe_v1_6.party_id_source = {}

-- Size: Party Id Source
lseg_ndfmatching_marketdata_sbe_v1_6.party_id_source.size = 1

-- Display: Party Id Source
lseg_ndfmatching_marketdata_sbe_v1_6.party_id_source.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Party Id Source: No Value"
  end

  if value == "D" then
    return "Party Id Source: Proprietary Customcode (D)"
  end
  if value == 0 then
    return "Party Id Source: No Value"
  end

  return "Party Id Source: Unknown("..value..")"
end

-- Dissect: Party Id Source
lseg_ndfmatching_marketdata_sbe_v1_6.party_id_source.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.party_id_source.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = lseg_ndfmatching_marketdata_sbe_v1_6.party_id_source.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Party Id Source: No Value"
  end

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.party_id_source, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Party Role

lseg_ndfmatching_marketdata_sbe_v1_6.party_role = {}

-- Size: Party Role
lseg_ndfmatching_marketdata_sbe_v1_6.party_role.size = 1

-- Parse: Party Role
lseg_ndfmatching_marketdata_sbe_v1_6.party_role.parse = TvbRange.uint

-- Display: Party Role
lseg_ndfmatching_marketdata_sbe_v1_6.party_role.display = function(value)
  if value == 1 then
    return "Party Role: Trading Firm (1)"
  end
  if value == 255 then
    return "Party Role: No Value"
  end

  return "Party Role: Unknown("..value..")"
end

-- Dissect: Party Role
lseg_ndfmatching_marketdata_sbe_v1_6.party_role.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.party_role.size
  local range = buffer(offset, length)
  local value = lseg_ndfmatching_marketdata_sbe_v1_6.party_role.parse(range)
  local display = lseg_ndfmatching_marketdata_sbe_v1_6.party_role.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.party_role, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Password

lseg_ndfmatching_marketdata_sbe_v1_6.password = {}

-- Size: Password
lseg_ndfmatching_marketdata_sbe_v1_6.password.size = 15

-- Display: Password
lseg_ndfmatching_marketdata_sbe_v1_6.password.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Password: No Value"
  end

  return "Password: "..value
end

-- Dissect: Password
lseg_ndfmatching_marketdata_sbe_v1_6.password.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.password.size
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

  local display = lseg_ndfmatching_marketdata_sbe_v1_6.password.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Password: No Value"
  end

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.password, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Rate Precision

lseg_ndfmatching_marketdata_sbe_v1_6.rate_precision = {}

-- Size: Rate Precision
lseg_ndfmatching_marketdata_sbe_v1_6.rate_precision.size = 8

-- Parse: Rate Precision
lseg_ndfmatching_marketdata_sbe_v1_6.rate_precision.parse = TvbRange.int64

-- Display: Rate Precision
lseg_ndfmatching_marketdata_sbe_v1_6.rate_precision.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Rate Precision: No Value"
  end

  return "Rate Precision: "..value
end

-- Dissect: Rate Precision
lseg_ndfmatching_marketdata_sbe_v1_6.rate_precision.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.rate_precision.size
  local range = buffer(offset, length)
  local value = lseg_ndfmatching_marketdata_sbe_v1_6.rate_precision.parse(range)
  local display = lseg_ndfmatching_marketdata_sbe_v1_6.rate_precision.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.rate_precision, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reason Data

lseg_ndfmatching_marketdata_sbe_v1_6.reason_data = {}

-- Display: Reason Data
lseg_ndfmatching_marketdata_sbe_v1_6.reason_data.display = function(value)
  return "Reason Data: "..value
end

-- Dissect runtime sized field: Reason Data
lseg_ndfmatching_marketdata_sbe_v1_6.reason_data.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string(ENC_UTF_8)
  local display = lseg_ndfmatching_marketdata_sbe_v1_6.reason_data.display(value, packet, parent, size)

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.reason_data, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Reason Length

lseg_ndfmatching_marketdata_sbe_v1_6.reason_length = {}

-- Size: Reason Length
lseg_ndfmatching_marketdata_sbe_v1_6.reason_length.size = 2

-- Parse: Reason Length
lseg_ndfmatching_marketdata_sbe_v1_6.reason_length.parse = TvbRange.uint

-- Display: Reason Length
lseg_ndfmatching_marketdata_sbe_v1_6.reason_length.display = function(value)
  return "Reason Length: "..value
end

-- Dissect: Reason Length
lseg_ndfmatching_marketdata_sbe_v1_6.reason_length.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.reason_length.size
  local range = buffer(offset, length)
  local value = lseg_ndfmatching_marketdata_sbe_v1_6.reason_length.parse(range)
  local display = lseg_ndfmatching_marketdata_sbe_v1_6.reason_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.reason_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reject Code

lseg_ndfmatching_marketdata_sbe_v1_6.reject_code = {}

-- Size: Reject Code
lseg_ndfmatching_marketdata_sbe_v1_6.reject_code.size = 1

-- Display: Reject Code
lseg_ndfmatching_marketdata_sbe_v1_6.reject_code.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Reject Code: No Value"
  end

  if value == "B" then
    return "Reject Code: Session Blocked (B)"
  end
  if value == "C" then
    return "Reject Code: Credentials (C)"
  end
  if value == "D" then
    return "Reject Code: Duplicate Id (D)"
  end
  if value == "E" then
    return "Reject Code: Already Established (E)"
  end
  if value == "F" then
    return "Reject Code: Flow Type Not Supported (F)"
  end
  if value == "K" then
    return "Reject Code: Keepalive Interval (K)"
  end
  if value == "N" then
    return "Reject Code: Unnegotiated (N)"
  end
  if value == "U" then
    return "Reject Code: Unspecified (U)"
  end

  return "Reject Code: Unknown("..value..")"
end

-- Dissect: Reject Code
lseg_ndfmatching_marketdata_sbe_v1_6.reject_code.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.reject_code.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = lseg_ndfmatching_marketdata_sbe_v1_6.reject_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.reject_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Right Dps

lseg_ndfmatching_marketdata_sbe_v1_6.right_dps = {}

-- Size: Right Dps
lseg_ndfmatching_marketdata_sbe_v1_6.right_dps.size = 1

-- Parse: Right Dps
lseg_ndfmatching_marketdata_sbe_v1_6.right_dps.parse = TvbRange.uint

-- Display: Right Dps
lseg_ndfmatching_marketdata_sbe_v1_6.right_dps.display = function(value)
  -- Check if field has value
  if value == 255 then
    return "Right Dps: No Value"
  end

  return "Right Dps: "..value
end

-- Dissect: Right Dps
lseg_ndfmatching_marketdata_sbe_v1_6.right_dps.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.right_dps.size
  local range = buffer(offset, length)
  local value = lseg_ndfmatching_marketdata_sbe_v1_6.right_dps.parse(range)
  local display = lseg_ndfmatching_marketdata_sbe_v1_6.right_dps.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.right_dps, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Schema Id: Specific to the XML schema file

lseg_ndfmatching_marketdata_sbe_v1_6.schema_id = {}

-- Size: Schema Id
lseg_ndfmatching_marketdata_sbe_v1_6.schema_id.size = 2

-- Parse: Schema Id
lseg_ndfmatching_marketdata_sbe_v1_6.schema_id.parse = TvbRange.uint

-- Display: Schema Id
lseg_ndfmatching_marketdata_sbe_v1_6.schema_id.display = function(value)
  if value == 101 then
    return "Schema Id: PrivateMarketFeedProcessor (101)"
  end

  return "Schema Id: Unknown("..value..")"
end

-- Dissect: Schema Id
lseg_ndfmatching_marketdata_sbe_v1_6.schema_id.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.schema_id.size
  local range = buffer(offset, length)
  local value = lseg_ndfmatching_marketdata_sbe_v1_6.schema_id.parse(range)
  local display = lseg_ndfmatching_marketdata_sbe_v1_6.schema_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.schema_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Screened Md Request Type

lseg_ndfmatching_marketdata_sbe_v1_6.screened_md_request_type = {}

-- Size: Screened Md Request Type
lseg_ndfmatching_marketdata_sbe_v1_6.screened_md_request_type.size = 1

-- Parse: Screened Md Request Type
lseg_ndfmatching_marketdata_sbe_v1_6.screened_md_request_type.parse = TvbRange.uint

-- Display: Screened Md Request Type
lseg_ndfmatching_marketdata_sbe_v1_6.screened_md_request_type.display = function(value)
  if value == 0 then
    return "Screened Md Request Type: Unscreened (0)"
  end
  if value == 1 then
    return "Screened Md Request Type: Screened (1)"
  end
  if value == 2 then
    return "Screened Md Request Type: Both (2)"
  end
  if value == 255 then
    return "Screened Md Request Type: No Value"
  end

  return "Screened Md Request Type: Unknown("..value..")"
end

-- Dissect: Screened Md Request Type
lseg_ndfmatching_marketdata_sbe_v1_6.screened_md_request_type.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.screened_md_request_type.size
  local range = buffer(offset, length)
  local value = lseg_ndfmatching_marketdata_sbe_v1_6.screened_md_request_type.parse(range)
  local display = lseg_ndfmatching_marketdata_sbe_v1_6.screened_md_request_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.screened_md_request_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Screened Md Type

lseg_ndfmatching_marketdata_sbe_v1_6.screened_md_type = {}

-- Size: Screened Md Type
lseg_ndfmatching_marketdata_sbe_v1_6.screened_md_type.size = 1

-- Parse: Screened Md Type
lseg_ndfmatching_marketdata_sbe_v1_6.screened_md_type.parse = TvbRange.uint

-- Display: Screened Md Type
lseg_ndfmatching_marketdata_sbe_v1_6.screened_md_type.display = function(value)
  if value == 0 then
    return "Screened Md Type: Unscreened (0)"
  end
  if value == 1 then
    return "Screened Md Type: Screened (1)"
  end
  if value == 2 then
    return "Screened Md Type: Both (2)"
  end
  if value == 255 then
    return "Screened Md Type: No Value"
  end

  return "Screened Md Type: Unknown("..value..")"
end

-- Dissect: Screened Md Type
lseg_ndfmatching_marketdata_sbe_v1_6.screened_md_type.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.screened_md_type.size
  local range = buffer(offset, length)
  local value = lseg_ndfmatching_marketdata_sbe_v1_6.screened_md_type.parse(range)
  local display = lseg_ndfmatching_marketdata_sbe_v1_6.screened_md_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.screened_md_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Alt Id

lseg_ndfmatching_marketdata_sbe_v1_6.security_alt_id = {}

-- Size: Security Alt Id
lseg_ndfmatching_marketdata_sbe_v1_6.security_alt_id.size = 12

-- Display: Security Alt Id
lseg_ndfmatching_marketdata_sbe_v1_6.security_alt_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Security Alt Id: No Value"
  end

  return "Security Alt Id: "..value
end

-- Dissect: Security Alt Id
lseg_ndfmatching_marketdata_sbe_v1_6.security_alt_id.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.security_alt_id.size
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

  local display = lseg_ndfmatching_marketdata_sbe_v1_6.security_alt_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Security Alt Id: No Value"
  end

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.security_alt_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Alt Id Source

lseg_ndfmatching_marketdata_sbe_v1_6.security_alt_id_source = {}

-- Size: Security Alt Id Source
lseg_ndfmatching_marketdata_sbe_v1_6.security_alt_id_source.size = 1

-- Display: Security Alt Id Source
lseg_ndfmatching_marketdata_sbe_v1_6.security_alt_id_source.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Security Alt Id Source: No Value"
  end

  if value == "4" then
    return "Security Alt Id Source: Isin (4)"
  end
  if value == "8" then
    return "Security Alt Id Source: Instrumentidentifier (8)"
  end
  if value == 0 then
    return "Security Alt Id Source: No Value"
  end

  return "Security Alt Id Source: Unknown("..value..")"
end

-- Dissect: Security Alt Id Source
lseg_ndfmatching_marketdata_sbe_v1_6.security_alt_id_source.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.security_alt_id_source.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = lseg_ndfmatching_marketdata_sbe_v1_6.security_alt_id_source.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Security Alt Id Source: No Value"
  end

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.security_alt_id_source, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Id

lseg_ndfmatching_marketdata_sbe_v1_6.security_id = {}

-- Size: Security Id
lseg_ndfmatching_marketdata_sbe_v1_6.security_id.size = 10

-- Display: Security Id
lseg_ndfmatching_marketdata_sbe_v1_6.security_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Security Id: No Value"
  end

  return "Security Id: "..value
end

-- Dissect: Security Id
lseg_ndfmatching_marketdata_sbe_v1_6.security_id.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.security_id.size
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

  local display = lseg_ndfmatching_marketdata_sbe_v1_6.security_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.security_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Id Optional: SecurityID

lseg_ndfmatching_marketdata_sbe_v1_6.security_id_optional = {}

-- Size: Security Id Optional
lseg_ndfmatching_marketdata_sbe_v1_6.security_id_optional.size = 10

-- Display: Security Id Optional
lseg_ndfmatching_marketdata_sbe_v1_6.security_id_optional.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Security Id Optional: No Value"
  end

  return "Security Id Optional: "..value
end

-- Dissect: Security Id Optional
lseg_ndfmatching_marketdata_sbe_v1_6.security_id_optional.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.security_id_optional.size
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

  local display = lseg_ndfmatching_marketdata_sbe_v1_6.security_id_optional.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Security Id Optional: No Value"
  end

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.security_id_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Reject Reason

lseg_ndfmatching_marketdata_sbe_v1_6.security_reject_reason = {}

-- Size: Security Reject Reason
lseg_ndfmatching_marketdata_sbe_v1_6.security_reject_reason.size = 1

-- Display: Security Reject Reason
lseg_ndfmatching_marketdata_sbe_v1_6.security_reject_reason.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Security Reject Reason: No Value"
  end

  if value == "1" then
    return "Security Reject Reason: Market Data Subscription Already Requested (1)"
  end
  if value == "2" then
    return "Security Reject Reason: Security Definition Subscription Already Active (2)"
  end
  if value == "3" then
    return "Security Reject Reason: Inexistent Security Definition Subscription (3)"
  end
  if value == "4" then
    return "Security Reject Reason: Incorrect Subscription Request Type (4)"
  end
  if value == "5" then
    return "Security Reject Reason: Incorrect Security Request Type (5)"
  end
  if value == 0 then
    return "Security Reject Reason: No Value"
  end

  return "Security Reject Reason: Unknown("..value..")"
end

-- Dissect: Security Reject Reason
lseg_ndfmatching_marketdata_sbe_v1_6.security_reject_reason.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.security_reject_reason.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = lseg_ndfmatching_marketdata_sbe_v1_6.security_reject_reason.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Security Reject Reason: No Value"
  end

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.security_reject_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Req Id

lseg_ndfmatching_marketdata_sbe_v1_6.security_req_id = {}

-- Size: Security Req Id
lseg_ndfmatching_marketdata_sbe_v1_6.security_req_id.size = 8

-- Display: Security Req Id
lseg_ndfmatching_marketdata_sbe_v1_6.security_req_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Security Req Id: No Value"
  end

  return "Security Req Id: "..value
end

-- Dissect: Security Req Id
lseg_ndfmatching_marketdata_sbe_v1_6.security_req_id.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.security_req_id.size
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

  local display = lseg_ndfmatching_marketdata_sbe_v1_6.security_req_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.security_req_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Request Type

lseg_ndfmatching_marketdata_sbe_v1_6.security_request_type = {}

-- Size: Security Request Type
lseg_ndfmatching_marketdata_sbe_v1_6.security_request_type.size = 1

-- Display: Security Request Type
lseg_ndfmatching_marketdata_sbe_v1_6.security_request_type.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Security Request Type: No Value"
  end

  if value == "8" then
    return "Security Request Type: Allsecurities (8)"
  end

  return "Security Request Type: Unknown("..value..")"
end

-- Dissect: Security Request Type
lseg_ndfmatching_marketdata_sbe_v1_6.security_request_type.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.security_request_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = lseg_ndfmatching_marketdata_sbe_v1_6.security_request_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.security_request_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Response Type

lseg_ndfmatching_marketdata_sbe_v1_6.security_response_type = {}

-- Size: Security Response Type
lseg_ndfmatching_marketdata_sbe_v1_6.security_response_type.size = 1

-- Display: Security Response Type
lseg_ndfmatching_marketdata_sbe_v1_6.security_response_type.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Security Response Type: No Value"
  end

  if value == "1" then
    return "Security Response Type: Snapshot (1)"
  end
  if value == "2" then
    return "Security Response Type: Update (2)"
  end
  if value == "3" then
    return "Security Response Type: Buffered Update (3)"
  end
  if value == "5" then
    return "Security Response Type: Rejection (5)"
  end
  if value == 0 then
    return "Security Response Type: No Value"
  end

  return "Security Response Type: Unknown("..value..")"
end

-- Dissect: Security Response Type
lseg_ndfmatching_marketdata_sbe_v1_6.security_response_type.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.security_response_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = lseg_ndfmatching_marketdata_sbe_v1_6.security_response_type.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Security Response Type: No Value"
  end

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.security_response_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Status

lseg_ndfmatching_marketdata_sbe_v1_6.security_status = {}

-- Size: Security Status
lseg_ndfmatching_marketdata_sbe_v1_6.security_status.size = 1

-- Display: Security Status
lseg_ndfmatching_marketdata_sbe_v1_6.security_status.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Security Status: No Value"
  end

  if value == "1" then
    return "Security Status: Active (1)"
  end
  if value == "2" then
    return "Security Status: Inactive (2)"
  end
  if value == "8" then
    return "Security Status: Halted (8)"
  end
  if value == "9" then
    return "Security Status: Suspended (9)"
  end
  if value == 0 then
    return "Security Status: No Value"
  end

  return "Security Status: Unknown("..value..")"
end

-- Dissect: Security Status
lseg_ndfmatching_marketdata_sbe_v1_6.security_status.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.security_status.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = lseg_ndfmatching_marketdata_sbe_v1_6.security_status.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Security Status: No Value"
  end

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.security_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Type

lseg_ndfmatching_marketdata_sbe_v1_6.security_type = {}

-- Size: Security Type
lseg_ndfmatching_marketdata_sbe_v1_6.security_type.size = 8

-- Display: Security Type
lseg_ndfmatching_marketdata_sbe_v1_6.security_type.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Security Type: No Value"
  end

  return "Security Type: "..value
end

-- Dissect: Security Type
lseg_ndfmatching_marketdata_sbe_v1_6.security_type.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.security_type.size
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

  local display = lseg_ndfmatching_marketdata_sbe_v1_6.security_type.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Security Type: No Value"
  end

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.security_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session Id

lseg_ndfmatching_marketdata_sbe_v1_6.session_id = {}

-- Size: Session Id
lseg_ndfmatching_marketdata_sbe_v1_6.session_id.size = 20

-- Display: Session Id
lseg_ndfmatching_marketdata_sbe_v1_6.session_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Session Id: No Value"
  end

  return "Session Id: "..value
end

-- Dissect: Session Id
lseg_ndfmatching_marketdata_sbe_v1_6.session_id.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.session_id.size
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

  local display = lseg_ndfmatching_marketdata_sbe_v1_6.session_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.session_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Settl Date

lseg_ndfmatching_marketdata_sbe_v1_6.settl_date = {}

-- Size: Settl Date
lseg_ndfmatching_marketdata_sbe_v1_6.settl_date.size = 2

-- Parse: Settl Date
lseg_ndfmatching_marketdata_sbe_v1_6.settl_date.parse = TvbRange.uint

-- Display: Settl Date
lseg_ndfmatching_marketdata_sbe_v1_6.settl_date.display = function(value)
  -- Check if field has value
  if value == 65535 then
    return "Settl Date: No Value"
  end

  return string.format("Settl Date: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: Settl Date
lseg_ndfmatching_marketdata_sbe_v1_6.settl_date.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.settl_date.size
  local range = buffer(offset, length)
  local value = lseg_ndfmatching_marketdata_sbe_v1_6.settl_date.parse(range)
  local display = lseg_ndfmatching_marketdata_sbe_v1_6.settl_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.settl_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Settl Type

lseg_ndfmatching_marketdata_sbe_v1_6.settl_type = {}

-- Size: Settl Type
lseg_ndfmatching_marketdata_sbe_v1_6.settl_type.size = 4

-- Display: Settl Type
lseg_ndfmatching_marketdata_sbe_v1_6.settl_type.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Settl Type: No Value"
  end

  return "Settl Type: "..value
end

-- Dissect: Settl Type
lseg_ndfmatching_marketdata_sbe_v1_6.settl_type.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.settl_type.size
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

  local display = lseg_ndfmatching_marketdata_sbe_v1_6.settl_type.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Settl Type: No Value"
  end

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.settl_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Subscription Request Type Subscription Request Type Enum: SubscriptionRequestType

lseg_ndfmatching_marketdata_sbe_v1_6.subscription_request_type_subscription_request_type_enum = {}

-- Size: Subscription Request Type Subscription Request Type Enum
lseg_ndfmatching_marketdata_sbe_v1_6.subscription_request_type_subscription_request_type_enum.size = 1

-- Display: Subscription Request Type Subscription Request Type Enum
lseg_ndfmatching_marketdata_sbe_v1_6.subscription_request_type_subscription_request_type_enum.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Subscription Request Type Subscription Request Type Enum: No Value"
  end

  if value == "0" then
    return "Subscription Request Type Subscription Request Type Enum: Snapshot (0)"
  end
  if value == "1" then
    return "Subscription Request Type Subscription Request Type Enum: Subscribe (1)"
  end
  if value == "2" then
    return "Subscription Request Type Subscription Request Type Enum: Unsubscribe (2)"
  end

  return "Subscription Request Type Subscription Request Type Enum: Unknown("..value..")"
end

-- Dissect: Subscription Request Type Subscription Request Type Enum
lseg_ndfmatching_marketdata_sbe_v1_6.subscription_request_type_subscription_request_type_enum.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.subscription_request_type_subscription_request_type_enum.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = lseg_ndfmatching_marketdata_sbe_v1_6.subscription_request_type_subscription_request_type_enum.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.subscription_request_type_subscription_request_type_enum, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Subscription Request Type Subscription Request Type Enum Sec Def: SubscriptionRequestType

lseg_ndfmatching_marketdata_sbe_v1_6.subscription_request_type_subscription_request_type_enum_sec_def = {}

-- Size: Subscription Request Type Subscription Request Type Enum Sec Def
lseg_ndfmatching_marketdata_sbe_v1_6.subscription_request_type_subscription_request_type_enum_sec_def.size = 1

-- Display: Subscription Request Type Subscription Request Type Enum Sec Def
lseg_ndfmatching_marketdata_sbe_v1_6.subscription_request_type_subscription_request_type_enum_sec_def.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Subscription Request Type Subscription Request Type Enum Sec Def: No Value"
  end

  if value == "0" then
    return "Subscription Request Type Subscription Request Type Enum Sec Def: Snapshot (0)"
  end
  if value == "1" then
    return "Subscription Request Type Subscription Request Type Enum Sec Def: Update (1)"
  end
  if value == "2" then
    return "Subscription Request Type Subscription Request Type Enum Sec Def: Unsubscribe (2)"
  end

  return "Subscription Request Type Subscription Request Type Enum Sec Def: Unknown("..value..")"
end

-- Dissect: Subscription Request Type Subscription Request Type Enum Sec Def
lseg_ndfmatching_marketdata_sbe_v1_6.subscription_request_type_subscription_request_type_enum_sec_def.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.subscription_request_type_subscription_request_type_enum_sec_def.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = lseg_ndfmatching_marketdata_sbe_v1_6.subscription_request_type_subscription_request_type_enum_sec_def.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.subscription_request_type_subscription_request_type_enum_sec_def, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol

lseg_ndfmatching_marketdata_sbe_v1_6.symbol = {}

-- Size: Symbol
lseg_ndfmatching_marketdata_sbe_v1_6.symbol.size = 7

-- Display: Symbol
lseg_ndfmatching_marketdata_sbe_v1_6.symbol.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Symbol: No Value"
  end

  return "Symbol: "..value
end

-- Dissect: Symbol
lseg_ndfmatching_marketdata_sbe_v1_6.symbol.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.symbol.size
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

  local display = lseg_ndfmatching_marketdata_sbe_v1_6.symbol.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Symbol: No Value"
  end

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Template Id: Identifier of the message type

lseg_ndfmatching_marketdata_sbe_v1_6.template_id = {}

-- Size: Template Id
lseg_ndfmatching_marketdata_sbe_v1_6.template_id.size = 2

-- Parse: Template Id
lseg_ndfmatching_marketdata_sbe_v1_6.template_id.parse = TvbRange.uint

-- Display: Template Id
lseg_ndfmatching_marketdata_sbe_v1_6.template_id.labels = {
  [500] = "Template Id: Negotiate Message (500)",
  [501] = "Template Id: Establish Message (501)",
  [502] = "Template Id: Session Reject Message (502)",
  [503] = "Template Id: Terminate Message (503)",
  [504] = "Template Id: Heartbeat Message (504)",
  [510] = "Template Id: Topic Message (510)",
  [511] = "Template Id: Context Message (511)",
  [512] = "Template Id: Finished Sending Message (512)",
  [2] = "Template Id: Security Definition Request Message (2)",
  [3] = "Template Id: Market Data Request Message (3)",
  [6] = "Template Id: Market Data Request Rejection Message (6)",
  [7] = "Template Id: Security Definition Message (7)",
  [8] = "Template Id: Market Data Snapshot Full Refresh Message (8)",
  [9] = "Template Id: Market Data Incremental Refresh Message (9)",
  [10] = "Template Id: Security Status Message (10)",
  [11] = "Template Id: End Of Conflation Message (11)",
  [12] = "Template Id: Encrypted Wrap Message (12)",
}

lseg_ndfmatching_marketdata_sbe_v1_6.template_id.display = function(value)
  return lseg_ndfmatching_marketdata_sbe_v1_6.template_id.labels[value] or "Template Id: Unknown("..value..")"
end

-- Dissect: Template Id
lseg_ndfmatching_marketdata_sbe_v1_6.template_id.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.template_id.size
  local range = buffer(offset, length)
  local value = lseg_ndfmatching_marketdata_sbe_v1_6.template_id.parse(range)
  local display = lseg_ndfmatching_marketdata_sbe_v1_6.template_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.template_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Termination Code

lseg_ndfmatching_marketdata_sbe_v1_6.termination_code = {}

-- Size: Termination Code
lseg_ndfmatching_marketdata_sbe_v1_6.termination_code.size = 1

-- Display: Termination Code
lseg_ndfmatching_marketdata_sbe_v1_6.termination_code.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Termination Code: No Value"
  end

  if value == "F" then
    return "Termination Code: Finished (F)"
  end
  if value == "U" then
    return "Termination Code: Unspecified Error (U)"
  end
  if value == "O" then
    return "Termination Code: Re Request Out Of Bounds (O)"
  end
  if value == "R" then
    return "Termination Code: Re Request In Progress (R)"
  end

  return "Termination Code: Unknown("..value..")"
end

-- Dissect: Termination Code
lseg_ndfmatching_marketdata_sbe_v1_6.termination_code.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.termination_code.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = lseg_ndfmatching_marketdata_sbe_v1_6.termination_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.termination_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Timed Order Max Duration

lseg_ndfmatching_marketdata_sbe_v1_6.timed_order_max_duration = {}

-- Size: Timed Order Max Duration
lseg_ndfmatching_marketdata_sbe_v1_6.timed_order_max_duration.size = 4

-- Parse: Timed Order Max Duration
lseg_ndfmatching_marketdata_sbe_v1_6.timed_order_max_duration.parse = TvbRange.uint

-- Display: Timed Order Max Duration
lseg_ndfmatching_marketdata_sbe_v1_6.timed_order_max_duration.display = function(value)
  -- Check if field has value
  if value == 4294967295 then
    return "Timed Order Max Duration: No Value"
  end

  return "Timed Order Max Duration: "..value
end

-- Dissect: Timed Order Max Duration
lseg_ndfmatching_marketdata_sbe_v1_6.timed_order_max_duration.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.timed_order_max_duration.size
  local range = buffer(offset, length)
  local value = lseg_ndfmatching_marketdata_sbe_v1_6.timed_order_max_duration.parse(range)
  local display = lseg_ndfmatching_marketdata_sbe_v1_6.timed_order_max_duration.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.timed_order_max_duration, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Timed Order Min Duration

lseg_ndfmatching_marketdata_sbe_v1_6.timed_order_min_duration = {}

-- Size: Timed Order Min Duration
lseg_ndfmatching_marketdata_sbe_v1_6.timed_order_min_duration.size = 4

-- Parse: Timed Order Min Duration
lseg_ndfmatching_marketdata_sbe_v1_6.timed_order_min_duration.parse = TvbRange.uint

-- Display: Timed Order Min Duration
lseg_ndfmatching_marketdata_sbe_v1_6.timed_order_min_duration.display = function(value)
  -- Check if field has value
  if value == 4294967295 then
    return "Timed Order Min Duration: No Value"
  end

  return "Timed Order Min Duration: "..value
end

-- Dissect: Timed Order Min Duration
lseg_ndfmatching_marketdata_sbe_v1_6.timed_order_min_duration.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.timed_order_min_duration.size
  local range = buffer(offset, length)
  local value = lseg_ndfmatching_marketdata_sbe_v1_6.timed_order_min_duration.parse(range)
  local display = lseg_ndfmatching_marketdata_sbe_v1_6.timed_order_min_duration.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.timed_order_min_duration, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Timestamp

lseg_ndfmatching_marketdata_sbe_v1_6.timestamp = {}

-- Size: Timestamp
lseg_ndfmatching_marketdata_sbe_v1_6.timestamp.size = 8

-- Parse: Timestamp
lseg_ndfmatching_marketdata_sbe_v1_6.timestamp.parse = TvbRange.uint64

-- Dissect: Timestamp
lseg_ndfmatching_marketdata_sbe_v1_6.timestamp.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.timestamp.size
  local range = buffer(offset, length)
  local value = lseg_ndfmatching_marketdata_sbe_v1_6.timestamp.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.timestamp
  if lseg_ndfmatching_marketdata_sbe_v1_6.timestamp_format == 3 then field = omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.timestamp_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Transact Time

lseg_ndfmatching_marketdata_sbe_v1_6.transact_time = {}

-- Size: Transact Time
lseg_ndfmatching_marketdata_sbe_v1_6.transact_time.size = 8

-- Parse: Transact Time
lseg_ndfmatching_marketdata_sbe_v1_6.transact_time.parse = TvbRange.uint64

-- Dissect: Transact Time
lseg_ndfmatching_marketdata_sbe_v1_6.transact_time.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.transact_time.size
  local range = buffer(offset, length)
  local value = lseg_ndfmatching_marketdata_sbe_v1_6.transact_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.transact_time
  if lseg_ndfmatching_marketdata_sbe_v1_6.timestamp_format == 3 then field = omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.transact_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- User Name

lseg_ndfmatching_marketdata_sbe_v1_6.user_name = {}

-- Size: User Name
lseg_ndfmatching_marketdata_sbe_v1_6.user_name.size = 11

-- Display: User Name
lseg_ndfmatching_marketdata_sbe_v1_6.user_name.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "User Name: No Value"
  end

  return "User Name: "..value
end

-- Dissect: User Name
lseg_ndfmatching_marketdata_sbe_v1_6.user_name.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.user_name.size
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

  local display = lseg_ndfmatching_marketdata_sbe_v1_6.user_name.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.user_name, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Version: References the schema version

lseg_ndfmatching_marketdata_sbe_v1_6.version = {}

-- Size: Version
lseg_ndfmatching_marketdata_sbe_v1_6.version.size = 2

-- Parse: Version
lseg_ndfmatching_marketdata_sbe_v1_6.version.parse = TvbRange.uint

-- Display: Version
lseg_ndfmatching_marketdata_sbe_v1_6.version.display = function(value)
  if value == 52 then
    return "Version: 52"
  end

  return "Version: Unknown("..value..")"
end

-- Dissect: Version
lseg_ndfmatching_marketdata_sbe_v1_6.version.dissect = function(buffer, offset, packet, parent)
  local length = lseg_ndfmatching_marketdata_sbe_v1_6.version.size
  local range = buffer(offset, length)
  local value = lseg_ndfmatching_marketdata_sbe_v1_6.version.parse(range)
  local display = lseg_ndfmatching_marketdata_sbe_v1_6.version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.version, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Lseg NdfMatching MarketData Sbe 1.6
-----------------------------------------------------------------------

-- ***********************************************************************
-- Encrypted Payload: EncryptedPayload data struct

lseg_ndfmatching_marketdata_sbe_v1_6.encrypted_payload = {}

-- Calculate size of: Encrypted Payload
lseg_ndfmatching_marketdata_sbe_v1_6.encrypted_payload.size = function(buffer, offset)
  local index = 0

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.encrypted_payload_length.size

  local encrypted_payload_length = buffer(offset + 0, 2):uint()

  if encrypted_payload_length > 0 then
    -- Parse runtime size of: Encrypted Payload Data
    index = index + buffer(offset + index - 2, 2):uint()

  end

  return index
end

-- Display: Encrypted Payload
lseg_ndfmatching_marketdata_sbe_v1_6.encrypted_payload.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Encrypted Payload
lseg_ndfmatching_marketdata_sbe_v1_6.encrypted_payload.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Encrypted Payload Length: uint16
  index, encrypted_payload_length = lseg_ndfmatching_marketdata_sbe_v1_6.encrypted_payload_length.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Encrypted Payload Data
  local encrypted_payload_data = nil

  local encrypted_payload_data_exists = encrypted_payload_length > 0

  if encrypted_payload_data_exists then

    -- Runtime Size Of: Encrypted Payload Data
    index, encrypted_payload_data = lseg_ndfmatching_marketdata_sbe_v1_6.encrypted_payload_data.dissect(buffer, index, packet, parent, encrypted_payload_length)
  end

  return index
end

-- Dissect: Encrypted Payload
lseg_ndfmatching_marketdata_sbe_v1_6.encrypted_payload.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.encrypted_payload, buffer(offset, 0))
    local index = lseg_ndfmatching_marketdata_sbe_v1_6.encrypted_payload.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_ndfmatching_marketdata_sbe_v1_6.encrypted_payload.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_ndfmatching_marketdata_sbe_v1_6.encrypted_payload.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Encrypted Wrap Message

lseg_ndfmatching_marketdata_sbe_v1_6.encrypted_wrap_message = {}

-- Calculate size of: Encrypted Wrap Message
lseg_ndfmatching_marketdata_sbe_v1_6.encrypted_wrap_message.size = function(buffer, offset)
  local index = 0

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.nonce.size

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.encryption_type.size

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.conflation_id.size

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.encrypted_payload.size(buffer, offset + index)

  return index
end

-- Display: Encrypted Wrap Message
lseg_ndfmatching_marketdata_sbe_v1_6.encrypted_wrap_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Encrypted Wrap Message
lseg_ndfmatching_marketdata_sbe_v1_6.encrypted_wrap_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nonce: nonce
  index, nonce = lseg_ndfmatching_marketdata_sbe_v1_6.nonce.dissect(buffer, index, packet, parent)

  -- Encryption Type: encryptionTypeEnum
  index, encryption_type = lseg_ndfmatching_marketdata_sbe_v1_6.encryption_type.dissect(buffer, index, packet, parent)

  -- Conflation Id: uint64
  index, conflation_id = lseg_ndfmatching_marketdata_sbe_v1_6.conflation_id.dissect(buffer, index, packet, parent)

  -- Encrypted Payload: Struct of 2 fields
  index, encrypted_payload = lseg_ndfmatching_marketdata_sbe_v1_6.encrypted_payload.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Encrypted Wrap Message
lseg_ndfmatching_marketdata_sbe_v1_6.encrypted_wrap_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.encrypted_wrap_message, buffer(offset, 0))
    local index = lseg_ndfmatching_marketdata_sbe_v1_6.encrypted_wrap_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_ndfmatching_marketdata_sbe_v1_6.encrypted_wrap_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_ndfmatching_marketdata_sbe_v1_6.encrypted_wrap_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Decryption Key: DecryptionKey data struct

lseg_ndfmatching_marketdata_sbe_v1_6.decryption_key = {}

-- Calculate size of: Decryption Key
lseg_ndfmatching_marketdata_sbe_v1_6.decryption_key.size = function(buffer, offset)
  local index = 0

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.decryption_key_length.size

  local decryption_key_length = buffer(offset + 0, 2):uint()

  if decryption_key_length > 0 then
    -- Parse runtime size of: Decryption Key Data
    index = index + buffer(offset + index - 2, 2):uint()

  end

  return index
end

-- Display: Decryption Key
lseg_ndfmatching_marketdata_sbe_v1_6.decryption_key.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Decryption Key
lseg_ndfmatching_marketdata_sbe_v1_6.decryption_key.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Decryption Key Length: uint16
  index, decryption_key_length = lseg_ndfmatching_marketdata_sbe_v1_6.decryption_key_length.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Decryption Key Data
  local decryption_key_data = nil

  local decryption_key_data_exists = decryption_key_length > 0

  if decryption_key_data_exists then

    -- Runtime Size Of: Decryption Key Data
    index, decryption_key_data = lseg_ndfmatching_marketdata_sbe_v1_6.decryption_key_data.dissect(buffer, index, packet, parent, decryption_key_length)
  end

  return index
end

-- Dissect: Decryption Key
lseg_ndfmatching_marketdata_sbe_v1_6.decryption_key.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.decryption_key, buffer(offset, 0))
    local index = lseg_ndfmatching_marketdata_sbe_v1_6.decryption_key.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_ndfmatching_marketdata_sbe_v1_6.decryption_key.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_ndfmatching_marketdata_sbe_v1_6.decryption_key.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- End Of Conflation Message

lseg_ndfmatching_marketdata_sbe_v1_6.end_of_conflation_message = {}

-- Calculate size of: End Of Conflation Message
lseg_ndfmatching_marketdata_sbe_v1_6.end_of_conflation_message.size = function(buffer, offset)
  local index = 0

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.conflation_id.size

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.decryption_key.size(buffer, offset + index)

  return index
end

-- Display: End Of Conflation Message
lseg_ndfmatching_marketdata_sbe_v1_6.end_of_conflation_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: End Of Conflation Message
lseg_ndfmatching_marketdata_sbe_v1_6.end_of_conflation_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Conflation Id: uint64
  index, conflation_id = lseg_ndfmatching_marketdata_sbe_v1_6.conflation_id.dissect(buffer, index, packet, parent)

  -- Decryption Key: Struct of 2 fields
  index, decryption_key = lseg_ndfmatching_marketdata_sbe_v1_6.decryption_key.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: End Of Conflation Message
lseg_ndfmatching_marketdata_sbe_v1_6.end_of_conflation_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.end_of_conflation_message, buffer(offset, 0))
    local index = lseg_ndfmatching_marketdata_sbe_v1_6.end_of_conflation_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_ndfmatching_marketdata_sbe_v1_6.end_of_conflation_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_ndfmatching_marketdata_sbe_v1_6.end_of_conflation_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Security Status Message

lseg_ndfmatching_marketdata_sbe_v1_6.security_status_message = {}

-- Size: Security Status Message
lseg_ndfmatching_marketdata_sbe_v1_6.security_status_message.size =
  lseg_ndfmatching_marketdata_sbe_v1_6.transact_time.size + 
  lseg_ndfmatching_marketdata_sbe_v1_6.appl_id.size + 
  lseg_ndfmatching_marketdata_sbe_v1_6.appl_seq_no.size + 
  lseg_ndfmatching_marketdata_sbe_v1_6.security_id.size + 
  lseg_ndfmatching_marketdata_sbe_v1_6.md_security_trading_status.size + 
  lseg_ndfmatching_marketdata_sbe_v1_6.md_sub_book_type.size + 
  lseg_ndfmatching_marketdata_sbe_v1_6.md_halt_reason.size

-- Display: Security Status Message
lseg_ndfmatching_marketdata_sbe_v1_6.security_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Status Message
lseg_ndfmatching_marketdata_sbe_v1_6.security_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transact Time: timestampEncoding
  index, transact_time = lseg_ndfmatching_marketdata_sbe_v1_6.transact_time.dissect(buffer, index, packet, parent)

  -- Appl Id: string8
  index, appl_id = lseg_ndfmatching_marketdata_sbe_v1_6.appl_id.dissect(buffer, index, packet, parent)

  -- Appl Seq No: seqNo
  index, appl_seq_no = lseg_ndfmatching_marketdata_sbe_v1_6.appl_seq_no.dissect(buffer, index, packet, parent)

  -- Security Id: string10
  index, security_id = lseg_ndfmatching_marketdata_sbe_v1_6.security_id.dissect(buffer, index, packet, parent)

  -- Md Security Trading Status: securityTradingStatusEnum
  index, md_security_trading_status = lseg_ndfmatching_marketdata_sbe_v1_6.md_security_trading_status.dissect(buffer, index, packet, parent)

  -- Md Sub Book Type: uint8
  index, md_sub_book_type = lseg_ndfmatching_marketdata_sbe_v1_6.md_sub_book_type.dissect(buffer, index, packet, parent)

  -- Md Halt Reason: haltReasonEnum
  index, md_halt_reason = lseg_ndfmatching_marketdata_sbe_v1_6.md_halt_reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Security Status Message
lseg_ndfmatching_marketdata_sbe_v1_6.security_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.security_status_message, buffer(offset, 0))
    local index = lseg_ndfmatching_marketdata_sbe_v1_6.security_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_ndfmatching_marketdata_sbe_v1_6.security_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_ndfmatching_marketdata_sbe_v1_6.security_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Market Data Incremental Refresh Message Parties Group: Parties

lseg_ndfmatching_marketdata_sbe_v1_6.market_data_incremental_refresh_message_parties_group = {}

-- Size: Market Data Incremental Refresh Message Parties Group
lseg_ndfmatching_marketdata_sbe_v1_6.market_data_incremental_refresh_message_parties_group.size =
  lseg_ndfmatching_marketdata_sbe_v1_6.party_id.size + 
  lseg_ndfmatching_marketdata_sbe_v1_6.party_id_source.size + 
  lseg_ndfmatching_marketdata_sbe_v1_6.party_role.size

-- Display: Market Data Incremental Refresh Message Parties Group
lseg_ndfmatching_marketdata_sbe_v1_6.market_data_incremental_refresh_message_parties_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Data Incremental Refresh Message Parties Group
lseg_ndfmatching_marketdata_sbe_v1_6.market_data_incremental_refresh_message_parties_group.fields = function(buffer, offset, packet, parent, market_data_incremental_refresh_message_parties_group_index)
  local index = offset

  -- Implicit Market Data Incremental Refresh Message Parties Group Index
  if market_data_incremental_refresh_message_parties_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.market_data_incremental_refresh_message_parties_group_index, market_data_incremental_refresh_message_parties_group_index)
    tree.set_generated(iteration)
  end

  -- Party Id: string8
  index, party_id = lseg_ndfmatching_marketdata_sbe_v1_6.party_id.dissect(buffer, index, packet, parent)

  -- Party Id Source: partyIDSourceEnum
  index, party_id_source = lseg_ndfmatching_marketdata_sbe_v1_6.party_id_source.dissect(buffer, index, packet, parent)

  -- Party Role: partyRoleEnum
  index, party_role = lseg_ndfmatching_marketdata_sbe_v1_6.party_role.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Data Incremental Refresh Message Parties Group
lseg_ndfmatching_marketdata_sbe_v1_6.market_data_incremental_refresh_message_parties_group.dissect = function(buffer, offset, packet, parent, market_data_incremental_refresh_message_parties_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.market_data_incremental_refresh_message_parties_group, buffer(offset, 0))
    local index = lseg_ndfmatching_marketdata_sbe_v1_6.market_data_incremental_refresh_message_parties_group.fields(buffer, offset, packet, parent, market_data_incremental_refresh_message_parties_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_ndfmatching_marketdata_sbe_v1_6.market_data_incremental_refresh_message_parties_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_ndfmatching_marketdata_sbe_v1_6.market_data_incremental_refresh_message_parties_group.fields(buffer, offset, packet, parent, market_data_incremental_refresh_message_parties_group_index)
  end
end

-- ***********************************************************************
-- Group Size Encoding

lseg_ndfmatching_marketdata_sbe_v1_6.group_size_encoding = {}

-- Size: Group Size Encoding
lseg_ndfmatching_marketdata_sbe_v1_6.group_size_encoding.size =
  lseg_ndfmatching_marketdata_sbe_v1_6.block_length.size + 
  lseg_ndfmatching_marketdata_sbe_v1_6.num_in_group.size + 
  lseg_ndfmatching_marketdata_sbe_v1_6.num_groups.size + 
  lseg_ndfmatching_marketdata_sbe_v1_6.num_var_data_fields.size

-- Display: Group Size Encoding
lseg_ndfmatching_marketdata_sbe_v1_6.group_size_encoding.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Group Size Encoding
lseg_ndfmatching_marketdata_sbe_v1_6.group_size_encoding.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Block Length: uint16
  index, block_length = lseg_ndfmatching_marketdata_sbe_v1_6.block_length.dissect(buffer, index, packet, parent)

  -- Num In Group: uint16
  index, num_in_group = lseg_ndfmatching_marketdata_sbe_v1_6.num_in_group.dissect(buffer, index, packet, parent)

  -- Num Groups: uint16
  index, num_groups = lseg_ndfmatching_marketdata_sbe_v1_6.num_groups.dissect(buffer, index, packet, parent)

  -- Num Var Data Fields: uint16
  index, num_var_data_fields = lseg_ndfmatching_marketdata_sbe_v1_6.num_var_data_fields.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Group Size Encoding
lseg_ndfmatching_marketdata_sbe_v1_6.group_size_encoding.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.group_size_encoding, buffer(offset, 0))
    local index = lseg_ndfmatching_marketdata_sbe_v1_6.group_size_encoding.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_ndfmatching_marketdata_sbe_v1_6.group_size_encoding.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_ndfmatching_marketdata_sbe_v1_6.group_size_encoding.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Market Data Incremental Refresh Message Parties Groups: Parties Block

lseg_ndfmatching_marketdata_sbe_v1_6.market_data_incremental_refresh_message_parties_groups = {}

-- Calculate size of: Market Data Incremental Refresh Message Parties Groups
lseg_ndfmatching_marketdata_sbe_v1_6.market_data_incremental_refresh_message_parties_groups.size = function(buffer, offset)
  local index = 0

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.group_size_encoding.size

  -- Calculate field size from count
  local market_data_incremental_refresh_message_parties_group_count = buffer(offset + index - 6, 2):uint()
  index = index + market_data_incremental_refresh_message_parties_group_count * 10

  return index
end

-- Display: Market Data Incremental Refresh Message Parties Groups
lseg_ndfmatching_marketdata_sbe_v1_6.market_data_incremental_refresh_message_parties_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Data Incremental Refresh Message Parties Groups
lseg_ndfmatching_marketdata_sbe_v1_6.market_data_incremental_refresh_message_parties_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 4 fields
  index, group_size_encoding = lseg_ndfmatching_marketdata_sbe_v1_6.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 6, 2):uint()

  -- Repeating: Market Data Incremental Refresh Message Parties Group
  for market_data_incremental_refresh_message_parties_group_index = 1, num_in_group do
    index, market_data_incremental_refresh_message_parties_group = lseg_ndfmatching_marketdata_sbe_v1_6.market_data_incremental_refresh_message_parties_group.dissect(buffer, index, packet, parent, market_data_incremental_refresh_message_parties_group_index)
  end

  return index
end

-- Dissect: Market Data Incremental Refresh Message Parties Groups
lseg_ndfmatching_marketdata_sbe_v1_6.market_data_incremental_refresh_message_parties_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.market_data_incremental_refresh_message_parties_groups, buffer(offset, 0))
    local index = lseg_ndfmatching_marketdata_sbe_v1_6.market_data_incremental_refresh_message_parties_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_ndfmatching_marketdata_sbe_v1_6.market_data_incremental_refresh_message_parties_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_ndfmatching_marketdata_sbe_v1_6.market_data_incremental_refresh_message_parties_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Market Data Incremental Refresh Message M D Inc Grp Group: MDIncGrp

lseg_ndfmatching_marketdata_sbe_v1_6.market_data_incremental_refresh_message_m_d_inc_grp_group = {}

-- Calculate size of: Market Data Incremental Refresh Message M D Inc Grp Group
lseg_ndfmatching_marketdata_sbe_v1_6.market_data_incremental_refresh_message_m_d_inc_grp_group.size = function(buffer, offset)
  local index = 0

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.md_update_action.size

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.md_sub_book_type_optional.size

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_type.size

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_id.size

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.security_id.size

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_px.size

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_size.size

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_time.size

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.number_of_orders.size

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_position_no.size

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.md_price_level.size

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.aggressor_side.size

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.screened_md_type.size

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.ord_p_fill.size

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_calculation_period.size

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_closing_time.size

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.credit_code.size

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.market_data_incremental_refresh_message_parties_groups.size(buffer, offset + index)

  return index
end

-- Display: Market Data Incremental Refresh Message M D Inc Grp Group
lseg_ndfmatching_marketdata_sbe_v1_6.market_data_incremental_refresh_message_m_d_inc_grp_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Data Incremental Refresh Message M D Inc Grp Group
lseg_ndfmatching_marketdata_sbe_v1_6.market_data_incremental_refresh_message_m_d_inc_grp_group.fields = function(buffer, offset, packet, parent, market_data_incremental_refresh_message_m_d_inc_grp_group_index)
  local index = offset

  -- Implicit Market Data Incremental Refresh Message M D Inc Grp Group Index
  if market_data_incremental_refresh_message_m_d_inc_grp_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.market_data_incremental_refresh_message_m_d_inc_grp_group_index, market_data_incremental_refresh_message_m_d_inc_grp_group_index)
    tree.set_generated(iteration)
  end

  -- Md Update Action: updateActionEnum
  index, md_update_action = lseg_ndfmatching_marketdata_sbe_v1_6.md_update_action.dissect(buffer, index, packet, parent)

  -- Md Sub Book Type Optional: uint8
  index, md_sub_book_type_optional = lseg_ndfmatching_marketdata_sbe_v1_6.md_sub_book_type_optional.dissect(buffer, index, packet, parent)

  -- Md Entry Type: entryTypeEnum
  index, md_entry_type = lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_type.dissect(buffer, index, packet, parent)

  -- Md Entry Id: string20
  index, md_entry_id = lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_id.dissect(buffer, index, packet, parent)

  -- Security Id: string10
  index, security_id = lseg_ndfmatching_marketdata_sbe_v1_6.security_id.dissect(buffer, index, packet, parent)

  -- Md Entry Px: decimalEncoding
  index, md_entry_px = lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_px.dissect(buffer, index, packet, parent)

  -- Md Entry Size: qtyEncoding
  index, md_entry_size = lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_size.dissect(buffer, index, packet, parent)

  -- Md Entry Time: timestampEncoding
  index, md_entry_time = lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_time.dissect(buffer, index, packet, parent)

  -- Number Of Orders: uint32
  index, number_of_orders = lseg_ndfmatching_marketdata_sbe_v1_6.number_of_orders.dissect(buffer, index, packet, parent)

  -- Md Entry Position No: uint32
  index, md_entry_position_no = lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_position_no.dissect(buffer, index, packet, parent)

  -- Md Price Level: uint32
  index, md_price_level = lseg_ndfmatching_marketdata_sbe_v1_6.md_price_level.dissect(buffer, index, packet, parent)

  -- Aggressor Side: aggressorSideEnum
  index, aggressor_side = lseg_ndfmatching_marketdata_sbe_v1_6.aggressor_side.dissect(buffer, index, packet, parent)

  -- Screened Md Type: screenedMDRequestTypeEnum
  index, screened_md_type = lseg_ndfmatching_marketdata_sbe_v1_6.screened_md_type.dissect(buffer, index, packet, parent)

  -- Ord P Fill: booleanEnum
  index, ord_p_fill = lseg_ndfmatching_marketdata_sbe_v1_6.ord_p_fill.dissect(buffer, index, packet, parent)

  -- Md Entry Calculation Period: int32
  index, md_entry_calculation_period = lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_calculation_period.dissect(buffer, index, packet, parent)

  -- Md Entry Closing Time: timestampEncoding
  index, md_entry_closing_time = lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_closing_time.dissect(buffer, index, packet, parent)

  -- Credit Code: string4
  index, credit_code = lseg_ndfmatching_marketdata_sbe_v1_6.credit_code.dissect(buffer, index, packet, parent)

  -- Market Data Incremental Refresh Message Parties Groups: Struct of 2 fields
  index, market_data_incremental_refresh_message_parties_groups = lseg_ndfmatching_marketdata_sbe_v1_6.market_data_incremental_refresh_message_parties_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Data Incremental Refresh Message M D Inc Grp Group
lseg_ndfmatching_marketdata_sbe_v1_6.market_data_incremental_refresh_message_m_d_inc_grp_group.dissect = function(buffer, offset, packet, parent, market_data_incremental_refresh_message_m_d_inc_grp_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.market_data_incremental_refresh_message_m_d_inc_grp_group, buffer(offset, 0))
    local index = lseg_ndfmatching_marketdata_sbe_v1_6.market_data_incremental_refresh_message_m_d_inc_grp_group.fields(buffer, offset, packet, parent, market_data_incremental_refresh_message_m_d_inc_grp_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_ndfmatching_marketdata_sbe_v1_6.market_data_incremental_refresh_message_m_d_inc_grp_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_ndfmatching_marketdata_sbe_v1_6.market_data_incremental_refresh_message_m_d_inc_grp_group.fields(buffer, offset, packet, parent, market_data_incremental_refresh_message_m_d_inc_grp_group_index)
  end
end

-- ***********************************************************************
-- Market Data Incremental Refresh Message M D Inc Grp Groups: MDIncGrp Block

lseg_ndfmatching_marketdata_sbe_v1_6.market_data_incremental_refresh_message_m_d_inc_grp_groups = {}

-- Calculate size of: Market Data Incremental Refresh Message M D Inc Grp Groups
lseg_ndfmatching_marketdata_sbe_v1_6.market_data_incremental_refresh_message_m_d_inc_grp_groups.size = function(buffer, offset)
  local index = 0

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.group_size_encoding.size

  -- Calculate field size from count
  local market_data_incremental_refresh_message_m_d_inc_grp_group_count = buffer(offset + index - 6, 2):uint()
  for i = 1, market_data_incremental_refresh_message_m_d_inc_grp_group_count do
    index = index + lseg_ndfmatching_marketdata_sbe_v1_6.market_data_incremental_refresh_message_m_d_inc_grp_group.size(buffer, offset + index)
  end
  return index
end

-- Display: Market Data Incremental Refresh Message M D Inc Grp Groups
lseg_ndfmatching_marketdata_sbe_v1_6.market_data_incremental_refresh_message_m_d_inc_grp_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Data Incremental Refresh Message M D Inc Grp Groups
lseg_ndfmatching_marketdata_sbe_v1_6.market_data_incremental_refresh_message_m_d_inc_grp_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 4 fields
  index, group_size_encoding = lseg_ndfmatching_marketdata_sbe_v1_6.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 6, 2):uint()

  -- Repeating: Market Data Incremental Refresh Message M D Inc Grp Group
  for market_data_incremental_refresh_message_m_d_inc_grp_group_index = 1, num_in_group do
    index, market_data_incremental_refresh_message_m_d_inc_grp_group = lseg_ndfmatching_marketdata_sbe_v1_6.market_data_incremental_refresh_message_m_d_inc_grp_group.dissect(buffer, index, packet, parent, market_data_incremental_refresh_message_m_d_inc_grp_group_index)
  end

  return index
end

-- Dissect: Market Data Incremental Refresh Message M D Inc Grp Groups
lseg_ndfmatching_marketdata_sbe_v1_6.market_data_incremental_refresh_message_m_d_inc_grp_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.market_data_incremental_refresh_message_m_d_inc_grp_groups, buffer(offset, 0))
    local index = lseg_ndfmatching_marketdata_sbe_v1_6.market_data_incremental_refresh_message_m_d_inc_grp_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_ndfmatching_marketdata_sbe_v1_6.market_data_incremental_refresh_message_m_d_inc_grp_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_ndfmatching_marketdata_sbe_v1_6.market_data_incremental_refresh_message_m_d_inc_grp_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Market Data Incremental Refresh Message

lseg_ndfmatching_marketdata_sbe_v1_6.market_data_incremental_refresh_message = {}

-- Calculate size of: Market Data Incremental Refresh Message
lseg_ndfmatching_marketdata_sbe_v1_6.market_data_incremental_refresh_message.size = function(buffer, offset)
  local index = 0

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.appl_id.size

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.book_state_id.size

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.conflation_id_optional.size

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.credit_state_id.size

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.message_event_source.size

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.market_data_incremental_refresh_message_m_d_inc_grp_groups.size(buffer, offset + index)

  return index
end

-- Display: Market Data Incremental Refresh Message
lseg_ndfmatching_marketdata_sbe_v1_6.market_data_incremental_refresh_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Data Incremental Refresh Message
lseg_ndfmatching_marketdata_sbe_v1_6.market_data_incremental_refresh_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Appl Id: string8
  index, appl_id = lseg_ndfmatching_marketdata_sbe_v1_6.appl_id.dissect(buffer, index, packet, parent)

  -- Book State Id: seqNo
  index, book_state_id = lseg_ndfmatching_marketdata_sbe_v1_6.book_state_id.dissect(buffer, index, packet, parent)

  -- Conflation Id Optional: uint64
  index, conflation_id_optional = lseg_ndfmatching_marketdata_sbe_v1_6.conflation_id_optional.dissect(buffer, index, packet, parent)

  -- Credit State Id: uint64
  index, credit_state_id = lseg_ndfmatching_marketdata_sbe_v1_6.credit_state_id.dissect(buffer, index, packet, parent)

  -- Message Event Source: messageEventSourceEnum
  index, message_event_source = lseg_ndfmatching_marketdata_sbe_v1_6.message_event_source.dissect(buffer, index, packet, parent)

  -- Market Data Incremental Refresh Message M D Inc Grp Groups: Struct of 2 fields
  index, market_data_incremental_refresh_message_m_d_inc_grp_groups = lseg_ndfmatching_marketdata_sbe_v1_6.market_data_incremental_refresh_message_m_d_inc_grp_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Data Incremental Refresh Message
lseg_ndfmatching_marketdata_sbe_v1_6.market_data_incremental_refresh_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.market_data_incremental_refresh_message, buffer(offset, 0))
    local index = lseg_ndfmatching_marketdata_sbe_v1_6.market_data_incremental_refresh_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_ndfmatching_marketdata_sbe_v1_6.market_data_incremental_refresh_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_ndfmatching_marketdata_sbe_v1_6.market_data_incremental_refresh_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Market Data Snapshot Full Refresh Message Parties Group: Parties

lseg_ndfmatching_marketdata_sbe_v1_6.market_data_snapshot_full_refresh_message_parties_group = {}

-- Size: Market Data Snapshot Full Refresh Message Parties Group
lseg_ndfmatching_marketdata_sbe_v1_6.market_data_snapshot_full_refresh_message_parties_group.size =
  lseg_ndfmatching_marketdata_sbe_v1_6.party_id.size + 
  lseg_ndfmatching_marketdata_sbe_v1_6.party_id_source.size + 
  lseg_ndfmatching_marketdata_sbe_v1_6.party_role.size

-- Display: Market Data Snapshot Full Refresh Message Parties Group
lseg_ndfmatching_marketdata_sbe_v1_6.market_data_snapshot_full_refresh_message_parties_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Data Snapshot Full Refresh Message Parties Group
lseg_ndfmatching_marketdata_sbe_v1_6.market_data_snapshot_full_refresh_message_parties_group.fields = function(buffer, offset, packet, parent, market_data_snapshot_full_refresh_message_parties_group_index)
  local index = offset

  -- Implicit Market Data Snapshot Full Refresh Message Parties Group Index
  if market_data_snapshot_full_refresh_message_parties_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.market_data_snapshot_full_refresh_message_parties_group_index, market_data_snapshot_full_refresh_message_parties_group_index)
    tree.set_generated(iteration)
  end

  -- Party Id: string8
  index, party_id = lseg_ndfmatching_marketdata_sbe_v1_6.party_id.dissect(buffer, index, packet, parent)

  -- Party Id Source: partyIDSourceEnum
  index, party_id_source = lseg_ndfmatching_marketdata_sbe_v1_6.party_id_source.dissect(buffer, index, packet, parent)

  -- Party Role: partyRoleEnum
  index, party_role = lseg_ndfmatching_marketdata_sbe_v1_6.party_role.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Data Snapshot Full Refresh Message Parties Group
lseg_ndfmatching_marketdata_sbe_v1_6.market_data_snapshot_full_refresh_message_parties_group.dissect = function(buffer, offset, packet, parent, market_data_snapshot_full_refresh_message_parties_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.market_data_snapshot_full_refresh_message_parties_group, buffer(offset, 0))
    local index = lseg_ndfmatching_marketdata_sbe_v1_6.market_data_snapshot_full_refresh_message_parties_group.fields(buffer, offset, packet, parent, market_data_snapshot_full_refresh_message_parties_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_ndfmatching_marketdata_sbe_v1_6.market_data_snapshot_full_refresh_message_parties_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_ndfmatching_marketdata_sbe_v1_6.market_data_snapshot_full_refresh_message_parties_group.fields(buffer, offset, packet, parent, market_data_snapshot_full_refresh_message_parties_group_index)
  end
end

-- ***********************************************************************
-- Market Data Snapshot Full Refresh Message Parties Groups: Parties Block

lseg_ndfmatching_marketdata_sbe_v1_6.market_data_snapshot_full_refresh_message_parties_groups = {}

-- Calculate size of: Market Data Snapshot Full Refresh Message Parties Groups
lseg_ndfmatching_marketdata_sbe_v1_6.market_data_snapshot_full_refresh_message_parties_groups.size = function(buffer, offset)
  local index = 0

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.group_size_encoding.size

  -- Calculate field size from count
  local market_data_snapshot_full_refresh_message_parties_group_count = buffer(offset + index - 6, 2):uint()
  index = index + market_data_snapshot_full_refresh_message_parties_group_count * 10

  return index
end

-- Display: Market Data Snapshot Full Refresh Message Parties Groups
lseg_ndfmatching_marketdata_sbe_v1_6.market_data_snapshot_full_refresh_message_parties_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Data Snapshot Full Refresh Message Parties Groups
lseg_ndfmatching_marketdata_sbe_v1_6.market_data_snapshot_full_refresh_message_parties_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 4 fields
  index, group_size_encoding = lseg_ndfmatching_marketdata_sbe_v1_6.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 6, 2):uint()

  -- Repeating: Market Data Snapshot Full Refresh Message Parties Group
  for market_data_snapshot_full_refresh_message_parties_group_index = 1, num_in_group do
    index, market_data_snapshot_full_refresh_message_parties_group = lseg_ndfmatching_marketdata_sbe_v1_6.market_data_snapshot_full_refresh_message_parties_group.dissect(buffer, index, packet, parent, market_data_snapshot_full_refresh_message_parties_group_index)
  end

  return index
end

-- Dissect: Market Data Snapshot Full Refresh Message Parties Groups
lseg_ndfmatching_marketdata_sbe_v1_6.market_data_snapshot_full_refresh_message_parties_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.market_data_snapshot_full_refresh_message_parties_groups, buffer(offset, 0))
    local index = lseg_ndfmatching_marketdata_sbe_v1_6.market_data_snapshot_full_refresh_message_parties_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_ndfmatching_marketdata_sbe_v1_6.market_data_snapshot_full_refresh_message_parties_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_ndfmatching_marketdata_sbe_v1_6.market_data_snapshot_full_refresh_message_parties_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Market Data Snapshot Full Refresh Message M D Entries Group: MDEntries

lseg_ndfmatching_marketdata_sbe_v1_6.market_data_snapshot_full_refresh_message_m_d_entries_group = {}

-- Calculate size of: Market Data Snapshot Full Refresh Message M D Entries Group
lseg_ndfmatching_marketdata_sbe_v1_6.market_data_snapshot_full_refresh_message_m_d_entries_group.size = function(buffer, offset)
  local index = 0

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_type.size

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_id.size

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_px.size

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_size.size

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_time.size

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.number_of_orders.size

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_position_no.size

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.md_price_level.size

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.aggressor_side.size

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.screened_md_type.size

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.ord_p_fill.size

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_calculation_period.size

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_closing_time.size

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.credit_code.size

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.market_data_snapshot_full_refresh_message_parties_groups.size(buffer, offset + index)

  return index
end

-- Display: Market Data Snapshot Full Refresh Message M D Entries Group
lseg_ndfmatching_marketdata_sbe_v1_6.market_data_snapshot_full_refresh_message_m_d_entries_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Data Snapshot Full Refresh Message M D Entries Group
lseg_ndfmatching_marketdata_sbe_v1_6.market_data_snapshot_full_refresh_message_m_d_entries_group.fields = function(buffer, offset, packet, parent, market_data_snapshot_full_refresh_message_m_d_entries_group_index)
  local index = offset

  -- Implicit Market Data Snapshot Full Refresh Message M D Entries Group Index
  if market_data_snapshot_full_refresh_message_m_d_entries_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.market_data_snapshot_full_refresh_message_m_d_entries_group_index, market_data_snapshot_full_refresh_message_m_d_entries_group_index)
    tree.set_generated(iteration)
  end

  -- Md Entry Type: entryTypeEnum
  index, md_entry_type = lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_type.dissect(buffer, index, packet, parent)

  -- Md Entry Id: string20
  index, md_entry_id = lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_id.dissect(buffer, index, packet, parent)

  -- Md Entry Px: decimalEncoding
  index, md_entry_px = lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_px.dissect(buffer, index, packet, parent)

  -- Md Entry Size: qtyEncoding
  index, md_entry_size = lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_size.dissect(buffer, index, packet, parent)

  -- Md Entry Time: timestampEncoding
  index, md_entry_time = lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_time.dissect(buffer, index, packet, parent)

  -- Number Of Orders: uint32
  index, number_of_orders = lseg_ndfmatching_marketdata_sbe_v1_6.number_of_orders.dissect(buffer, index, packet, parent)

  -- Md Entry Position No: uint32
  index, md_entry_position_no = lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_position_no.dissect(buffer, index, packet, parent)

  -- Md Price Level: uint32
  index, md_price_level = lseg_ndfmatching_marketdata_sbe_v1_6.md_price_level.dissect(buffer, index, packet, parent)

  -- Aggressor Side: aggressorSideEnum
  index, aggressor_side = lseg_ndfmatching_marketdata_sbe_v1_6.aggressor_side.dissect(buffer, index, packet, parent)

  -- Screened Md Type: screenedMDRequestTypeEnum
  index, screened_md_type = lseg_ndfmatching_marketdata_sbe_v1_6.screened_md_type.dissect(buffer, index, packet, parent)

  -- Ord P Fill: booleanEnum
  index, ord_p_fill = lseg_ndfmatching_marketdata_sbe_v1_6.ord_p_fill.dissect(buffer, index, packet, parent)

  -- Md Entry Calculation Period: int32
  index, md_entry_calculation_period = lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_calculation_period.dissect(buffer, index, packet, parent)

  -- Md Entry Closing Time: timestampEncoding
  index, md_entry_closing_time = lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_closing_time.dissect(buffer, index, packet, parent)

  -- Credit Code: string4
  index, credit_code = lseg_ndfmatching_marketdata_sbe_v1_6.credit_code.dissect(buffer, index, packet, parent)

  -- Market Data Snapshot Full Refresh Message Parties Groups: Struct of 2 fields
  index, market_data_snapshot_full_refresh_message_parties_groups = lseg_ndfmatching_marketdata_sbe_v1_6.market_data_snapshot_full_refresh_message_parties_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Data Snapshot Full Refresh Message M D Entries Group
lseg_ndfmatching_marketdata_sbe_v1_6.market_data_snapshot_full_refresh_message_m_d_entries_group.dissect = function(buffer, offset, packet, parent, market_data_snapshot_full_refresh_message_m_d_entries_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.market_data_snapshot_full_refresh_message_m_d_entries_group, buffer(offset, 0))
    local index = lseg_ndfmatching_marketdata_sbe_v1_6.market_data_snapshot_full_refresh_message_m_d_entries_group.fields(buffer, offset, packet, parent, market_data_snapshot_full_refresh_message_m_d_entries_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_ndfmatching_marketdata_sbe_v1_6.market_data_snapshot_full_refresh_message_m_d_entries_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_ndfmatching_marketdata_sbe_v1_6.market_data_snapshot_full_refresh_message_m_d_entries_group.fields(buffer, offset, packet, parent, market_data_snapshot_full_refresh_message_m_d_entries_group_index)
  end
end

-- ***********************************************************************
-- Market Data Snapshot Full Refresh Message M D Entries Groups: MDEntries Block

lseg_ndfmatching_marketdata_sbe_v1_6.market_data_snapshot_full_refresh_message_m_d_entries_groups = {}

-- Calculate size of: Market Data Snapshot Full Refresh Message M D Entries Groups
lseg_ndfmatching_marketdata_sbe_v1_6.market_data_snapshot_full_refresh_message_m_d_entries_groups.size = function(buffer, offset)
  local index = 0

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.group_size_encoding.size

  -- Calculate field size from count
  local market_data_snapshot_full_refresh_message_m_d_entries_group_count = buffer(offset + index - 6, 2):uint()
  for i = 1, market_data_snapshot_full_refresh_message_m_d_entries_group_count do
    index = index + lseg_ndfmatching_marketdata_sbe_v1_6.market_data_snapshot_full_refresh_message_m_d_entries_group.size(buffer, offset + index)
  end
  return index
end

-- Display: Market Data Snapshot Full Refresh Message M D Entries Groups
lseg_ndfmatching_marketdata_sbe_v1_6.market_data_snapshot_full_refresh_message_m_d_entries_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Data Snapshot Full Refresh Message M D Entries Groups
lseg_ndfmatching_marketdata_sbe_v1_6.market_data_snapshot_full_refresh_message_m_d_entries_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 4 fields
  index, group_size_encoding = lseg_ndfmatching_marketdata_sbe_v1_6.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 6, 2):uint()

  -- Repeating: Market Data Snapshot Full Refresh Message M D Entries Group
  for market_data_snapshot_full_refresh_message_m_d_entries_group_index = 1, num_in_group do
    index, market_data_snapshot_full_refresh_message_m_d_entries_group = lseg_ndfmatching_marketdata_sbe_v1_6.market_data_snapshot_full_refresh_message_m_d_entries_group.dissect(buffer, index, packet, parent, market_data_snapshot_full_refresh_message_m_d_entries_group_index)
  end

  return index
end

-- Dissect: Market Data Snapshot Full Refresh Message M D Entries Groups
lseg_ndfmatching_marketdata_sbe_v1_6.market_data_snapshot_full_refresh_message_m_d_entries_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.market_data_snapshot_full_refresh_message_m_d_entries_groups, buffer(offset, 0))
    local index = lseg_ndfmatching_marketdata_sbe_v1_6.market_data_snapshot_full_refresh_message_m_d_entries_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_ndfmatching_marketdata_sbe_v1_6.market_data_snapshot_full_refresh_message_m_d_entries_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_ndfmatching_marketdata_sbe_v1_6.market_data_snapshot_full_refresh_message_m_d_entries_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Market Data Snapshot Full Refresh Message

lseg_ndfmatching_marketdata_sbe_v1_6.market_data_snapshot_full_refresh_message = {}

-- Calculate size of: Market Data Snapshot Full Refresh Message
lseg_ndfmatching_marketdata_sbe_v1_6.market_data_snapshot_full_refresh_message.size = function(buffer, offset)
  local index = 0

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.appl_id.size

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.book_state_id.size

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.conflation_id_optional.size

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.last_fragment.size

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.security_id_optional.size

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.md_sub_book_type_optional.size

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.security_type.size

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.md_security_trading_status_optional.size

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.md_halt_reason.size

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.credit_state_id.size

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.message_event_source.size

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.market_data_snapshot_full_refresh_message_m_d_entries_groups.size(buffer, offset + index)

  return index
end

-- Display: Market Data Snapshot Full Refresh Message
lseg_ndfmatching_marketdata_sbe_v1_6.market_data_snapshot_full_refresh_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Data Snapshot Full Refresh Message
lseg_ndfmatching_marketdata_sbe_v1_6.market_data_snapshot_full_refresh_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Appl Id: string8
  index, appl_id = lseg_ndfmatching_marketdata_sbe_v1_6.appl_id.dissect(buffer, index, packet, parent)

  -- Book State Id: seqNo
  index, book_state_id = lseg_ndfmatching_marketdata_sbe_v1_6.book_state_id.dissect(buffer, index, packet, parent)

  -- Conflation Id Optional: uint64
  index, conflation_id_optional = lseg_ndfmatching_marketdata_sbe_v1_6.conflation_id_optional.dissect(buffer, index, packet, parent)

  -- Last Fragment: booleanEnum
  index, last_fragment = lseg_ndfmatching_marketdata_sbe_v1_6.last_fragment.dissect(buffer, index, packet, parent)

  -- Security Id Optional: string10
  index, security_id_optional = lseg_ndfmatching_marketdata_sbe_v1_6.security_id_optional.dissect(buffer, index, packet, parent)

  -- Md Sub Book Type Optional: uint8
  index, md_sub_book_type_optional = lseg_ndfmatching_marketdata_sbe_v1_6.md_sub_book_type_optional.dissect(buffer, index, packet, parent)

  -- Security Type: string8
  index, security_type = lseg_ndfmatching_marketdata_sbe_v1_6.security_type.dissect(buffer, index, packet, parent)

  -- Md Security Trading Status Optional: securityTradingStatusEnum
  index, md_security_trading_status_optional = lseg_ndfmatching_marketdata_sbe_v1_6.md_security_trading_status_optional.dissect(buffer, index, packet, parent)

  -- Md Halt Reason: haltReasonEnum
  index, md_halt_reason = lseg_ndfmatching_marketdata_sbe_v1_6.md_halt_reason.dissect(buffer, index, packet, parent)

  -- Credit State Id: uint64
  index, credit_state_id = lseg_ndfmatching_marketdata_sbe_v1_6.credit_state_id.dissect(buffer, index, packet, parent)

  -- Message Event Source: messageEventSourceEnum
  index, message_event_source = lseg_ndfmatching_marketdata_sbe_v1_6.message_event_source.dissect(buffer, index, packet, parent)

  -- Market Data Snapshot Full Refresh Message M D Entries Groups: Struct of 2 fields
  index, market_data_snapshot_full_refresh_message_m_d_entries_groups = lseg_ndfmatching_marketdata_sbe_v1_6.market_data_snapshot_full_refresh_message_m_d_entries_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Data Snapshot Full Refresh Message
lseg_ndfmatching_marketdata_sbe_v1_6.market_data_snapshot_full_refresh_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.market_data_snapshot_full_refresh_message, buffer(offset, 0))
    local index = lseg_ndfmatching_marketdata_sbe_v1_6.market_data_snapshot_full_refresh_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_ndfmatching_marketdata_sbe_v1_6.market_data_snapshot_full_refresh_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_ndfmatching_marketdata_sbe_v1_6.market_data_snapshot_full_refresh_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Security Definition Message Iceberg Tip Delay Grp Group: IcebergTipDelayGrp

lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_message_iceberg_tip_delay_grp_group = {}

-- Size: Security Definition Message Iceberg Tip Delay Grp Group
lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_message_iceberg_tip_delay_grp_group.size =
  lseg_ndfmatching_marketdata_sbe_v1_6.iceberg_tip_delay_id.size + 
  lseg_ndfmatching_marketdata_sbe_v1_6.min_replenish_delay.size + 
  lseg_ndfmatching_marketdata_sbe_v1_6.max_replenish_delay.size

-- Display: Security Definition Message Iceberg Tip Delay Grp Group
lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_message_iceberg_tip_delay_grp_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Definition Message Iceberg Tip Delay Grp Group
lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_message_iceberg_tip_delay_grp_group.fields = function(buffer, offset, packet, parent, security_definition_message_iceberg_tip_delay_grp_group_index)
  local index = offset

  -- Implicit Security Definition Message Iceberg Tip Delay Grp Group Index
  if security_definition_message_iceberg_tip_delay_grp_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.security_definition_message_iceberg_tip_delay_grp_group_index, security_definition_message_iceberg_tip_delay_grp_group_index)
    tree.set_generated(iteration)
  end

  -- Iceberg Tip Delay Id: string10
  index, iceberg_tip_delay_id = lseg_ndfmatching_marketdata_sbe_v1_6.iceberg_tip_delay_id.dissect(buffer, index, packet, parent)

  -- Min Replenish Delay: int32
  index, min_replenish_delay = lseg_ndfmatching_marketdata_sbe_v1_6.min_replenish_delay.dissect(buffer, index, packet, parent)

  -- Max Replenish Delay: int32
  index, max_replenish_delay = lseg_ndfmatching_marketdata_sbe_v1_6.max_replenish_delay.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Security Definition Message Iceberg Tip Delay Grp Group
lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_message_iceberg_tip_delay_grp_group.dissect = function(buffer, offset, packet, parent, security_definition_message_iceberg_tip_delay_grp_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.security_definition_message_iceberg_tip_delay_grp_group, buffer(offset, 0))
    local index = lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_message_iceberg_tip_delay_grp_group.fields(buffer, offset, packet, parent, security_definition_message_iceberg_tip_delay_grp_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_message_iceberg_tip_delay_grp_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_message_iceberg_tip_delay_grp_group.fields(buffer, offset, packet, parent, security_definition_message_iceberg_tip_delay_grp_group_index)
  end
end

-- ***********************************************************************
-- Security Definition Message Iceberg Tip Delay Grp Groups: IcebergTipDelayGrp Block

lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_message_iceberg_tip_delay_grp_groups = {}

-- Calculate size of: Security Definition Message Iceberg Tip Delay Grp Groups
lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_message_iceberg_tip_delay_grp_groups.size = function(buffer, offset)
  local index = 0

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.group_size_encoding.size

  -- Calculate field size from count
  local security_definition_message_iceberg_tip_delay_grp_group_count = buffer(offset + index - 6, 2):uint()
  index = index + security_definition_message_iceberg_tip_delay_grp_group_count * 18

  return index
end

-- Display: Security Definition Message Iceberg Tip Delay Grp Groups
lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_message_iceberg_tip_delay_grp_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Definition Message Iceberg Tip Delay Grp Groups
lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_message_iceberg_tip_delay_grp_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 4 fields
  index, group_size_encoding = lseg_ndfmatching_marketdata_sbe_v1_6.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 6, 2):uint()

  -- Repeating: Security Definition Message Iceberg Tip Delay Grp Group
  for security_definition_message_iceberg_tip_delay_grp_group_index = 1, num_in_group do
    index, security_definition_message_iceberg_tip_delay_grp_group = lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_message_iceberg_tip_delay_grp_group.dissect(buffer, index, packet, parent, security_definition_message_iceberg_tip_delay_grp_group_index)
  end

  return index
end

-- Dissect: Security Definition Message Iceberg Tip Delay Grp Groups
lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_message_iceberg_tip_delay_grp_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.security_definition_message_iceberg_tip_delay_grp_groups, buffer(offset, 0))
    local index = lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_message_iceberg_tip_delay_grp_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_message_iceberg_tip_delay_grp_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_message_iceberg_tip_delay_grp_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Security Definition Message Legs Grp Group: LegsGrp

lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_message_legs_grp_group = {}

-- Size: Security Definition Message Legs Grp Group
lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_message_legs_grp_group.size =
  lseg_ndfmatching_marketdata_sbe_v1_6.leg_id.size + 
  lseg_ndfmatching_marketdata_sbe_v1_6.leg_settl_type.size + 
  lseg_ndfmatching_marketdata_sbe_v1_6.leg_settl_date.size + 
  lseg_ndfmatching_marketdata_sbe_v1_6.leg_security_id.size + 
  lseg_ndfmatching_marketdata_sbe_v1_6.leg_security_id_source.size

-- Display: Security Definition Message Legs Grp Group
lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_message_legs_grp_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Definition Message Legs Grp Group
lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_message_legs_grp_group.fields = function(buffer, offset, packet, parent, security_definition_message_legs_grp_group_index)
  local index = offset

  -- Implicit Security Definition Message Legs Grp Group Index
  if security_definition_message_legs_grp_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.security_definition_message_legs_grp_group_index, security_definition_message_legs_grp_group_index)
    tree.set_generated(iteration)
  end

  -- Leg Id: legIDEnum
  index, leg_id = lseg_ndfmatching_marketdata_sbe_v1_6.leg_id.dissect(buffer, index, packet, parent)

  -- Leg Settl Type: settlType
  index, leg_settl_type = lseg_ndfmatching_marketdata_sbe_v1_6.leg_settl_type.dissect(buffer, index, packet, parent)

  -- Leg Settl Date: date
  index, leg_settl_date = lseg_ndfmatching_marketdata_sbe_v1_6.leg_settl_date.dissect(buffer, index, packet, parent)

  -- Leg Security Id: ISIN
  index, leg_security_id = lseg_ndfmatching_marketdata_sbe_v1_6.leg_security_id.dissect(buffer, index, packet, parent)

  -- Leg Security Id Source: legSecurityIDSourceEnum
  index, leg_security_id_source = lseg_ndfmatching_marketdata_sbe_v1_6.leg_security_id_source.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Security Definition Message Legs Grp Group
lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_message_legs_grp_group.dissect = function(buffer, offset, packet, parent, security_definition_message_legs_grp_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.security_definition_message_legs_grp_group, buffer(offset, 0))
    local index = lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_message_legs_grp_group.fields(buffer, offset, packet, parent, security_definition_message_legs_grp_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_message_legs_grp_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_message_legs_grp_group.fields(buffer, offset, packet, parent, security_definition_message_legs_grp_group_index)
  end
end

-- ***********************************************************************
-- Security Definition Message Legs Grp Groups: LegsGrp Block

lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_message_legs_grp_groups = {}

-- Calculate size of: Security Definition Message Legs Grp Groups
lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_message_legs_grp_groups.size = function(buffer, offset)
  local index = 0

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.group_size_encoding.size

  -- Calculate field size from count
  local security_definition_message_legs_grp_group_count = buffer(offset + index - 6, 2):uint()
  index = index + security_definition_message_legs_grp_group_count * 20

  return index
end

-- Display: Security Definition Message Legs Grp Groups
lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_message_legs_grp_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Definition Message Legs Grp Groups
lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_message_legs_grp_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 4 fields
  index, group_size_encoding = lseg_ndfmatching_marketdata_sbe_v1_6.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 6, 2):uint()

  -- Repeating: Security Definition Message Legs Grp Group
  for security_definition_message_legs_grp_group_index = 1, num_in_group do
    index, security_definition_message_legs_grp_group = lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_message_legs_grp_group.dissect(buffer, index, packet, parent, security_definition_message_legs_grp_group_index)
  end

  return index
end

-- Dissect: Security Definition Message Legs Grp Groups
lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_message_legs_grp_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.security_definition_message_legs_grp_groups, buffer(offset, 0))
    local index = lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_message_legs_grp_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_message_legs_grp_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_message_legs_grp_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Security Definition Message Sec Alt I D Grp Group: SecAltIDGrp

lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_message_sec_alt_i_d_grp_group = {}

-- Size: Security Definition Message Sec Alt I D Grp Group
lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_message_sec_alt_i_d_grp_group.size =
  lseg_ndfmatching_marketdata_sbe_v1_6.security_alt_id.size + 
  lseg_ndfmatching_marketdata_sbe_v1_6.security_alt_id_source.size

-- Display: Security Definition Message Sec Alt I D Grp Group
lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_message_sec_alt_i_d_grp_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Definition Message Sec Alt I D Grp Group
lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_message_sec_alt_i_d_grp_group.fields = function(buffer, offset, packet, parent, security_definition_message_sec_alt_i_d_grp_group_index)
  local index = offset

  -- Implicit Security Definition Message Sec Alt I D Grp Group Index
  if security_definition_message_sec_alt_i_d_grp_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.security_definition_message_sec_alt_i_d_grp_group_index, security_definition_message_sec_alt_i_d_grp_group_index)
    tree.set_generated(iteration)
  end

  -- Security Alt Id: ISIN
  index, security_alt_id = lseg_ndfmatching_marketdata_sbe_v1_6.security_alt_id.dissect(buffer, index, packet, parent)

  -- Security Alt Id Source: securityAltIDSourceEnum
  index, security_alt_id_source = lseg_ndfmatching_marketdata_sbe_v1_6.security_alt_id_source.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Security Definition Message Sec Alt I D Grp Group
lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_message_sec_alt_i_d_grp_group.dissect = function(buffer, offset, packet, parent, security_definition_message_sec_alt_i_d_grp_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.security_definition_message_sec_alt_i_d_grp_group, buffer(offset, 0))
    local index = lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_message_sec_alt_i_d_grp_group.fields(buffer, offset, packet, parent, security_definition_message_sec_alt_i_d_grp_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_message_sec_alt_i_d_grp_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_message_sec_alt_i_d_grp_group.fields(buffer, offset, packet, parent, security_definition_message_sec_alt_i_d_grp_group_index)
  end
end

-- ***********************************************************************
-- Security Definition Message Sec Alt I D Grp Groups: SecAltIDGrp Block

lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_message_sec_alt_i_d_grp_groups = {}

-- Calculate size of: Security Definition Message Sec Alt I D Grp Groups
lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_message_sec_alt_i_d_grp_groups.size = function(buffer, offset)
  local index = 0

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.group_size_encoding.size

  -- Calculate field size from count
  local security_definition_message_sec_alt_i_d_grp_group_count = buffer(offset + index - 6, 2):uint()
  index = index + security_definition_message_sec_alt_i_d_grp_group_count * 13

  return index
end

-- Display: Security Definition Message Sec Alt I D Grp Groups
lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_message_sec_alt_i_d_grp_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Definition Message Sec Alt I D Grp Groups
lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_message_sec_alt_i_d_grp_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 4 fields
  index, group_size_encoding = lseg_ndfmatching_marketdata_sbe_v1_6.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 6, 2):uint()

  -- Repeating: Security Definition Message Sec Alt I D Grp Group
  for security_definition_message_sec_alt_i_d_grp_group_index = 1, num_in_group do
    index, security_definition_message_sec_alt_i_d_grp_group = lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_message_sec_alt_i_d_grp_group.dissect(buffer, index, packet, parent, security_definition_message_sec_alt_i_d_grp_group_index)
  end

  return index
end

-- Dissect: Security Definition Message Sec Alt I D Grp Groups
lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_message_sec_alt_i_d_grp_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.security_definition_message_sec_alt_i_d_grp_groups, buffer(offset, 0))
    local index = lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_message_sec_alt_i_d_grp_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_message_sec_alt_i_d_grp_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_message_sec_alt_i_d_grp_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Security Definition Message Rate Precision Grp Group: RatePrecisionGrp

lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_message_rate_precision_grp_group = {}

-- Size: Security Definition Message Rate Precision Grp Group
lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_message_rate_precision_grp_group.size =
  lseg_ndfmatching_marketdata_sbe_v1_6.minimum_value.size + 
  lseg_ndfmatching_marketdata_sbe_v1_6.maximum_value.size + 
  lseg_ndfmatching_marketdata_sbe_v1_6.rate_precision.size + 
  lseg_ndfmatching_marketdata_sbe_v1_6.right_dps.size

-- Display: Security Definition Message Rate Precision Grp Group
lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_message_rate_precision_grp_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Definition Message Rate Precision Grp Group
lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_message_rate_precision_grp_group.fields = function(buffer, offset, packet, parent, security_definition_message_rate_precision_grp_group_index)
  local index = offset

  -- Implicit Security Definition Message Rate Precision Grp Group Index
  if security_definition_message_rate_precision_grp_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.security_definition_message_rate_precision_grp_group_index, security_definition_message_rate_precision_grp_group_index)
    tree.set_generated(iteration)
  end

  -- Minimum Value: decimalEncoding
  index, minimum_value = lseg_ndfmatching_marketdata_sbe_v1_6.minimum_value.dissect(buffer, index, packet, parent)

  -- Maximum Value: decimalEncoding
  index, maximum_value = lseg_ndfmatching_marketdata_sbe_v1_6.maximum_value.dissect(buffer, index, packet, parent)

  -- Rate Precision: int64
  index, rate_precision = lseg_ndfmatching_marketdata_sbe_v1_6.rate_precision.dissect(buffer, index, packet, parent)

  -- Right Dps: uint8
  index, right_dps = lseg_ndfmatching_marketdata_sbe_v1_6.right_dps.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Security Definition Message Rate Precision Grp Group
lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_message_rate_precision_grp_group.dissect = function(buffer, offset, packet, parent, security_definition_message_rate_precision_grp_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.security_definition_message_rate_precision_grp_group, buffer(offset, 0))
    local index = lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_message_rate_precision_grp_group.fields(buffer, offset, packet, parent, security_definition_message_rate_precision_grp_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_message_rate_precision_grp_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_message_rate_precision_grp_group.fields(buffer, offset, packet, parent, security_definition_message_rate_precision_grp_group_index)
  end
end

-- ***********************************************************************
-- Security Definition Message Rate Precision Grp Groups: RatePrecisionGrp Block

lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_message_rate_precision_grp_groups = {}

-- Calculate size of: Security Definition Message Rate Precision Grp Groups
lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_message_rate_precision_grp_groups.size = function(buffer, offset)
  local index = 0

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.group_size_encoding.size

  -- Calculate field size from count
  local security_definition_message_rate_precision_grp_group_count = buffer(offset + index - 6, 2):uint()
  index = index + security_definition_message_rate_precision_grp_group_count * 25

  return index
end

-- Display: Security Definition Message Rate Precision Grp Groups
lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_message_rate_precision_grp_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Definition Message Rate Precision Grp Groups
lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_message_rate_precision_grp_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 4 fields
  index, group_size_encoding = lseg_ndfmatching_marketdata_sbe_v1_6.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 6, 2):uint()

  -- Repeating: Security Definition Message Rate Precision Grp Group
  for security_definition_message_rate_precision_grp_group_index = 1, num_in_group do
    index, security_definition_message_rate_precision_grp_group = lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_message_rate_precision_grp_group.dissect(buffer, index, packet, parent, security_definition_message_rate_precision_grp_group_index)
  end

  return index
end

-- Dissect: Security Definition Message Rate Precision Grp Groups
lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_message_rate_precision_grp_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.security_definition_message_rate_precision_grp_groups, buffer(offset, 0))
    local index = lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_message_rate_precision_grp_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_message_rate_precision_grp_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_message_rate_precision_grp_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Security Definition Message

lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_message = {}

-- Calculate size of: Security Definition Message
lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_message.size = function(buffer, offset)
  local index = 0

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.appl_id.size

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.appl_seq_no.size

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.last_rpt_requested.size

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.security_status.size

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.security_type.size

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.settl_type.size

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.settl_date.size

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.fixing_date.size

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.currency_1.size

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.currency_2.size

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.symbol.size

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.book_depth_price_threshold.size

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.depth_of_book.size

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.md_primary_port.size

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.md_secondary_port.size

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.min_qty.size

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.lot_size.size

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.ex_destination.size

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.market_segment_id.size

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.md_sub_book_type_optional.size

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.security_response_type.size

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.security_reject_reason.size

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.timed_order_min_duration.size

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.timed_order_max_duration.size

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.minimum_quote_life.size

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.min_iceberg_order_tip_size.size

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.max_iceberg_order_tip_size.size

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_message_rate_precision_grp_groups.size(buffer, offset + index)

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_message_sec_alt_i_d_grp_groups.size(buffer, offset + index)

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_message_legs_grp_groups.size(buffer, offset + index)

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_message_iceberg_tip_delay_grp_groups.size(buffer, offset + index)

  return index
end

-- Display: Security Definition Message
lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Definition Message
lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Appl Id: string8
  index, appl_id = lseg_ndfmatching_marketdata_sbe_v1_6.appl_id.dissect(buffer, index, packet, parent)

  -- Appl Seq No: seqNo
  index, appl_seq_no = lseg_ndfmatching_marketdata_sbe_v1_6.appl_seq_no.dissect(buffer, index, packet, parent)

  -- Last Rpt Requested: booleanEnum
  index, last_rpt_requested = lseg_ndfmatching_marketdata_sbe_v1_6.last_rpt_requested.dissect(buffer, index, packet, parent)

  -- Security Status: securityStatusEnum
  index, security_status = lseg_ndfmatching_marketdata_sbe_v1_6.security_status.dissect(buffer, index, packet, parent)

  -- Security Type: string8
  index, security_type = lseg_ndfmatching_marketdata_sbe_v1_6.security_type.dissect(buffer, index, packet, parent)

  -- Settl Type: settlType
  index, settl_type = lseg_ndfmatching_marketdata_sbe_v1_6.settl_type.dissect(buffer, index, packet, parent)

  -- Settl Date: date
  index, settl_date = lseg_ndfmatching_marketdata_sbe_v1_6.settl_date.dissect(buffer, index, packet, parent)

  -- Fixing Date: date
  index, fixing_date = lseg_ndfmatching_marketdata_sbe_v1_6.fixing_date.dissect(buffer, index, packet, parent)

  -- Currency 1: currency
  index, currency_1 = lseg_ndfmatching_marketdata_sbe_v1_6.currency_1.dissect(buffer, index, packet, parent)

  -- Currency 2: currency
  index, currency_2 = lseg_ndfmatching_marketdata_sbe_v1_6.currency_2.dissect(buffer, index, packet, parent)

  -- Symbol: symbol
  index, symbol = lseg_ndfmatching_marketdata_sbe_v1_6.symbol.dissect(buffer, index, packet, parent)

  -- Book Depth Price Threshold: thresholdEncoding
  index, book_depth_price_threshold = lseg_ndfmatching_marketdata_sbe_v1_6.book_depth_price_threshold.dissect(buffer, index, packet, parent)

  -- Depth Of Book: uint32
  index, depth_of_book = lseg_ndfmatching_marketdata_sbe_v1_6.depth_of_book.dissect(buffer, index, packet, parent)

  -- Md Primary Port: uint16
  index, md_primary_port = lseg_ndfmatching_marketdata_sbe_v1_6.md_primary_port.dissect(buffer, index, packet, parent)

  -- Md Secondary Port: uint16
  index, md_secondary_port = lseg_ndfmatching_marketdata_sbe_v1_6.md_secondary_port.dissect(buffer, index, packet, parent)

  -- Min Qty: qtyEncoding
  index, min_qty = lseg_ndfmatching_marketdata_sbe_v1_6.min_qty.dissect(buffer, index, packet, parent)

  -- Lot Size: qtyEncoding
  index, lot_size = lseg_ndfmatching_marketdata_sbe_v1_6.lot_size.dissect(buffer, index, packet, parent)

  -- Ex Destination: exDestinationEnum
  index, ex_destination = lseg_ndfmatching_marketdata_sbe_v1_6.ex_destination.dissect(buffer, index, packet, parent)

  -- Market Segment Id: marketSegmentIDEnum
  index, market_segment_id = lseg_ndfmatching_marketdata_sbe_v1_6.market_segment_id.dissect(buffer, index, packet, parent)

  -- Md Sub Book Type Optional: uint8
  index, md_sub_book_type_optional = lseg_ndfmatching_marketdata_sbe_v1_6.md_sub_book_type_optional.dissect(buffer, index, packet, parent)

  -- Security Response Type: securityResponseTypeEnum
  index, security_response_type = lseg_ndfmatching_marketdata_sbe_v1_6.security_response_type.dissect(buffer, index, packet, parent)

  -- Security Reject Reason: securityRejectReasonEnum
  index, security_reject_reason = lseg_ndfmatching_marketdata_sbe_v1_6.security_reject_reason.dissect(buffer, index, packet, parent)

  -- Timed Order Min Duration: uint32
  index, timed_order_min_duration = lseg_ndfmatching_marketdata_sbe_v1_6.timed_order_min_duration.dissect(buffer, index, packet, parent)

  -- Timed Order Max Duration: uint32
  index, timed_order_max_duration = lseg_ndfmatching_marketdata_sbe_v1_6.timed_order_max_duration.dissect(buffer, index, packet, parent)

  -- Minimum Quote Life: uint32
  index, minimum_quote_life = lseg_ndfmatching_marketdata_sbe_v1_6.minimum_quote_life.dissect(buffer, index, packet, parent)

  -- Min Iceberg Order Tip Size: qtyEncoding
  index, min_iceberg_order_tip_size = lseg_ndfmatching_marketdata_sbe_v1_6.min_iceberg_order_tip_size.dissect(buffer, index, packet, parent)

  -- Max Iceberg Order Tip Size: qtyEncoding
  index, max_iceberg_order_tip_size = lseg_ndfmatching_marketdata_sbe_v1_6.max_iceberg_order_tip_size.dissect(buffer, index, packet, parent)

  -- Security Definition Message Rate Precision Grp Groups: Struct of 2 fields
  index, security_definition_message_rate_precision_grp_groups = lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_message_rate_precision_grp_groups.dissect(buffer, index, packet, parent)

  -- Security Definition Message Sec Alt I D Grp Groups: Struct of 2 fields
  index, security_definition_message_sec_alt_i_d_grp_groups = lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_message_sec_alt_i_d_grp_groups.dissect(buffer, index, packet, parent)

  -- Security Definition Message Legs Grp Groups: Struct of 2 fields
  index, security_definition_message_legs_grp_groups = lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_message_legs_grp_groups.dissect(buffer, index, packet, parent)

  -- Security Definition Message Iceberg Tip Delay Grp Groups: Struct of 2 fields
  index, security_definition_message_iceberg_tip_delay_grp_groups = lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_message_iceberg_tip_delay_grp_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Security Definition Message
lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.security_definition_message, buffer(offset, 0))
    local index = lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Md Req Rej Reason: MDReqRejReason data struct

lseg_ndfmatching_marketdata_sbe_v1_6.md_req_rej_reason = {}

-- Calculate size of: Md Req Rej Reason
lseg_ndfmatching_marketdata_sbe_v1_6.md_req_rej_reason.size = function(buffer, offset)
  local index = 0

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.md_req_rej_reason_length.size

  local md_req_rej_reason_length = buffer(offset + 0, 2):uint()

  if md_req_rej_reason_length > 0 then
    -- Parse runtime size of: Md Req Rej Reason Data
    index = index + buffer(offset + index - 2, 2):uint()

  end

  return index
end

-- Display: Md Req Rej Reason
lseg_ndfmatching_marketdata_sbe_v1_6.md_req_rej_reason.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return value
end

-- Dissect Fields: Md Req Rej Reason
lseg_ndfmatching_marketdata_sbe_v1_6.md_req_rej_reason.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Md Req Rej Reason Length: uint16
  index, md_req_rej_reason_length = lseg_ndfmatching_marketdata_sbe_v1_6.md_req_rej_reason_length.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Md Req Rej Reason Data
  local md_req_rej_reason_data = nil

  local md_req_rej_reason_data_exists = md_req_rej_reason_length > 0

  if md_req_rej_reason_data_exists then

    -- Runtime Size Of: Md Req Rej Reason Data
    index, md_req_rej_reason_data = lseg_ndfmatching_marketdata_sbe_v1_6.md_req_rej_reason_data.dissect(buffer, index, packet, parent, md_req_rej_reason_length)
  end

  -- Composite value
  local md_req_rej_reason = md_req_rej_reason_data

  return index, md_req_rej_reason
end

-- Dissect: Md Req Rej Reason
lseg_ndfmatching_marketdata_sbe_v1_6.md_req_rej_reason.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.md_req_rej_reason, buffer(offset, 0))
    local index, value = lseg_ndfmatching_marketdata_sbe_v1_6.md_req_rej_reason.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_ndfmatching_marketdata_sbe_v1_6.md_req_rej_reason.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_ndfmatching_marketdata_sbe_v1_6.md_req_rej_reason.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Market Data Request Rejection Message

lseg_ndfmatching_marketdata_sbe_v1_6.market_data_request_rejection_message = {}

-- Calculate size of: Market Data Request Rejection Message
lseg_ndfmatching_marketdata_sbe_v1_6.market_data_request_rejection_message.size = function(buffer, offset)
  local index = 0

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.md_req_id.size

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.md_req_rej_reason.size(buffer, offset + index)

  return index
end

-- Display: Market Data Request Rejection Message
lseg_ndfmatching_marketdata_sbe_v1_6.market_data_request_rejection_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Data Request Rejection Message
lseg_ndfmatching_marketdata_sbe_v1_6.market_data_request_rejection_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Md Req Id: string8
  index, md_req_id = lseg_ndfmatching_marketdata_sbe_v1_6.md_req_id.dissect(buffer, index, packet, parent)

  -- Md Req Rej Reason: Struct of 2 fields
  index, md_req_rej_reason = lseg_ndfmatching_marketdata_sbe_v1_6.md_req_rej_reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Data Request Rejection Message
lseg_ndfmatching_marketdata_sbe_v1_6.market_data_request_rejection_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.market_data_request_rejection_message, buffer(offset, 0))
    local index = lseg_ndfmatching_marketdata_sbe_v1_6.market_data_request_rejection_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_ndfmatching_marketdata_sbe_v1_6.market_data_request_rejection_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_ndfmatching_marketdata_sbe_v1_6.market_data_request_rejection_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Market Data Request Message Related Sym Grp Group: RelatedSymGrp

lseg_ndfmatching_marketdata_sbe_v1_6.market_data_request_message_related_sym_grp_group = {}

-- Size: Market Data Request Message Related Sym Grp Group
lseg_ndfmatching_marketdata_sbe_v1_6.market_data_request_message_related_sym_grp_group.size =
  lseg_ndfmatching_marketdata_sbe_v1_6.security_id_optional.size + 
  lseg_ndfmatching_marketdata_sbe_v1_6.screened_md_request_type.size

-- Display: Market Data Request Message Related Sym Grp Group
lseg_ndfmatching_marketdata_sbe_v1_6.market_data_request_message_related_sym_grp_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Data Request Message Related Sym Grp Group
lseg_ndfmatching_marketdata_sbe_v1_6.market_data_request_message_related_sym_grp_group.fields = function(buffer, offset, packet, parent, market_data_request_message_related_sym_grp_group_index)
  local index = offset

  -- Implicit Market Data Request Message Related Sym Grp Group Index
  if market_data_request_message_related_sym_grp_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.market_data_request_message_related_sym_grp_group_index, market_data_request_message_related_sym_grp_group_index)
    tree.set_generated(iteration)
  end

  -- Security Id Optional: string10
  index, security_id_optional = lseg_ndfmatching_marketdata_sbe_v1_6.security_id_optional.dissect(buffer, index, packet, parent)

  -- Screened Md Request Type: screenedMDRequestTypeEnum
  index, screened_md_request_type = lseg_ndfmatching_marketdata_sbe_v1_6.screened_md_request_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Data Request Message Related Sym Grp Group
lseg_ndfmatching_marketdata_sbe_v1_6.market_data_request_message_related_sym_grp_group.dissect = function(buffer, offset, packet, parent, market_data_request_message_related_sym_grp_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.market_data_request_message_related_sym_grp_group, buffer(offset, 0))
    local index = lseg_ndfmatching_marketdata_sbe_v1_6.market_data_request_message_related_sym_grp_group.fields(buffer, offset, packet, parent, market_data_request_message_related_sym_grp_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_ndfmatching_marketdata_sbe_v1_6.market_data_request_message_related_sym_grp_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_ndfmatching_marketdata_sbe_v1_6.market_data_request_message_related_sym_grp_group.fields(buffer, offset, packet, parent, market_data_request_message_related_sym_grp_group_index)
  end
end

-- ***********************************************************************
-- Market Data Request Message Related Sym Grp Groups: RelatedSymGrp Block

lseg_ndfmatching_marketdata_sbe_v1_6.market_data_request_message_related_sym_grp_groups = {}

-- Calculate size of: Market Data Request Message Related Sym Grp Groups
lseg_ndfmatching_marketdata_sbe_v1_6.market_data_request_message_related_sym_grp_groups.size = function(buffer, offset)
  local index = 0

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.group_size_encoding.size

  -- Calculate field size from count
  local market_data_request_message_related_sym_grp_group_count = buffer(offset + index - 6, 2):uint()
  index = index + market_data_request_message_related_sym_grp_group_count * 11

  return index
end

-- Display: Market Data Request Message Related Sym Grp Groups
lseg_ndfmatching_marketdata_sbe_v1_6.market_data_request_message_related_sym_grp_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Data Request Message Related Sym Grp Groups
lseg_ndfmatching_marketdata_sbe_v1_6.market_data_request_message_related_sym_grp_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 4 fields
  index, group_size_encoding = lseg_ndfmatching_marketdata_sbe_v1_6.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 6, 2):uint()

  -- Repeating: Market Data Request Message Related Sym Grp Group
  for market_data_request_message_related_sym_grp_group_index = 1, num_in_group do
    index, market_data_request_message_related_sym_grp_group = lseg_ndfmatching_marketdata_sbe_v1_6.market_data_request_message_related_sym_grp_group.dissect(buffer, index, packet, parent, market_data_request_message_related_sym_grp_group_index)
  end

  return index
end

-- Dissect: Market Data Request Message Related Sym Grp Groups
lseg_ndfmatching_marketdata_sbe_v1_6.market_data_request_message_related_sym_grp_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.market_data_request_message_related_sym_grp_groups, buffer(offset, 0))
    local index = lseg_ndfmatching_marketdata_sbe_v1_6.market_data_request_message_related_sym_grp_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_ndfmatching_marketdata_sbe_v1_6.market_data_request_message_related_sym_grp_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_ndfmatching_marketdata_sbe_v1_6.market_data_request_message_related_sym_grp_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Market Data Request Message M D Entry Type Grp Group: MDEntryTypeGrp

lseg_ndfmatching_marketdata_sbe_v1_6.market_data_request_message_m_d_entry_type_grp_group = {}

-- Size: Market Data Request Message M D Entry Type Grp Group
lseg_ndfmatching_marketdata_sbe_v1_6.market_data_request_message_m_d_entry_type_grp_group.size =
  lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_type_optional.size

-- Display: Market Data Request Message M D Entry Type Grp Group
lseg_ndfmatching_marketdata_sbe_v1_6.market_data_request_message_m_d_entry_type_grp_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Data Request Message M D Entry Type Grp Group
lseg_ndfmatching_marketdata_sbe_v1_6.market_data_request_message_m_d_entry_type_grp_group.fields = function(buffer, offset, packet, parent, market_data_request_message_m_d_entry_type_grp_group_index)
  local index = offset

  -- Implicit Market Data Request Message M D Entry Type Grp Group Index
  if market_data_request_message_m_d_entry_type_grp_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.market_data_request_message_m_d_entry_type_grp_group_index, market_data_request_message_m_d_entry_type_grp_group_index)
    tree.set_generated(iteration)
  end

  -- Md Entry Type Optional: entryTypeEnum
  index, md_entry_type_optional = lseg_ndfmatching_marketdata_sbe_v1_6.md_entry_type_optional.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Data Request Message M D Entry Type Grp Group
lseg_ndfmatching_marketdata_sbe_v1_6.market_data_request_message_m_d_entry_type_grp_group.dissect = function(buffer, offset, packet, parent, market_data_request_message_m_d_entry_type_grp_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.market_data_request_message_m_d_entry_type_grp_group, buffer(offset, 0))
    local index = lseg_ndfmatching_marketdata_sbe_v1_6.market_data_request_message_m_d_entry_type_grp_group.fields(buffer, offset, packet, parent, market_data_request_message_m_d_entry_type_grp_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_ndfmatching_marketdata_sbe_v1_6.market_data_request_message_m_d_entry_type_grp_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_ndfmatching_marketdata_sbe_v1_6.market_data_request_message_m_d_entry_type_grp_group.fields(buffer, offset, packet, parent, market_data_request_message_m_d_entry_type_grp_group_index)
  end
end

-- ***********************************************************************
-- Market Data Request Message M D Entry Type Grp Groups: MDEntryTypeGrp Block

lseg_ndfmatching_marketdata_sbe_v1_6.market_data_request_message_m_d_entry_type_grp_groups = {}

-- Calculate size of: Market Data Request Message M D Entry Type Grp Groups
lseg_ndfmatching_marketdata_sbe_v1_6.market_data_request_message_m_d_entry_type_grp_groups.size = function(buffer, offset)
  local index = 0

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.group_size_encoding.size

  -- Calculate field size from count
  local market_data_request_message_m_d_entry_type_grp_group_count = buffer(offset + index - 6, 2):uint()
  index = index + market_data_request_message_m_d_entry_type_grp_group_count * 1

  return index
end

-- Display: Market Data Request Message M D Entry Type Grp Groups
lseg_ndfmatching_marketdata_sbe_v1_6.market_data_request_message_m_d_entry_type_grp_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Data Request Message M D Entry Type Grp Groups
lseg_ndfmatching_marketdata_sbe_v1_6.market_data_request_message_m_d_entry_type_grp_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 4 fields
  index, group_size_encoding = lseg_ndfmatching_marketdata_sbe_v1_6.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 6, 2):uint()

  -- Repeating: Market Data Request Message M D Entry Type Grp Group
  for market_data_request_message_m_d_entry_type_grp_group_index = 1, num_in_group do
    index, market_data_request_message_m_d_entry_type_grp_group = lseg_ndfmatching_marketdata_sbe_v1_6.market_data_request_message_m_d_entry_type_grp_group.dissect(buffer, index, packet, parent, market_data_request_message_m_d_entry_type_grp_group_index)
  end

  return index
end

-- Dissect: Market Data Request Message M D Entry Type Grp Groups
lseg_ndfmatching_marketdata_sbe_v1_6.market_data_request_message_m_d_entry_type_grp_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.market_data_request_message_m_d_entry_type_grp_groups, buffer(offset, 0))
    local index = lseg_ndfmatching_marketdata_sbe_v1_6.market_data_request_message_m_d_entry_type_grp_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_ndfmatching_marketdata_sbe_v1_6.market_data_request_message_m_d_entry_type_grp_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_ndfmatching_marketdata_sbe_v1_6.market_data_request_message_m_d_entry_type_grp_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Market Data Request Message

lseg_ndfmatching_marketdata_sbe_v1_6.market_data_request_message = {}

-- Calculate size of: Market Data Request Message
lseg_ndfmatching_marketdata_sbe_v1_6.market_data_request_message.size = function(buffer, offset)
  local index = 0

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.md_req_id.size

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.subscription_request_type_subscription_request_type_enum.size

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.market_data_request_message_m_d_entry_type_grp_groups.size(buffer, offset + index)

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.market_data_request_message_related_sym_grp_groups.size(buffer, offset + index)

  return index
end

-- Display: Market Data Request Message
lseg_ndfmatching_marketdata_sbe_v1_6.market_data_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Data Request Message
lseg_ndfmatching_marketdata_sbe_v1_6.market_data_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Md Req Id: string8
  index, md_req_id = lseg_ndfmatching_marketdata_sbe_v1_6.md_req_id.dissect(buffer, index, packet, parent)

  -- Subscription Request Type Subscription Request Type Enum: subscriptionRequestTypeEnum
  index, subscription_request_type_subscription_request_type_enum = lseg_ndfmatching_marketdata_sbe_v1_6.subscription_request_type_subscription_request_type_enum.dissect(buffer, index, packet, parent)

  -- Market Data Request Message M D Entry Type Grp Groups: Struct of 2 fields
  index, market_data_request_message_m_d_entry_type_grp_groups = lseg_ndfmatching_marketdata_sbe_v1_6.market_data_request_message_m_d_entry_type_grp_groups.dissect(buffer, index, packet, parent)

  -- Market Data Request Message Related Sym Grp Groups: Struct of 2 fields
  index, market_data_request_message_related_sym_grp_groups = lseg_ndfmatching_marketdata_sbe_v1_6.market_data_request_message_related_sym_grp_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Data Request Message
lseg_ndfmatching_marketdata_sbe_v1_6.market_data_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.market_data_request_message, buffer(offset, 0))
    local index = lseg_ndfmatching_marketdata_sbe_v1_6.market_data_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_ndfmatching_marketdata_sbe_v1_6.market_data_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_ndfmatching_marketdata_sbe_v1_6.market_data_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Security Definition Request Message

lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_request_message = {}

-- Size: Security Definition Request Message
lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_request_message.size =
  lseg_ndfmatching_marketdata_sbe_v1_6.security_req_id.size + 
  lseg_ndfmatching_marketdata_sbe_v1_6.subscription_request_type_subscription_request_type_enum_sec_def.size + 
  lseg_ndfmatching_marketdata_sbe_v1_6.security_request_type.size

-- Display: Security Definition Request Message
lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Definition Request Message
lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Req Id: string8
  index, security_req_id = lseg_ndfmatching_marketdata_sbe_v1_6.security_req_id.dissect(buffer, index, packet, parent)

  -- Subscription Request Type Subscription Request Type Enum Sec Def: subscriptionRequestTypeEnumSecDef
  index, subscription_request_type_subscription_request_type_enum_sec_def = lseg_ndfmatching_marketdata_sbe_v1_6.subscription_request_type_subscription_request_type_enum_sec_def.dissect(buffer, index, packet, parent)

  -- Security Request Type: securityRequestTypeEnum
  index, security_request_type = lseg_ndfmatching_marketdata_sbe_v1_6.security_request_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Security Definition Request Message
lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.security_definition_request_message, buffer(offset, 0))
    local index = lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Finished Sending Message

lseg_ndfmatching_marketdata_sbe_v1_6.finished_sending_message = {}

-- Size: Finished Sending Message
lseg_ndfmatching_marketdata_sbe_v1_6.finished_sending_message.size =
  lseg_ndfmatching_marketdata_sbe_v1_6.message_type.size + 
  lseg_ndfmatching_marketdata_sbe_v1_6.session_id.size + 
  lseg_ndfmatching_marketdata_sbe_v1_6.last_seq_no.size

-- Display: Finished Sending Message
lseg_ndfmatching_marketdata_sbe_v1_6.finished_sending_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Finished Sending Message
lseg_ndfmatching_marketdata_sbe_v1_6.finished_sending_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Type: messageTypeEnum
  index, message_type = lseg_ndfmatching_marketdata_sbe_v1_6.message_type.dissect(buffer, index, packet, parent)

  -- Session Id: string20
  index, session_id = lseg_ndfmatching_marketdata_sbe_v1_6.session_id.dissect(buffer, index, packet, parent)

  -- Last Seq No: seqNo
  index, last_seq_no = lseg_ndfmatching_marketdata_sbe_v1_6.last_seq_no.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Finished Sending Message
lseg_ndfmatching_marketdata_sbe_v1_6.finished_sending_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.finished_sending_message, buffer(offset, 0))
    local index = lseg_ndfmatching_marketdata_sbe_v1_6.finished_sending_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_ndfmatching_marketdata_sbe_v1_6.finished_sending_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_ndfmatching_marketdata_sbe_v1_6.finished_sending_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Context Message

lseg_ndfmatching_marketdata_sbe_v1_6.context_message = {}

-- Size: Context Message
lseg_ndfmatching_marketdata_sbe_v1_6.context_message.size =
  lseg_ndfmatching_marketdata_sbe_v1_6.message_type.size + 
  lseg_ndfmatching_marketdata_sbe_v1_6.session_id.size + 
  lseg_ndfmatching_marketdata_sbe_v1_6.next_seq_no.size

-- Display: Context Message
lseg_ndfmatching_marketdata_sbe_v1_6.context_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Context Message
lseg_ndfmatching_marketdata_sbe_v1_6.context_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Type: messageTypeEnum
  index, message_type = lseg_ndfmatching_marketdata_sbe_v1_6.message_type.dissect(buffer, index, packet, parent)

  -- Session Id: string20
  index, session_id = lseg_ndfmatching_marketdata_sbe_v1_6.session_id.dissect(buffer, index, packet, parent)

  -- Next Seq No: seqNo
  index, next_seq_no = lseg_ndfmatching_marketdata_sbe_v1_6.next_seq_no.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Context Message
lseg_ndfmatching_marketdata_sbe_v1_6.context_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.context_message, buffer(offset, 0))
    local index = lseg_ndfmatching_marketdata_sbe_v1_6.context_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_ndfmatching_marketdata_sbe_v1_6.context_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_ndfmatching_marketdata_sbe_v1_6.context_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Classification: TopicMessage

lseg_ndfmatching_marketdata_sbe_v1_6.classification = {}

-- Size: Classification
lseg_ndfmatching_marketdata_sbe_v1_6.classification.size =
  lseg_ndfmatching_marketdata_sbe_v1_6.md_partition_id.size + 
  lseg_ndfmatching_marketdata_sbe_v1_6.md_instance_id.size

-- Display: Classification
lseg_ndfmatching_marketdata_sbe_v1_6.classification.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Classification
lseg_ndfmatching_marketdata_sbe_v1_6.classification.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Md Partition Id: uint8
  index, md_partition_id = lseg_ndfmatching_marketdata_sbe_v1_6.md_partition_id.dissect(buffer, index, packet, parent)

  -- Md Instance Id: uint8
  index, md_instance_id = lseg_ndfmatching_marketdata_sbe_v1_6.md_instance_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Classification
lseg_ndfmatching_marketdata_sbe_v1_6.classification.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.classification, buffer(offset, 0))
    local index = lseg_ndfmatching_marketdata_sbe_v1_6.classification.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_ndfmatching_marketdata_sbe_v1_6.classification.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_ndfmatching_marketdata_sbe_v1_6.classification.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Topic Message

lseg_ndfmatching_marketdata_sbe_v1_6.topic_message = {}

-- Size: Topic Message
lseg_ndfmatching_marketdata_sbe_v1_6.topic_message.size =
  lseg_ndfmatching_marketdata_sbe_v1_6.message_type.size + 
  lseg_ndfmatching_marketdata_sbe_v1_6.session_id.size + 
  lseg_ndfmatching_marketdata_sbe_v1_6.flow.size + 
  lseg_ndfmatching_marketdata_sbe_v1_6.classification.size

-- Display: Topic Message
lseg_ndfmatching_marketdata_sbe_v1_6.topic_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Topic Message
lseg_ndfmatching_marketdata_sbe_v1_6.topic_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Type: messageTypeEnum
  index, message_type = lseg_ndfmatching_marketdata_sbe_v1_6.message_type.dissect(buffer, index, packet, parent)

  -- Session Id: string20
  index, session_id = lseg_ndfmatching_marketdata_sbe_v1_6.session_id.dissect(buffer, index, packet, parent)

  -- Flow: flowTypeEnum
  index, flow = lseg_ndfmatching_marketdata_sbe_v1_6.flow.dissect(buffer, index, packet, parent)

  -- Classification: Struct of 2 fields
  index, classification = lseg_ndfmatching_marketdata_sbe_v1_6.classification.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Topic Message
lseg_ndfmatching_marketdata_sbe_v1_6.topic_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.topic_message, buffer(offset, 0))
    local index = lseg_ndfmatching_marketdata_sbe_v1_6.topic_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_ndfmatching_marketdata_sbe_v1_6.topic_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_ndfmatching_marketdata_sbe_v1_6.topic_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Heartbeat Message

lseg_ndfmatching_marketdata_sbe_v1_6.heartbeat_message = {}

-- Size: Heartbeat Message
lseg_ndfmatching_marketdata_sbe_v1_6.heartbeat_message.size =
  lseg_ndfmatching_marketdata_sbe_v1_6.message_type.size

-- Display: Heartbeat Message
lseg_ndfmatching_marketdata_sbe_v1_6.heartbeat_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Heartbeat Message
lseg_ndfmatching_marketdata_sbe_v1_6.heartbeat_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Type: messageTypeEnum
  index, message_type = lseg_ndfmatching_marketdata_sbe_v1_6.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Heartbeat Message
lseg_ndfmatching_marketdata_sbe_v1_6.heartbeat_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.heartbeat_message, buffer(offset, 0))
    local index = lseg_ndfmatching_marketdata_sbe_v1_6.heartbeat_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_ndfmatching_marketdata_sbe_v1_6.heartbeat_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_ndfmatching_marketdata_sbe_v1_6.heartbeat_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Reason: Reason data struct

lseg_ndfmatching_marketdata_sbe_v1_6.reason = {}

-- Calculate size of: Reason
lseg_ndfmatching_marketdata_sbe_v1_6.reason.size = function(buffer, offset)
  local index = 0

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.reason_length.size

  local reason_length = buffer(offset + 0, 2):uint()

  if reason_length > 0 then
    -- Parse runtime size of: Reason Data
    index = index + buffer(offset + index - 2, 2):uint()

  end

  return index
end

-- Display: Reason
lseg_ndfmatching_marketdata_sbe_v1_6.reason.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return value
end

-- Dissect Fields: Reason
lseg_ndfmatching_marketdata_sbe_v1_6.reason.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reason Length: uint16
  index, reason_length = lseg_ndfmatching_marketdata_sbe_v1_6.reason_length.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Reason Data
  local reason_data = nil

  local reason_data_exists = reason_length > 0

  if reason_data_exists then

    -- Runtime Size Of: Reason Data
    index, reason_data = lseg_ndfmatching_marketdata_sbe_v1_6.reason_data.dissect(buffer, index, packet, parent, reason_length)
  end

  -- Composite value
  local reason = reason_data

  return index, reason
end

-- Dissect: Reason
lseg_ndfmatching_marketdata_sbe_v1_6.reason.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.reason, buffer(offset, 0))
    local index, value = lseg_ndfmatching_marketdata_sbe_v1_6.reason.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_ndfmatching_marketdata_sbe_v1_6.reason.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_ndfmatching_marketdata_sbe_v1_6.reason.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Terminate Message

lseg_ndfmatching_marketdata_sbe_v1_6.terminate_message = {}

-- Calculate size of: Terminate Message
lseg_ndfmatching_marketdata_sbe_v1_6.terminate_message.size = function(buffer, offset)
  local index = 0

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.message_type.size

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.session_id.size

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.termination_code.size

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.reason.size(buffer, offset + index)

  return index
end

-- Display: Terminate Message
lseg_ndfmatching_marketdata_sbe_v1_6.terminate_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Terminate Message
lseg_ndfmatching_marketdata_sbe_v1_6.terminate_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Type: messageTypeEnum
  index, message_type = lseg_ndfmatching_marketdata_sbe_v1_6.message_type.dissect(buffer, index, packet, parent)

  -- Session Id: string20
  index, session_id = lseg_ndfmatching_marketdata_sbe_v1_6.session_id.dissect(buffer, index, packet, parent)

  -- Termination Code: terminationCodeEnum
  index, termination_code = lseg_ndfmatching_marketdata_sbe_v1_6.termination_code.dissect(buffer, index, packet, parent)

  -- Reason: Struct of 2 fields
  index, reason = lseg_ndfmatching_marketdata_sbe_v1_6.reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Terminate Message
lseg_ndfmatching_marketdata_sbe_v1_6.terminate_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.terminate_message, buffer(offset, 0))
    local index = lseg_ndfmatching_marketdata_sbe_v1_6.terminate_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_ndfmatching_marketdata_sbe_v1_6.terminate_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_ndfmatching_marketdata_sbe_v1_6.terminate_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Session Reject Message

lseg_ndfmatching_marketdata_sbe_v1_6.session_reject_message = {}

-- Calculate size of: Session Reject Message
lseg_ndfmatching_marketdata_sbe_v1_6.session_reject_message.size = function(buffer, offset)
  local index = 0

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.message_type.size

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.session_id.size

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.timestamp.size

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.reject_code.size

  index = index + lseg_ndfmatching_marketdata_sbe_v1_6.reason.size(buffer, offset + index)

  return index
end

-- Display: Session Reject Message
lseg_ndfmatching_marketdata_sbe_v1_6.session_reject_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Session Reject Message
lseg_ndfmatching_marketdata_sbe_v1_6.session_reject_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Type: messageTypeEnum
  index, message_type = lseg_ndfmatching_marketdata_sbe_v1_6.message_type.dissect(buffer, index, packet, parent)

  -- Session Id: string20
  index, session_id = lseg_ndfmatching_marketdata_sbe_v1_6.session_id.dissect(buffer, index, packet, parent)

  -- Timestamp: timestampEncoding
  index, timestamp = lseg_ndfmatching_marketdata_sbe_v1_6.timestamp.dissect(buffer, index, packet, parent)

  -- Reject Code: sessionRejectCodeEnum
  index, reject_code = lseg_ndfmatching_marketdata_sbe_v1_6.reject_code.dissect(buffer, index, packet, parent)

  -- Reason: Struct of 2 fields
  index, reason = lseg_ndfmatching_marketdata_sbe_v1_6.reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Session Reject Message
lseg_ndfmatching_marketdata_sbe_v1_6.session_reject_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.session_reject_message, buffer(offset, 0))
    local index = lseg_ndfmatching_marketdata_sbe_v1_6.session_reject_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_ndfmatching_marketdata_sbe_v1_6.session_reject_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_ndfmatching_marketdata_sbe_v1_6.session_reject_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Establish Message

lseg_ndfmatching_marketdata_sbe_v1_6.establish_message = {}

-- Size: Establish Message
lseg_ndfmatching_marketdata_sbe_v1_6.establish_message.size =
  lseg_ndfmatching_marketdata_sbe_v1_6.message_type.size + 
  lseg_ndfmatching_marketdata_sbe_v1_6.session_id.size + 
  lseg_ndfmatching_marketdata_sbe_v1_6.timestamp.size + 
  lseg_ndfmatching_marketdata_sbe_v1_6.keep_alive_interval.size

-- Display: Establish Message
lseg_ndfmatching_marketdata_sbe_v1_6.establish_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Establish Message
lseg_ndfmatching_marketdata_sbe_v1_6.establish_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Type: messageTypeEnum
  index, message_type = lseg_ndfmatching_marketdata_sbe_v1_6.message_type.dissect(buffer, index, packet, parent)

  -- Session Id: string20
  index, session_id = lseg_ndfmatching_marketdata_sbe_v1_6.session_id.dissect(buffer, index, packet, parent)

  -- Timestamp: timestampEncoding
  index, timestamp = lseg_ndfmatching_marketdata_sbe_v1_6.timestamp.dissect(buffer, index, packet, parent)

  -- Keep Alive Interval: uint32
  index, keep_alive_interval = lseg_ndfmatching_marketdata_sbe_v1_6.keep_alive_interval.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Establish Message
lseg_ndfmatching_marketdata_sbe_v1_6.establish_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.establish_message, buffer(offset, 0))
    local index = lseg_ndfmatching_marketdata_sbe_v1_6.establish_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_ndfmatching_marketdata_sbe_v1_6.establish_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_ndfmatching_marketdata_sbe_v1_6.establish_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Credentials: NegotiateMessage

lseg_ndfmatching_marketdata_sbe_v1_6.credentials = {}

-- Size: Credentials
lseg_ndfmatching_marketdata_sbe_v1_6.credentials.size =
  lseg_ndfmatching_marketdata_sbe_v1_6.user_name.size + 
  lseg_ndfmatching_marketdata_sbe_v1_6.password.size + 
  lseg_ndfmatching_marketdata_sbe_v1_6.new_password.size

-- Display: Credentials
lseg_ndfmatching_marketdata_sbe_v1_6.credentials.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Credentials
lseg_ndfmatching_marketdata_sbe_v1_6.credentials.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- User Name: char
  index, user_name = lseg_ndfmatching_marketdata_sbe_v1_6.user_name.dissect(buffer, index, packet, parent)

  -- Password: char
  index, password = lseg_ndfmatching_marketdata_sbe_v1_6.password.dissect(buffer, index, packet, parent)

  -- New Password: char
  index, new_password = lseg_ndfmatching_marketdata_sbe_v1_6.new_password.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Credentials
lseg_ndfmatching_marketdata_sbe_v1_6.credentials.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.credentials, buffer(offset, 0))
    local index = lseg_ndfmatching_marketdata_sbe_v1_6.credentials.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_ndfmatching_marketdata_sbe_v1_6.credentials.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_ndfmatching_marketdata_sbe_v1_6.credentials.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Negotiate Message

lseg_ndfmatching_marketdata_sbe_v1_6.negotiate_message = {}

-- Size: Negotiate Message
lseg_ndfmatching_marketdata_sbe_v1_6.negotiate_message.size =
  lseg_ndfmatching_marketdata_sbe_v1_6.message_type.size + 
  lseg_ndfmatching_marketdata_sbe_v1_6.session_id.size + 
  lseg_ndfmatching_marketdata_sbe_v1_6.timestamp.size + 
  lseg_ndfmatching_marketdata_sbe_v1_6.flow.size + 
  lseg_ndfmatching_marketdata_sbe_v1_6.credentials.size

-- Display: Negotiate Message
lseg_ndfmatching_marketdata_sbe_v1_6.negotiate_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Negotiate Message
lseg_ndfmatching_marketdata_sbe_v1_6.negotiate_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Type: messageTypeEnum
  index, message_type = lseg_ndfmatching_marketdata_sbe_v1_6.message_type.dissect(buffer, index, packet, parent)

  -- Session Id: string20
  index, session_id = lseg_ndfmatching_marketdata_sbe_v1_6.session_id.dissect(buffer, index, packet, parent)

  -- Timestamp: timestampEncoding
  index, timestamp = lseg_ndfmatching_marketdata_sbe_v1_6.timestamp.dissect(buffer, index, packet, parent)

  -- Flow: flowTypeEnum
  index, flow = lseg_ndfmatching_marketdata_sbe_v1_6.flow.dissect(buffer, index, packet, parent)

  -- Credentials: Struct of 3 fields
  index, credentials = lseg_ndfmatching_marketdata_sbe_v1_6.credentials.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Negotiate Message
lseg_ndfmatching_marketdata_sbe_v1_6.negotiate_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.negotiate_message, buffer(offset, 0))
    local index = lseg_ndfmatching_marketdata_sbe_v1_6.negotiate_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_ndfmatching_marketdata_sbe_v1_6.negotiate_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_ndfmatching_marketdata_sbe_v1_6.negotiate_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Sbe message body

lseg_ndfmatching_marketdata_sbe_v1_6.payload = {}

-- Dispatch: Payload
lseg_ndfmatching_marketdata_sbe_v1_6.payload.dispatch = {
  [500] = lseg_ndfmatching_marketdata_sbe_v1_6.negotiate_message.dissect,
  [501] = lseg_ndfmatching_marketdata_sbe_v1_6.establish_message.dissect,
  [502] = lseg_ndfmatching_marketdata_sbe_v1_6.session_reject_message.dissect,
  [503] = lseg_ndfmatching_marketdata_sbe_v1_6.terminate_message.dissect,
  [504] = lseg_ndfmatching_marketdata_sbe_v1_6.heartbeat_message.dissect,
  [510] = lseg_ndfmatching_marketdata_sbe_v1_6.topic_message.dissect,
  [511] = lseg_ndfmatching_marketdata_sbe_v1_6.context_message.dissect,
  [512] = lseg_ndfmatching_marketdata_sbe_v1_6.finished_sending_message.dissect,
  [2] = lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_request_message.dissect,
  [3] = lseg_ndfmatching_marketdata_sbe_v1_6.market_data_request_message.dissect,
  [6] = lseg_ndfmatching_marketdata_sbe_v1_6.market_data_request_rejection_message.dissect,
  [7] = lseg_ndfmatching_marketdata_sbe_v1_6.security_definition_message.dissect,
  [8] = lseg_ndfmatching_marketdata_sbe_v1_6.market_data_snapshot_full_refresh_message.dissect,
  [9] = lseg_ndfmatching_marketdata_sbe_v1_6.market_data_incremental_refresh_message.dissect,
  [10] = lseg_ndfmatching_marketdata_sbe_v1_6.security_status_message.dissect,
  [11] = lseg_ndfmatching_marketdata_sbe_v1_6.end_of_conflation_message.dissect,
  [12] = lseg_ndfmatching_marketdata_sbe_v1_6.encrypted_wrap_message.dissect,
}

-- Dissect: Payload
lseg_ndfmatching_marketdata_sbe_v1_6.payload.dissect = function(buffer, offset, packet, parent, template_id)
  local dissect = lseg_ndfmatching_marketdata_sbe_v1_6.payload.dispatch[template_id]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Sbe Header: Simple Binary Encoding Header

lseg_ndfmatching_marketdata_sbe_v1_6.sbe_header = {}

-- Size: Sbe Header
lseg_ndfmatching_marketdata_sbe_v1_6.sbe_header.size =
  lseg_ndfmatching_marketdata_sbe_v1_6.block_length.size + 
  lseg_ndfmatching_marketdata_sbe_v1_6.template_id.size + 
  lseg_ndfmatching_marketdata_sbe_v1_6.schema_id.size + 
  lseg_ndfmatching_marketdata_sbe_v1_6.version.size + 
  lseg_ndfmatching_marketdata_sbe_v1_6.num_groups.size + 
  lseg_ndfmatching_marketdata_sbe_v1_6.num_var_data_fields.size

-- Display: Sbe Header
lseg_ndfmatching_marketdata_sbe_v1_6.sbe_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sbe Header
lseg_ndfmatching_marketdata_sbe_v1_6.sbe_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Block Length: uint16
  index, block_length = lseg_ndfmatching_marketdata_sbe_v1_6.block_length.dissect(buffer, index, packet, parent)

  -- Template Id: uint16
  index, template_id = lseg_ndfmatching_marketdata_sbe_v1_6.template_id.dissect(buffer, index, packet, parent)

  -- Schema Id: uint16
  index, schema_id = lseg_ndfmatching_marketdata_sbe_v1_6.schema_id.dissect(buffer, index, packet, parent)

  -- Version: uint16
  index, version = lseg_ndfmatching_marketdata_sbe_v1_6.version.dissect(buffer, index, packet, parent)

  -- Num Groups: uint16
  index, num_groups = lseg_ndfmatching_marketdata_sbe_v1_6.num_groups.dissect(buffer, index, packet, parent)

  -- Num Var Data Fields: uint16
  index, num_var_data_fields = lseg_ndfmatching_marketdata_sbe_v1_6.num_var_data_fields.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Sbe Header
lseg_ndfmatching_marketdata_sbe_v1_6.sbe_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.sbe_header, buffer(offset, 0))
    local index = lseg_ndfmatching_marketdata_sbe_v1_6.sbe_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_ndfmatching_marketdata_sbe_v1_6.sbe_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_ndfmatching_marketdata_sbe_v1_6.sbe_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Sof Header: Simple Open Framing Header

lseg_ndfmatching_marketdata_sbe_v1_6.sof_header = {}

-- Size: Sof Header
lseg_ndfmatching_marketdata_sbe_v1_6.sof_header.size =
  lseg_ndfmatching_marketdata_sbe_v1_6.message_length.size + 
  lseg_ndfmatching_marketdata_sbe_v1_6.encoding_type.size

-- Display: Sof Header
lseg_ndfmatching_marketdata_sbe_v1_6.sof_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sof Header
lseg_ndfmatching_marketdata_sbe_v1_6.sof_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Length: uint32
  index, message_length = lseg_ndfmatching_marketdata_sbe_v1_6.message_length.dissect(buffer, index, packet, parent)

  -- Encoding Type: uint16
  index, encoding_type = lseg_ndfmatching_marketdata_sbe_v1_6.encoding_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Sof Header
lseg_ndfmatching_marketdata_sbe_v1_6.sof_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.sof_header, buffer(offset, 0))
    local index = lseg_ndfmatching_marketdata_sbe_v1_6.sof_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_ndfmatching_marketdata_sbe_v1_6.sof_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_ndfmatching_marketdata_sbe_v1_6.sof_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message: One Simple Open Framing Header framed Sbe message

lseg_ndfmatching_marketdata_sbe_v1_6.message = {}

-- Display: Message
lseg_ndfmatching_marketdata_sbe_v1_6.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
lseg_ndfmatching_marketdata_sbe_v1_6.message.fields = function(buffer, offset, packet, parent, size_of_message)
  local index = offset

  -- Sof Header: Struct of 2 fields
  index, sof_header = lseg_ndfmatching_marketdata_sbe_v1_6.sof_header.dissect(buffer, index, packet, parent)

  -- Sbe Header: Struct of 6 fields
  index, sbe_header = lseg_ndfmatching_marketdata_sbe_v1_6.sbe_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Template Id
  local template_id = buffer(index - 10, 2):uint()

  -- Payload: Runtime Type with 17 branches
  index = lseg_ndfmatching_marketdata_sbe_v1_6.payload.dissect(buffer, index, packet, parent, template_id)

  return index
end

-- Dissect: Message
lseg_ndfmatching_marketdata_sbe_v1_6.message.dissect = function(buffer, offset, packet, parent, size_of_message)
  local index = offset + size_of_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.fields.message, buffer(offset, 0))
    local decoded, failure = pcall(lseg_ndfmatching_marketdata_sbe_v1_6.message.fields, bounded, offset, packet, parent, size_of_message)
    if not decoded then
      undecoded(failure, parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_lseg_ndfmatching_marketdata_sbe_v1_6.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end
    tree.set_len(parent, size_of_message)
    local display = lseg_ndfmatching_marketdata_sbe_v1_6.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(lseg_ndfmatching_marketdata_sbe_v1_6.message.fields, bounded, offset, packet, parent, size_of_message)
    if not decoded then
      undecoded(failure, parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_lseg_ndfmatching_marketdata_sbe_v1_6.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end

    return index
  end
end

-- ***********************************************************************
-- Packet: Lseg NDF Matching Sbe Udp Packet

lseg_ndfmatching_marketdata_sbe_v1_6.packet = {}

-- Verify required size of Udp packet
lseg_ndfmatching_marketdata_sbe_v1_6.packet.requiredsize = function(buffer)
  return buffer:len() >= lseg_ndfmatching_marketdata_sbe_v1_6.sof_header.size + lseg_ndfmatching_marketdata_sbe_v1_6.sbe_header.size
end

-- Dissect Packet
lseg_ndfmatching_marketdata_sbe_v1_6.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Message
  local end_of_payload = buffer:len()

  -- Message: Struct of 3 fields
  local message_index = 0
  while index < end_of_payload do
    message_index = message_index + 1
    local start_of_entry = index

    -- Stop where the payload ends inside the next size
    if index + 4 > end_of_payload then
      parent:add_proto_expert_info(omi_lseg_ndfmatching_marketdata_sbe_v1_6.experts.undecoded, "Message Length runs past the end of the payload")
      break
    end

    -- Dependency element: Message Length
    local message_length = buffer(index, 4):uint()

    -- Stop where the size cannot hold what it is read from
    if message_length < 6 then
      parent:add_proto_expert_info(omi_lseg_ndfmatching_marketdata_sbe_v1_6.experts.message_length_too_small, "Message of "..message_length.." bytes ends inside its Sof Header")
      break
    end

    -- Runtime Size Of: Message
    index, message = lseg_ndfmatching_marketdata_sbe_v1_6.message.dissect(buffer, index, packet, parent, message_length)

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
function omi_lseg_ndfmatching_marketdata_sbe_v1_6.init()
end

-- Dissector for Lseg NdfMatching MarketData Sbe 1.6
function omi_lseg_ndfmatching_marketdata_sbe_v1_6.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_lseg_ndfmatching_marketdata_sbe_v1_6.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_lseg_ndfmatching_marketdata_sbe_v1_6, buffer(), omi_lseg_ndfmatching_marketdata_sbe_v1_6.description, "("..buffer:len().." Bytes)")
  return lseg_ndfmatching_marketdata_sbe_v1_6.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Packet: would its message dispatch accept this frame?
lseg_ndfmatching_marketdata_sbe_v1_6.packet.fingerprint = function(buffer)
  if buffer:len() < 10 then
    return false
  end

  local template_id = buffer(8, 2):uint()

  -- Negotiate Message
  if template_id == 500 then
    return true
  end

  -- Establish Message
  if template_id == 501 then
    return true
  end

  -- Session Reject Message
  if template_id == 502 then
    return true
  end

  -- Terminate Message
  if template_id == 503 then
    return true
  end

  -- Heartbeat Message
  if template_id == 504 then
    return true
  end

  -- Topic Message
  if template_id == 510 then
    return true
  end

  -- Context Message
  if template_id == 511 then
    return true
  end

  -- Finished Sending Message
  if template_id == 512 then
    return true
  end

  -- Security Definition Request Message
  if template_id == 2 then
    return true
  end

  -- Market Data Request Message
  if template_id == 3 then
    return true
  end

  -- Market Data Request Rejection Message
  if template_id == 6 then
    return true
  end

  -- Security Definition Message
  if template_id == 7 then
    return true
  end

  -- Market Data Snapshot Full Refresh Message
  if template_id == 8 then
    return true
  end

  -- Market Data Incremental Refresh Message
  if template_id == 9 then
    return true
  end

  -- Security Status Message
  if template_id == 10 then
    return true
  end

  -- End Of Conflation Message
  if template_id == 11 then
    return true
  end

  -- Encrypted Wrap Message
  if template_id == 12 then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Verify Schema Id Field
lseg_ndfmatching_marketdata_sbe_v1_6.schema_id.verify = function(buffer)
  -- Too short to carry the field: not this protocol
  if buffer:len() < 10 + 2 then
    return false
  end

  -- Attempt to read field
  local value = buffer(10, 2):uint()

  if value == 101 then
    return true
  end

  return false
end

-- Verify Version Field
lseg_ndfmatching_marketdata_sbe_v1_6.version.verify = function(buffer)
  -- Too short to carry the field: not this protocol
  if buffer:len() < 12 + 2 then
    return false
  end

  -- Attempt to read field
  local value = buffer(12, 2):uint()

  if value == 52 then
    return true
  end

  return false
end

-- Dissector Heuristic for Lseg NdfMatching MarketData Sbe 1.6 (Udp)
local function omi_lseg_ndfmatching_marketdata_sbe_v1_6_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not lseg_ndfmatching_marketdata_sbe_v1_6.packet.requiredsize(buffer) then return false end

  -- Verify Schema Id
  if not lseg_ndfmatching_marketdata_sbe_v1_6.schema_id.verify(buffer) then return false end

  -- Verify Version
  if not lseg_ndfmatching_marketdata_sbe_v1_6.version.verify(buffer) then return false end

  -- Verify the frame matches this udp packet message dispatch
  if not lseg_ndfmatching_marketdata_sbe_v1_6.packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_lseg_ndfmatching_marketdata_sbe_v1_6
  omi_lseg_ndfmatching_marketdata_sbe_v1_6.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Lseg NdfMatching MarketData Sbe 1.6
omi_lseg_ndfmatching_marketdata_sbe_v1_6:register_heuristic("udp", omi_lseg_ndfmatching_marketdata_sbe_v1_6_udp_heuristic)

-- Register Lseg NdfMatching MarketData Sbe 1.6 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_lseg_ndfmatching_marketdata_sbe_v1_6)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: London Stock Exchange
--   Version: 1.6
--   Date: Wednesday, February 5, 2025
--   Specification: LSEG-NDF-Matching-Market-Data-API-Spec-v1.6.pdf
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
