<?xml version='1.0' encoding='UTF-8'?>
<Library LVVersion="20008000">
	<Property Name="NI.Lib.Description" Type="Str">Handler Framework: a simple QMH-based framework with a sprinkle of OOP, for small to medium LabVIEW applications.

Split the application into loosely coupled handlers. Each handler is a queued message handler with standard startup, shutdown, error handling and reporting.

Contents:
- Handler class: the base class every handler inherits from.
- Handler Manager (MGR Core class): the registry of handlers, used for lookup and graceful shutdown.
- STD Message Engine (STD Core class): application-wide STDOUT and STDERR messages.
- CmdQueue VIs: each handler's command queue.
- App Initialize and App Shutdown.

Tag Engine is recommended as each handler's public API.

Error codes:
538000 - handler not found
538001 - timed out waiting for handlers to stop
538003 - a handler with that name is already registered
538005 - unknown command (raised by the Process and UI templates)</Property>
	<Property Name="NI.Lib.Icon" Type="Bin">)!#!!!!!!!)!"1!&amp;!!!-!%!!!@````]!!!!"!!%!!!(]!!!*Q(C=\&gt;7R=2MR%!81N=?"5X&lt;A91P&lt;!FNA#^M#5Y6M96NA"R[WM#WQ"&lt;9A0ZYR'E?G!WPM1$AN&gt;@S(!ZZQG&amp;0%VLZ'@)H8:_X\&lt;^P(^7@8H\4Y;"`NX\;8JZPUX@@MJXC]C.3I6K5S(F/^DHTE)R`ZS%@?]J;XP/5N&lt;XH*3V\SEJ?]Z#F0?=J4HP+5&lt;Y=]Z#%0/&gt;+9@%QU"BU$D-YI-4[':XC':XB]D?%:HO%:HO(2*9:H?):H?)&lt;(&lt;4%]QT-]QT-]BNIEMRVSHO%R@$20]T20]T30+;.Z'K".VA:OAW"%O^B/GK&gt;ZGM&gt;J.%`T.%`T.)`,U4T.UTT.UTROW6;F.]XDE0-9*IKH?)KH?)L(U&amp;%]R6-]R6-]JIPC+:[#+"/7Q2'CX&amp;1[F#`&amp;5TR_2@%54`%54`'YN$WBWF&lt;GI8E==J\E3:\E3:\E-51E4`)E4`)EDW%D?:)H?:)H?5Q6S:-]S:-A;6,42RIMX:A[J3"Z`'S\*&lt;?HV*MENS.C&lt;&gt;Z9GT,7:IOVC7*NDFA00&gt;&lt;$D0719CV_L%7.N6CR&amp;C(7(R=,(1M4;Z*9.T][RNXH46X62:X632X61?X6\H(L8_ZYP^`D&gt;LP&amp;^8K.S_53Z`-Z4K&gt;4()`(/"Q/M&gt;`P9\@&lt;P&lt;U'PDH?8AA`XUMPTP_EXOF`[8`Q&lt;IT0]?OYVOA(5/(_Z!!!!!!</Property>
	<Property Name="NI.Lib.SourceVersion" Type="Int">536903680</Property>
	<Property Name="NI.Lib.Version" Type="Str">1.0.0.0</Property>
	<Property Name="NI.LV.All.SourceOnly" Type="Bool">true</Property>
	<Property Name="NI.SortType" Type="Int">3</Property>
	<Item Name="CmdQueue" Type="Folder">
		<Item Name="Create CmdQueue.vi" Type="VI" URL="../CmdQueue/Create CmdQueue.vi"/>
		<Item Name="Enqueue Multiple.vi" Type="VI" URL="../CmdQueue/Enqueue Multiple.vi"/>
		<Item Name="Enqueue Single.vi" Type="VI" URL="../CmdQueue/Enqueue Single.vi"/>
		<Item Name="Enqueue.vi" Type="VI" URL="../CmdQueue/Enqueue.vi"/>
		<Item Name="Dequeue.vi" Type="VI" URL="../CmdQueue/Dequeue.vi"/>
		<Item Name="Destroy CmdQueue.vi" Type="VI" URL="../CmdQueue/Destroy CmdQueue.vi"/>
	</Item>
	<Item Name="Handler Manager" Type="Folder">
		<Item Name="MGR Core.lvclass" Type="LVClass" URL="../Manager/MGR Core.lvclass"/>
	</Item>
	<Item Name="STD Msg" Type="Folder">
		<Item Name="Types" Type="Folder">
			<Item Name="STDERR Message Cluster.ctl" Type="VI" URL="../STDMsg/STDERR Message Cluster.ctl"/>
			<Item Name="STDOUT Message Cluster.ctl" Type="VI" URL="../STDMsg/STDOUT Message Cluster.ctl"/>
		</Item>
		<Item Name="STD Core.lvclass" Type="LVClass" URL="../STDMsg/STD Core.lvclass"/>
	</Item>
	<Item Name="Handler.lvclass" Type="LVClass" URL="../Handler/Handler.lvclass"/>
	<Item Name="App Initialize.vi" Type="VI" URL="../App Initialize.vi"/>
	<Item Name="App Shutdown.vi" Type="VI" URL="../App Shutdown.vi"/>
</Library>
