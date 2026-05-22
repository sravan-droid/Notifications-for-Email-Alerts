<!DOCTYPE html>
<%@ Register TagPrefix="DM" Namespace="LibraryDM"%>
<%@ Register TagPrefix="DM" TagName="Top" Src="~/Development/Local/bHTMLTop.ascx" %>
<script runat="server">
Dim DefaultCount, ShowVisits, ShowQuotes
Dim ServiceChk,PackageChk  AS Integer
Dim SPS_GOLIVE_DATE_Value3
Dim dr as System.Data.OleDb.OleDbDataReader
Dim CustomStageDashboardURL,SPS_ProspectsModule
Dim HasPaymentGateWayModule As Boolean
Public Sub page_load()
  DMUser.CheckIn()
    HasPaymentGateWayModule = DMUser.SwitchInfo("SPS_PmtGateway_Licensing","ISNULL(Value1,'')") <> "" And  DMUser.SwitchInfo("SPS_PmtGateway_Licensing","ISNULL(Value2,'')") <> ""
	DefaultCount = "" & Sql.ReadField("Select COUNT(ID) From TransactionTypes Where (SystemName = 'SelectionSheet' OR SystemName = 'SampleOrder' OR SystemName = 'Quote' OR SystemName = 'Hold' OR SystemName = 'SaleTicket' ) AND Type='PreSale' AND ISNULL(Active,'') = 'on'")
	ShowVisits = Cdbl("0" & Sql.ReadField("Select Top 1 COUNT(ID) From TransactionTypes where SystemName = 'SelectionSheet' AND Type = 'Presale' AND Active = 'on'"))
    ShowQuotes = Cdbl("0" & Sql.ReadField("Select COUNT(ID) From TransactionTypes where SystemName = 'Quote' AND Type = 'Presale' AND Active = 'on'"))
	'Added this line to have a stage dashboard per customer - Rameez 6/21/2021
	CustomStageDashboardURL = Sql.ReadField("SELECT ISNULL(URL,'') As URL From PrintsandReports Where Module = 'Presale' AND SubModule = 'StageDashboard' AND IsCustom = 'on'")
	SPS_GOLIVE_DATE_Value3 = DMUser.SwitchInfo("SPS_GOLIVE_DATE","Value3")	
	SPS_ProspectsModule = "" & DMUser.SwitchInfo("SPS_ProspectsModule","Value1")
	If ""& SPS_GOLIVE_DATE_Value3 = "True" Then
        dr = Sql.Read("Select ID, PluralLabel AS Value4, Systemname AS Value1, CASE WHEN Systemname = 'SelectionSheet' Then 'cOpportunity.aspx?tab=1&add=SelectionSheet' ELSE CASE WHEN Systemname = 'SampleOrder' Then 'cOpportunity.aspx?tab=1&add=SampleOrder' ELSE CASE WHEN Systemname = 'Quote' Then 'cOpportunity.aspx?tab=1&add=Quote' ELSE CASE WHEN Systemname = 'Hold' Then 'cOpportunity.aspx?tab=1&add=Hold' ELSE '' END END END END AS AddLink, CASE WHEN Systemname = 'SelectionSheet' Then 'listOpportunities.aspx?tab=2&ListStartDate="& DM.GetMonthDate(1,"Start") &"&ListEndDate="& DM.GetMonthDate(0,"End") &"' ELSE CASE WHEN Systemname = 'SampleOrder' Then 'listOpportunities.aspx?tab=3&ListStartDate="& DM.GetMonthDate(1,"Start") &"&ListEndDate="& DM.GetMonthDate(0,"End") &"' ELSE CASE WHEN Systemname = 'Quote' Then 'listOpportunities.aspx?tab=4&ListStartDate="& DM.GetMonthDate(1,"Start") &"&ListEndDate="& DM.GetMonthDate(0,"End") &"' ELSE CASE WHEN Systemname = 'Hold' Then 'listOpportunities.aspx?tab=5&ListStartDate="& DM.GetMonthDate(1,"Start") &"&ListEndDate="& DM.GetMonthDate(0,"End") &"' ELSE '' END END END END AS listLink FROM TransactionTypes WHERE (SystemName = 'SelectionSheet' OR SystemName = 'SampleOrder' OR SystemName = 'Quote' OR SystemName = 'Hold' OR SystemName = 'SaleTicket' ) AND Type='PreSale' AND ISNULL(Active,'') = 'on' Order By Sequence")
	Else
		dr = Sql.Read("Select ID, PluralLabel AS Value4, Systemname AS Value1, CASE WHEN Systemname = 'SelectionSheet' Then 'cOpportunity.aspx?tab=1&add=SelectionSheet' ELSE CASE WHEN Systemname = 'SampleOrder' Then 'cOpportunity.aspx?tab=1&add=SampleOrder' ELSE CASE WHEN Systemname = 'Quote' Then 'cOpportunity.aspx?tab=1&add=Quote' ELSE CASE WHEN Systemname = 'Hold' Then 'cOpportunity.aspx?tab=1&add=Hold' ELSE '' END END END END AS AddLink, CASE WHEN Systemname = 'SelectionSheet' Then 'listOpportunities.aspx?tab=2' ELSE CASE WHEN Systemname = 'SampleOrder' Then 'listOpportunities.aspx?tab=3' ELSE CASE WHEN Systemname = 'Quote' Then 'listOpportunities.aspx?tab=4' ELSE CASE WHEN Systemname = 'Hold' Then 'listOpportunities.aspx?tab=5' ELSE '' END END END END AS listLink FROM TransactionTypes WHERE (SystemName = 'SelectionSheet' OR SystemName = 'SampleOrder' OR SystemName = 'Quote' OR SystemName = 'Hold' OR SystemName = 'SaleTicket' ) AND Type='PreSale' AND ISNULL(Active,'') = 'on' Order By Sequence")
	End If
	ServiceChk = Cdbl("0"& Sql.ReadField("SELECT IsNull(ID,0) As ID FROM SystemOptions Where Name='ItemOptions' AND ISNULL(Value2,'') = 'on' AND Value1 in ('Services')"))
	PackageChk = Cdbl("0"& Sql.ReadField("SELECT IsNull(ID,0) As ID FROM SystemOptions Where Name='ItemOptions' AND ISNULL(Value2,'') = 'on' AND Value1 in ('Packages')"))
End Sub
</script>
<div style='width:1100px; height:100%; background-color:white;'>
<DM:Top runat=server id="top" Title="SPS - Pre-Sales Home"/>
<div style='width:100%;'>	
<div class="row ">
<div class="col-sps-24">

	<!--<div style='width:100%;'>-->
		<div class="row "><!--1st row home Screen Title-->
			<div class="col-sps-24 HomeScreenTitle">
				<h3 class='HSB'>Pre-Sales <span class='HSG'>HOME</span></h3>
			</div>
		</div>
		<div class="row clearfix"><!-- 2nd row shapes-->
				<div class="col-sps-4" id="PresalesAssociates">
					<div class='ShapeStandard'>
						<a href='<%=IIF(DM.Permit("Associate_Master", 1),"listAssociates.aspx?tab=0" ,"#")%>'><div class='ShapeTop Associates'></div></a>
						<a href='<%=IIF(DM.Permit("Associate_Master", 2),"cAssociate.aspx?tab=1" , "#")%>'><div class='AddBtn-Standard '></div>
						<a href='<%=IIF(DM.Permit("Associate_Master", 1),"listAssociates.aspx?tab=0" , "#")%>'><div class='Btn-Standard'><p>Associates</p></div></a>
					</div>
				</div>
				<%If SPS_ProspectsModule = "True" THEN%>
				<div class="col-sps-4 col-sps-offset-2">
					<div class='ShapeStandard'>
						<a href='listProspects.aspx'><div class='ShapeTop Prospects'></div></a>
						<a href='listProspects.aspx?act=add'><div class='AddBtn-Standard '></div></a>
						<a href='listProspects.aspx'><div class='Btn-Standard'><p>Prospects</p></div></a>
					</div>
				</div>
				<%END IF%>
				<div class="<%= IIF(SPS_ProspectsModule = "True", "col-sps-4 col-sps-offset-0","col-sps-9 col-sps-offset-1")%>">
					<div class='ShapeStandard'>
						<a href='<%=IIF(DM.Permit("Customer_Master", 1), "listCustomers.aspx?tab=0", "#")%>'><div class='ShapeTop Customers'></div></a>
						<a href='<%=IIF(DM.Permit("Customer_Master", 2), "cCustomer.aspx?tab=1", "#")%>'><div class='AddBtn-StandardSQ'></div></a>
						<a href='<%=IIF(DM.Permit("Customer_Master", 1), "listCustomers.aspx?tab=0", "#")%>'><div class='Btn-StandardSQ'><p>Customers</p></div></a>
						<a href="listContacts.aspx"><div class="Btn-Full"><p>Contacts</p></div></a>
					</div>
				</div>
			</div>
			<div class="row clearfix"><!-- 3rd row arrows only-->
				<div class="col-sps-9 col-sps-offset-5">
					<div class="ArrowDown"></div>
				</div>
			</div>
			<div class="row clearfix"><!-- 4th row Shapes-->
				<div class="col-sps-4" id="PresalesItemMaster">
					<div class='ShapeStandard'>
						<a href='vProductHome.aspx'><div class='ShapeTop Catalog'></div></a>
						<a href='cItem.aspx?tab=1'><div class='AddBtn-StandardSQ '></div></a>
						<a href='listItems.aspx'><div class='Btn-StandardSQ'><p>Products</p></div></a>
						<% If ServiceChk > 0 Then %>
						<a href='cServiceTypes.aspx?tab=1'><div class='<%= IIF (PackageChk = 0, "AddBtn-Standard", "AddBtn-StandardSQ") %>'></div></a>
						<a href='listServices.aspx'><div class='<%= IIF (PackageChk = 0, "Btn-Standard", "Btn-StandardSQ") %> '><p>Services</p></div></a>
						<% End If %>
						<% If PackageChk > 0 Then %>
						<a href='listPackages.aspx?tab=5'><div class='AddBtn-Standard'></div></a>
						<a href='listPackages.aspx?tab=5'><div class='Btn-Standard'><p>Packages</p></div></a>
						<% End If %>
					</div>
				</div>
				<div class="col-sps-1">
					<div class="ArrowRight"></div>
				</div>
				<% If DefaultCount = 5 Then%>
				<div class="col-sps-9">
					<div class='ShapeXLarge Focus'>
						<a href="listOpportunities.aspx?tab=0&ListStartDate=<%= ""& DM.GetMonthDate(1,"Start") %>&ListEndDate=<%= ""& DM.GetMonthDate(0,"End") %>"><div class="ShapeLeft OpportunitiesSmall"><div class="ShapeLink" style="padding-top: 203px;font-size: 14px;font-weight: 400;color: #2171ae;font-family: roboto;"><%= DMUser.Labels("Opportunity") %></div></div></a>
						<% dr.Read() %>
						<div class='BtnSet-5'>
							<a href='<%= dr("addLink") %>'><div class='AddBtn-R'></div></a>
							<a href='<%= dr("listLink") %>'><div class='RBtn-5Top'><p><%=  dr("Value4")%></p></div></a>
						</div>
						<% dr.Read() %>
						<div class='BtnSet-5'>
							<a href='<%= dr("addLink") %>'><div class='AddBtn-R'></div></a>
							<a href='<%= dr("listLink") %>'><div class='RBtn-5'><p><%=  dr("Value4")%></p></div></a>
						</div>
						<% dr.Read() %>
						<div class='BtnSet-5'>
							<a href='<%= dr("addLink") %>'><div class='AddBtn-R'></div></a>
							<a href='<%= dr("listLink") %>'><div class='RBtn-5'><p><%=  dr("Value4")%></p></div></a>
						</div>
						<% dr.Read() %>
						<div class='BtnSet-5'>
							<a href='<%= dr("addLink") %>'><div class='AddBtn-R'></div></a>
							<a href='<%= dr("listLink") %>'><div class='RBtn-5'><p><%=  dr("Value4")%></p></div></a>
						</div>
						<% dr.Read() %>
						<div class='BtnSet-5'>
							<a href='<%= dr("addLink") %>'><div class='AddBtn-BR'></div></a>
							<a href='<%= dr("listLink") %>'><div class='RBtn-5Bottom'><p><%=  dr("Value4")%></p></div></a>
						</div>
                            <a href='cOpportunity.aspx?tab=1'><div class='AddBtn-BL CreateOpp' ></div></a>
					</div>
				</div>
				<% End If %>
				<% If DefaultCount = 4 Then%>
				<div class="col-sps-9">
					<% If ""& SPS_GOLIVE_DATE_Value3 = "True" Then %>
						<div class='ShapeXLarge Focus'>
							<a href="listOpportunities.aspx?ListStartDate=<%= ""& DM.GetMonthDate(1,"Start") %>&ListEndDate=<%= ""& DM.GetMonthDate(0,"End") %>"><div class="ShapeLeft OpportunitiesSmall"><div class="ShapeLink" style="padding-top: 203px;font-size: 14px;font-weight: 400;color: #2171ae;font-family: roboto;"><%= DMUser.Labels("Opportunity") %></div></div></a>
							<% dr.Read() %>
							<div class='BtnSet-4'>
								<a href='<%= dr("addLink") %>'><div class='AddBtn-R'></div></a>
								<a href='<%= dr("listLink") %>'><div class='RBtn-4Top'><p><%=  dr("Value4")%></p></div></a>
							</div>
							<% dr.Read() %>
							<div class='BtnSet-4'>
								<a href='<%= dr("addLink") %>'><div class='AddBtn-R'></div></a>
								<a href='<%= dr("listLink") %>'><div class='RBtn-4'><p><%=  dr("Value4")%></p></div></a>
							</div>
							<% dr.Read() %>
							<div class='BtnSet-4'>
								<a href='<%= dr("addLink") %>'><div class='AddBtn-R'></div></a>
								<a href='<%= dr("listLink") %>'><div class='RBtn-4'><p><%=  dr("Value4")%></p></div></a>
							</div>
							<% dr.Read() %>
							<div class='BtnSet-4'>
								<%If DM.Permit("Trans_Hold",3) Then %><a href='cOpportunity.aspx?tab=1&add=Hold'><div class='AddBtn-BR'></div></a><%End If%>
								<a href='<%= dr("listLink") %>'><div class='RBtn-4Bottom'><p><%=  dr("Value4")%></p></div></a>
							</div>
                                <a href='cOpportunity.aspx?tab=1'><div class='AddBtn-BL CreateOpp'></div></a>
						</div>
					<%Else%>
						<div class='ShapeXLarge Focus'>
						<a href="listOpportunities.aspx?tab=0&ListStartDate=<%= ""& DM.GetMonthDate(1,"Start") %>&ListEndDate=<%= ""& DM.GetMonthDate(0,"End") %>"><div class="ShapeLeft OpportunitiesSmall"><div class="ShapeLink" style="padding-top: 203px;font-size: 14px;font-weight: 400;color: #2171ae;font-family: roboto;"><%= DMUser.Labels("Opportunity") %></div></div></a>
						
						<% dr.Read() %>
						<div class='BtnSet-4'>
							<a href='<%= dr("addLink") %>'><div class='AddBtn-R'></div></a>
							<a href='<%= dr("listLink") %>'><div class='RBtn-4Top'><p><%=  dr("Value4")%></p></div></a>
						</div>
						<% dr.Read() %>
						<div class='BtnSet-4'>
							<a href='<%= dr("addLink") %>'><div class='AddBtn-R'></div></a>
							<a href='<%= dr("listLink") %>'><div class='RBtn-4'><p><%=  dr("Value4")%></p></div></a>
						</div>
						<% dr.Read() %>
						<div class='BtnSet-4'>
							<a href='<%= dr("addLink") %>'><div class='AddBtn-R'></div></a>
							<a href='<%= dr("listLink") %>'><div class='RBtn-4'><p><%=  dr("Value4")%></p></div></a>
						</div>
						<% dr.Read() %>
						<div class='BtnSet-4'>
							<%If DM.Permit("Trans_Hold",3) Then %><a href='cOpportunity.aspx?tab=1&add=Hold'><div class='AddBtn-BR'></div></a>
							<a href='<%= dr("listLink") %>'><div class='RBtn-4Bottom' ><p><%=  dr("Value4")%></p></div></a>
							<%Else%>
							<a href='<%= dr("listLink") %>'><div class='RBtn-4Bottom' style='width:100%'><p><%=  dr("Value4")%></p></div></a>
							<%End If%>
						</div>
                            <a href='cOpportunity.aspx?tab=1'><div class='AddBtn-BL CreateOpp'></div></a>
					</div>
					<%End IF%>
				</div>
				<% End If %>
				<% If DefaultCount = 3 Then%>
				<div class="col-sps-9">
					<div class='ShapeXLarge Focus'>
						<a href="listOpportunities.aspx?tab=0&ListStartDate=<%= ""& DM.GetMonthDate(1,"Start") %>&ListEndDate=<%= ""& DM.GetMonthDate(0,"End") %>"><div class="ShapeLeft OpportunitiesSmall"><div class="ShapeLink" style="padding-top: 203px;font-size: 14px;font-weight: 400;color: #2171ae;font-family: roboto;"><%= DMUser.Labels("Opportunity") %></div></div></a>
						<% dr.Read() %>
						<div class='BtnSet-3'>
							<a href='<%= dr("addLink") %>'><div class='AddBtn-R'></div></a>
							<a href='<%= dr("listLink") %>'><div class='RBtn-3Top'><p><%=  dr("Value4")%></p></div></a>
						</div>
						<% dr.Read() %>
						<div class='BtnSet-3'>
							<a href='<%= dr("addLink") %>'><div class='AddBtn-R'></div></a>
							<a href='<%= dr("listLink") %>'><div class='RBtn-3'><p><%=  dr("Value4")%></p></div></a>
						</div>
						<% dr.Read() %>
						<div class='BtnSet-3'>
							<a href='<%= dr("addLink") %>'><div class='AddBtn-BR'></div></a>
							<a href='<%= dr("listLink") %>'><div class='RBtn-3Bottom'><p><%=  dr("Value4")%></p></div></a>
						</div>

                            <a href='cOpportunity.aspx?tab=1'><div class='AddBtn-BL CreateOpp'></div></a>
					</div>
				</div>
				<% End If %>
				<% If DefaultCount = 2 Then%>
				<div class="col-sps-9">
					<div class='ShapeXLarge Focus'>
						<a href="listOpportunities.aspx?tab=0&ListStartDate=<%= ""& DM.GetMonthDate(1,"Start") %>&ListEndDate=<%= ""& DM.GetMonthDate(0,"End") %>"><div class="ShapeLeft OpportunitiesSmall"><div class="ShapeLink" style="padding-top: 203px;font-size: 14px;font-weight: 400;color: #2171ae;font-family: roboto;"><%= DMUser.Labels("Opportunity") %></div></div></a>
						<% dr.Read() %>
						<div class='BtnSet-2'>
							<a href='<%= dr("addLink") %>'><div class='AddBtn-R'></div></a>
							<a href='<%= dr("listLink") %>'><div class='RBtn-2Top'><p><%=  dr("Value4")%></p></div></a>
						</div>
						<% dr.Read() %>
						<div class='BtnSet-2'>
							<a href='<%= dr("addLink") %>'><div class='AddBtn-BR'></div></a>
							<a href='<%= dr("listLink") %>'><div class='RBtn-2Bottom'><p><%=  dr("Value4")%></p></div></a>
						</div>
                            <a href='cOpportunity.aspx?tab=1'><div class='AddBtn-BL CreateOpp'></div></a>
					</div>
				</div>
				<% End If %>
				<% If DefaultCount = 1 Then%>
				<div class="col-sps-9">
					<div class='ShapeXLarge Focus'>
						<a href="listOpportunities.aspx?tab=0&ListStartDate=<%= ""& DM.GetMonthDate(1,"Start") %>&ListEndDate=<%= ""& DM.GetMonthDate(0,"End") %>"><div class="ShapeLeft OpportunitiesSmall"><div class="ShapeLink" style="padding-top: 203px;font-size: 14px;font-weight: 400;color: #2171ae;font-family: roboto;"><%= DMUser.Labels("Opportunity") %></div></div></a>
						<% dr.Read() %>
						<div class='BtnSet-1'>
							<a href='<%= dr("addLink") %>'><div class='AddBtn-BR'></div></a>
							<a href='<%= dr("listLink") %>'><div class='RBtn-1'><p><%=  dr("Value4")%></p></div></a>
						</div>
                            <a href='cOpportunity.aspx?tab=1'><div class='AddBtn-BL CreateOpp'></div></a>
					</div>
				</div>
				<% End If %>
				<% If DefaultCount = 0 Then%>
				<div class="col-sps-9">
					<div class='ShapeXLarge Focus'>
						<a href="listOpportunities.aspx?tab=0&ListStartDate=<%= ""& DM.GetMonthDate(1,"Start") %>&ListEndDate=<%= ""& DM.GetMonthDate(0,"End") %>"><div class="ShapeLeft OpportunitiesSmall"><div class="ShapeLink" style="padding-top: 203px;font-size: 14px;font-weight: 400;color: #2171ae;font-family: roboto;"><%= DMUser.Labels("Opportunity") %></div></div></a>


						<div class='BtnSet-1'>
							<a href='listOpportunities.aspx?tab=6'><div class='RBtn-1' style='width:100%'><p>Follow up</p></div></a>
						</div>
                            <a href='cOpportunity.aspx?tab=1'><div class='AddBtn-BL CreateOpp'></div></a>
					</div>
				</div>
				<% End If %>
				<div class="col-sps-1">
					<div class="ArrowRight"></div>
				</div>
				<div class="col-sps-4">
					<div class='ShapeStandard'>
						<!--<a href="vWalkinCalendar.aspx?tab=7&dt=<%= DM.GetCurrentDateTime() %>"><div class='ShapeTop Calendar'></div></a>-->
						<a href="vWalkinCalendar.aspx?tab=7&dt=<%= DM.GetCurrentDateTime() %>&locact=all&salesrepact=all"><div class='ShapeTop Calendar'></div></a>
						<%If ShowVisits >0 Then%>
						<a href='cOpportunity.aspx?tab=1&add=SelectionSheet'>
						<div class='AddBtn-StandardSQ '></div></a>
						<!--<a href="vWalkinCalendar.aspx?tab=7&dt=<%= DM.GetCurrentDateTime() %>"><div class='Btn-StandardSQ'><p><%= DMUser.Labels("SelectionSheet") %> Calendar</p></div></a>-->
						
						<a href="vWalkinCalendar.aspx?tab=7&dt=<%= DM.GetCurrentDateTime() %>&locact=all&salesrepact=all"><div class='Btn-StandardSQ'><p><%= DMUser.Labels("SelectionSheet") %> Calendar</p></div></a>
						<% End If%>
						<a href='listEvents.aspx?tab=1&q12=Incomplete'><div class='Btn-FullSQ'><p>My Events</p></div></a>
                        <%If ShowQuotes >0 Then%>
						<a href='vEventCalendar.aspx?q=Mine'><div class='Btn-FullSQ'><p>My Event Calendar</p></div></a>
                            <% If "" & CustomStageDashboardURL <> "" Then%>
                                <a href='<%= CustomStageDashboardURL%>'><div class='Btn-FullSQ'><p>Quote Follow-Up: Stage</p></div></a>	
                            <% Else %>
                                <a href='vQuoteStageDashboard.aspx'><div class='Btn-FullSQ'><p>Quote Follow-Up: Stage</p></div></a>	
                            <% End If %>
                            <a href='vQuoteFollowup.aspx?tab=6'><div class='Btn-FullSQ'><p>Follow-Up: %</p></div></a>
                            <a href='BatchQuotesClose.aspx'><div class='Btn-Full'><p>Batch Quote Close</p></div></a>	
                        <%Else%>
						    <a href='vEventCalendar.aspx?q=Mine'><div class='Btn-Full'><p>My Event Calendar</p></div></a>
						<% End If %>
					</div>
				</div>
			</div>
			<div class="row clearfix"><!-- 5th row arrows only-->
				<div class="col-sps-9 col-sps-offset-5 ">
					<div class="ArrowDown"></div>
				</div>
			</div>
			<div class="row clearfix"><!-- 6th row shapes-->
				<%If HasPaymentGateWayModule Then %>	                
				<div class='col-sps-4' style="margin-left: 22%;">
					<div class='ShapeStandard'>
						<a href="EmailRequestLogs.aspx?tab=0&q3=PendingTab&q4=PreSales"><div class="ShapeTop"><i class="sps-dollar" style="font-size: 40px;position: absolute;top: 30px;left: 35%;color: #636363;"></i><i class="sps-mouse-pointer lblue" style="font-size: 31px;position: absolute;top: 55px;left: 49%;"></i></div></a>						
						<a href="EmailRequestLogs.aspx?tab=0&q3=PendingTab"><div class='Btn-Full'><p>Payment Requests</p></div></a>
					</div>				
				</div>   
                <%End If%>             
				<div class='<%= IIF(HasPaymentGateWayModule, "col-sps-4 custom-margin", "col-sps-9 col-sps-offset-5") %>' >
					<div class='ShapeStandard'>
					<%IF ""& SPS_GOLIVE_DATE_Value3 = "True"  Then%>
						<a href='<%= IIF(DM.Permit("Trans_SO", 1),"listSaleOrders.aspx?tab=0&ListStartDate="& DM.GetMonthDate(1,"Start") &"&ListEndDate="& DM.GetMonthDate(0,"End"),"#")%>'><div class='ShapeTop SaleOrder'></div></a>
						<a href='cSaleOrder.aspx?tab=2'><div class='AddBtn-Standard '></div></a>
						<a href='<%= IIF(DM.Permit("Trans_SO", 1),"listSaleOrders.aspx?tab=0&ListStartDate="& DM.GetMonthDate(1,"Start") &"&ListEndDate="& DM.GetMonthDate(0,"End"),"#")%>'><div class='Btn-Standard'><p><%= DMUSer.Labels("SaleOrders") %></p></div></a>
					<%Else%>
						<a href='<%= IIF(DM.Permit("Trans_SO", 1),"listSaleOrders.aspx?tab=0","#")%>'><div class='ShapeTop SaleOrder'></div></a>
						<a href='cSaleOrder.aspx?tab=2'><div class='AddBtn-Standard '></div></a>
						<a href='<%= IIF(DM.Permit("Trans_SO", 1),"listSaleOrders.aspx?tab=0","#")%>'><div class='Btn-Standard'><p><%= DMUSer.Labels("SaleOrders") %></p></div></a>
					<%End If%>
					</div>
				</div>
				<% If Dm.Permit("Setup_Menu",4) Then %>
				<div class="col-sps-4" style='margin-left:55px;'>
					<div class='ShapeStandard'>
						<a href='vPreSaleDashboardAvgOppSize.aspx'><div class='ShapeTop Dashboard'></div></a>
						<a href="vPreSaleDashboardAvgOppSize.aspx"><div class='Btn-FullSQ'><p>Avg Opportunity Size</p></div></a>
						<a href='vPresaleDashboardSalesPipeline.aspx'><div class='Btn-FullSQ' style="border-bottom: 1px solid #ccc;border-radius: 0 0 4px 4px;"><p>Sales Pipeline</p></div></a>
						<% If DMUser.Switches("SPS_IsFabricator") = "True" AND 1=2 Then %><a href='vPreSaleDashboardForecast.aspx'><div class='Btn-FullSQ'><p>Forecast By Month</p></div></a><% End If %>
						<% If DMUser.Switches("SPS_IsFabricator") = "True" AND 1=2 Then %><a href='vPreSaleDashboardIncome.aspx'><div class='Btn-Full'><p>Closed Business</p></div></a><% End If %>
					</div>
				</div>
				<% End If %>
			</div>
		</div>

	<!-- Home Depot Connect -->
		<% If DMUser.Switches("SPS_BP_HDConnectIsEnabled") And  DMUser.SwitchInfo("SPS_BP_HDConnectIsEnabled", "Value6") <> "" Then %>
			<!-- Checking access right based on the usergroups enterd in value3 of the switch-->
			<%	Dim AccessGroupIDs = ""& Sql.ReadField("SELECT ISNULL(Value3,'') FROM SystemOptions WHERE Name ='SPS_BP_HDConnectIsEnabled'")
				Dim UserHasAccess As Boolean = False 
				Dim AccessGroupID = 	Split(AccessGroupIDs,",")
				For Each UserGroupID As String In AccessGroupID
					If ""& UserGroupID = DMUser.Properties("GroupParentID") Then
						UserHasAccess = True
					End If 
				Next
			%>
			<% If UserHasAccess Or DMUser.Name.toLower() = "administrator" Then%>
				<div class='row pad padLeft'>
					<div class="col-sps-24"  style='border-bottom:2px dashed #bbbbbb; margin-top:30px'></div>
				</div>
				<div class='row' style='padding-left:20px;'>
					<div class='ShapeLong' style='width:100%;height:150px;'>
						<div class='ShapeLeft' style='width:240px;'><img style="padding:40px;" align='absmiddle' src='image/logo_hdconnect.png'/></div>
						<a href='ListHDLeads.aspx?q1=<%= DateTime.Now.Month & "/1/"& DateTime.Now.Year %>&q2=<%= DateTime.Now.Month & "/" & DateAdd(DateInterval.Day, -1, DateSerial(Now.Year, Now.Month + 1, 1)).Day & "/" & DateTime.Now.Year%>' style='text-decoration: none;'><div class='RBtn-1' style='width:340px; float: none;'><p>New Leads<br><i class='small italic'>HD Leads pending creation in SPS</i></p></div></a>
					</div>
				</div>
			<%End If %>
			<% AccessGroupIDs = Nothing : UserHasAccess = Nothing : AccessGroupID = Nothing %>
		<% End If %>
		<!-- End Home Depot Connect -->
	<!--</div>
	</div>-->	
</div>
</div>
 </body>
</html>
<style>
.AddBtn-BL {margin-right: 127px;}
.list-group {
    display: -webkit-box;
    display: -ms-flexbox;
    display: flex;
    -webkit-box-orient: vertical;
    -webkit-box-direction: normal;
    -ms-flex-direction: column;
    flex-direction: column;
    padding-left: 0;
    margin-bottom: 0;
	margin-left:2px;
}
.list-group-item:first-child {
    border-top-left-radius: 0.25rem;
    border-top-right-radius: 0.25rem;
}
.list-group-item {
    position: relative;
    display: block;
    padding: 0.75rem 1.25rem;
    margin-bottom: -1px;
    background-color: #fff;
    border: 1px solid rgba(0,0,0,.125);
}
.list-group-item-action {
    color: #495057;
    text-align: inherit;
	text-decoration:none;
	font-size:12px;
	font-family:'Roboto';
}
.OpportunitiesSmall{
    background-size:98px!important;
    background-position-y: 20px!important;
    background-image:url(image/new_dooricon.png)
}
.custom-margin {
    margin-left: 2.5%;
}
</style>
<% SPS_ProspectsModule = Nothing %>
