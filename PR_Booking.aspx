<%@ Page Title="Online Tour Booking - Pack your Bags" Language="C#" MasterPageFile="~/MasterPage3.master" AutoEventWireup="true" CodeFile="PR_Booking.aspx.cs" Inherits="PR_Booking" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style>
        .voucher-card {
            background: #ffffff; border-radius: var(--radius-lg); padding: 40px;
            box-shadow: var(--shadow-xl); border: 2px dashed #93c5fd;
            max-width: 820px; margin: 0 auto 60px;
        }
        .voucher-header {
            display: flex; justify-content: space-between; align-items: center;
            border-bottom: 2px solid #e2e8f0; padding-bottom: 20px; margin-bottom: 24px; flex-wrap: wrap; gap: 14px;
        }
        .voucher-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 16px; margin-bottom: 24px; }
        .voucher-field { background: #f8fafc; padding: 14px 16px; border-radius: 10px; border: 1px solid #e2e8f0; }
        .voucher-field label { font-size: 11px; font-weight: 700; text-transform: uppercase; color: #64748b; display: block; margin-bottom: 4px; }
        .voucher-field span { font-size: 14.5px; font-weight: 700; color: var(--dark); }
        .coupon-row { display: flex; gap: 8px; margin: 14px 0 6px; }
        .btn-apply-coupon {
            background: var(--dark); color: #fde68a; border: none; padding: 0 16px;
            border-radius: var(--radius-sm); font-weight: 800; font-size: 12.5px; cursor: pointer; white-space: nowrap;
        }
        .btn-apply-coupon:hover { background: var(--primary); color: #fff; }
        .print-btn {
            background: var(--primary); color: #fff; border: none; padding: 12px 26px;
            border-radius: var(--radius-sm); font-size: 14.5px; font-weight: 700; cursor: pointer;
            display: inline-flex; align-items: center; gap: 8px;
        }
        .btn-outline {
            background: #fff; color: var(--dark-muted); border: 1px solid var(--border);
            padding: 12px 22px; border-radius: var(--radius-sm); font-size: 14px; font-weight: 600; cursor: pointer; text-decoration: none;
        }
        @media (max-width: 720px) { .voucher-grid { grid-template-columns: 1fr; } }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="page-banner">
        <h1>Book Your Dream Tour</h1>
        <p>Instant online booking with live fare calculation, package discounts, child concessions, and promo codes.</p>
        <div class="breadcrumbs">
            <a href="PR HomePage.aspx">Home</a> &bull; <span>Online Booking</span>
        </div>
    </div>

    <!-- Confirmation Voucher -->
    <asp:Panel ID="pnlConfirmation" runat="server" Visible="false" style="padding: 0 20px;">
        <div class="voucher-card">
            <div class="voucher-header">
                <div>
                    <span class="badge-status badge-confirmed"><i class="fa-solid fa-circle-check"></i> BOOKING CONFIRMED</span>
                    <h2 style="font-size: 25px; color: var(--dark); margin-top: 8px;">Pack your Bags Travel Voucher</h2>
                    <p style="color: #64748b; font-size: 13.5px;">Reference ID: <b style="color: var(--primary);"><asp:Literal ID="litRefId" runat="server" /></b></p>
                </div>
                <div style="text-align: right;">
                    <div style="font-size: 28px; font-weight: 800; color: var(--primary-dark);"><asp:Literal ID="litConfirmedCost" runat="server" /></div>
                    <span style="font-size: 12px; color: #94a3b8;"><asp:Literal ID="litPaymentMode" runat="server" /></span>
                </div>
            </div>

            <div class="voucher-grid">
                <div class="voucher-field"><label>Lead Passenger Name</label><span><asp:Literal ID="litLeadName" runat="server" /></span></div>
                <div class="voucher-field"><label>Tour Package</label><span><asp:Literal ID="litTourName" runat="server" /></span></div>
                <div class="voucher-field"><label>Contact Phone</label><span><asp:Literal ID="litPhone" runat="server" /></span></div>
                <div class="voucher-field"><label>Email Address</label><span><asp:Literal ID="litEmail" runat="server" /></span></div>
                <div class="voucher-field"><label>Travel Route</label><span>From: <asp:Literal ID="litFrom" runat="server" /> &rarr; To: <asp:Literal ID="litTo" runat="server" /></span></div>
                <div class="voucher-field"><label>Duration / Dates</label><span><asp:Literal ID="litDuration" runat="server" /></span></div>
                <div class="voucher-field"><label>Total Travelers</label><span><asp:Literal ID="litMembers" runat="server" /> (Adults: <asp:Literal ID="litAdults" runat="server" />, Children: <asp:Literal ID="litChildren" runat="server" />)</span></div>
                <div class="voucher-field"><label>Govt ID / Aadhar</label><span><asp:Literal ID="litAadhar" runat="server" /></span></div>
                <asp:Panel ID="pnlCouponVoucher" runat="server" Visible="false" CssClass="voucher-field" style="grid-column: span 2; background:#ecfdf5; border-color:#a7f3d0;">
                    <label style="color:#065f46;">Promo Discount Applied</label>
                    <span style="color:#047857;"><asp:Literal ID="litVoucherDiscount" runat="server" /></span>
                </asp:Panel>
            </div>

            <div style="background: #eff6ff; border: 1px solid #bfdbfe; border-radius: 10px; padding: 14px 18px; margin-bottom: 24px; font-size: 13px; color: #1e40af;">
                <i class="fa-solid fa-circle-info"></i> Save your Reference ID! You can check your booking status and reprint this voucher anytime on the <a href="TrackBooking.aspx" style="font-weight:700; color:#1e3a8a;">Track Booking</a> page.
            </div>

            <div style="display: flex; gap: 12px; justify-content: flex-end; flex-wrap: wrap;">
                <button type="button" onclick="window.print()" class="print-btn"><i class="fa-solid fa-print"></i> Print Voucher</button>
                <a href="TrackBooking.aspx?ref=<%: Server.UrlEncode(litRefId.Text) %>" class="btn-outline">Track Status</a>
                <asp:Button ID="btnBookAnother" runat="server" Text="Book Another Tour" CssClass="btn-outline" OnClick="btnBookAnother_Click" />
            </div>
        </div>
    </asp:Panel>

    <!-- Booking Form -->
    <asp:Panel ID="pnlBookingForm" runat="server">
        <div class="booking-container">
            <div class="booking-form-card">
                <asp:Label ID="lblMsg" runat="server" Visible="false" CssClass="admin-alert admin-alert-danger" />
                <asp:HiddenField ID="hfAppliedCoupon" runat="server" Value="" />
                <asp:HiddenField ID="hfCouponPct" runat="server" Value="0" />
                <asp:HiddenField ID="hfCouponMax" runat="server" Value="0" />

                <div class="form-section-title"><i class="fa-solid fa-suitcase-rolling"></i> 1. Select Tour Package</div>
                <div class="form-grid-2">
                    <div class="form-group">
                        <label>Tour Package <span class="required">*</span></label>
                        <asp:DropDownList ID="ddlTour" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlTour_SelectedIndexChanged" />
                    </div>
                    <div class="form-group">
                        <label>Effective Rate (Per Adult)</label>
                        <asp:TextBox ID="txtTourCost" runat="server" CssClass="form-control" ReadOnly="true" style="background: #f8fafc; font-weight: 800; color: var(--primary);" />
                    </div>
                </div>

                <div class="form-grid-3">
                    <div class="form-group">
                        <label>Departure City <span class="required">*</span></label>
                        <asp:TextBox ID="txtLiving" runat="server" placeholder="e.g. Mumbai, Pune" CssClass="form-control" />
                        <asp:RequiredFieldValidator ID="rfvLiving" runat="server" ControlToValidate="txtLiving" ErrorMessage="Enter departure city" ForeColor="#ef4444" Display="Dynamic" Font-Size="12px" ValidationGroup="vgBook" />
                    </div>
                    <div class="form-group">
                        <label>Destination <span class="required">*</span></label>
                        <asp:TextBox ID="txtGoing" runat="server" placeholder="e.g. Shimla, Manali" CssClass="form-control" />
                        <asp:RequiredFieldValidator ID="rfvGoing" runat="server" ControlToValidate="txtGoing" ErrorMessage="Enter destination" ForeColor="#ef4444" Display="Dynamic" Font-Size="12px" ValidationGroup="vgBook" />
                    </div>
                    <div class="form-group">
                        <label>Duration / Travel Dates <span class="required">*</span></label>
                        <asp:TextBox ID="txtDuration" runat="server" placeholder="e.g. 6 Days / 5 Nights" CssClass="form-control" />
                        <asp:RequiredFieldValidator ID="rfvDuration" runat="server" ControlToValidate="txtDuration" ErrorMessage="Enter duration" ForeColor="#ef4444" Display="Dynamic" Font-Size="12px" ValidationGroup="vgBook" />
                    </div>
                </div>

                <div class="form-section-title" style="margin-top: 26px;"><i class="fa-solid fa-user-check"></i> 2. Lead Passenger Details</div>
                <div class="form-grid-2">
                    <div class="form-group">
                        <label>Full Name <span class="required">*</span></label>
                        <asp:TextBox ID="txtName" runat="server" placeholder="First & Last Name" CssClass="form-control" />
                        <asp:RequiredFieldValidator ID="rfvName" runat="server" ControlToValidate="txtName" ErrorMessage="Enter full name" ForeColor="#ef4444" Display="Dynamic" Font-Size="12px" ValidationGroup="vgBook" />
                    </div>
                    <div class="form-group">
                        <label>Contact Phone <span class="required">*</span></label>
                        <asp:TextBox ID="txtContact" runat="server" placeholder="10-digit mobile number" CssClass="form-control" TextMode="Phone" />
                        <asp:RequiredFieldValidator ID="rfvPhone" runat="server" ControlToValidate="txtContact" ErrorMessage="Enter contact phone" ForeColor="#ef4444" Display="Dynamic" Font-Size="12px" ValidationGroup="vgBook" />
                    </div>
                </div>

                <div class="form-grid-2">
                    <div class="form-group">
                        <label>Email Address <span class="required">*</span></label>
                        <asp:TextBox ID="txtEmail" runat="server" placeholder="name@example.com" CssClass="form-control" TextMode="Email" />
                        <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail" ErrorMessage="Enter email" ForeColor="#ef4444" Display="Dynamic" Font-Size="12px" ValidationGroup="vgBook" />
                    </div>
                    <div class="form-group">
                        <label>Aadhar / Govt ID No. <span class="required">*</span></label>
                        <asp:TextBox ID="txtAdhar" runat="server" placeholder="12-digit Aadhar or ID number" CssClass="form-control" />
                        <asp:RequiredFieldValidator ID="rfvAdhar" runat="server" ControlToValidate="txtAdhar" ErrorMessage="Enter ID/Aadhar number" ForeColor="#ef4444" Display="Dynamic" Font-Size="12px" ValidationGroup="vgBook" />
                    </div>
                </div>

                <div class="form-group">
                    <label>Residential Address <span class="required">*</span></label>
                    <asp:TextBox ID="txtAddress" runat="server" TextMode="MultiLine" Rows="2" placeholder="Street address, city, state and pincode" CssClass="form-control" />
                    <asp:RequiredFieldValidator ID="rfvAddr" runat="server" ControlToValidate="txtAddress" ErrorMessage="Enter address" ForeColor="#ef4444" Display="Dynamic" Font-Size="12px" ValidationGroup="vgBook" />
                </div>

                <div class="form-section-title" style="margin-top: 26px;"><i class="fa-solid fa-users"></i> 3. Travelers &amp; Payment Preference</div>
                <div class="form-grid-3">
                    <div class="form-group">
                        <label>Adults (18+ yrs) <span class="required">*</span></label>
                        <asp:TextBox ID="txtAdults" runat="server" TextMode="Number" Text="1" CssClass="form-control" AutoPostBack="true" OnTextChanged="CalculateTotal_TextChanged" />
                    </div>
                    <div class="form-group">
                        <label>Children (&lt;18 yrs, 50% OFF)</label>
                        <asp:TextBox ID="txtChildren" runat="server" TextMode="Number" Text="0" CssClass="form-control" AutoPostBack="true" OnTextChanged="CalculateTotal_TextChanged" />
                    </div>
                    <div class="form-group">
                        <label>Senior Citizens (60+ yrs)</label>
                        <asp:TextBox ID="txtSenior" runat="server" TextMode="Number" Text="0" CssClass="form-control" />
                    </div>
                </div>

                <div class="form-grid-2">
                    <div class="form-group">
                        <label>Total Travelers</label>
                        <asp:TextBox ID="txtTotalMembers" runat="server" Text="1" CssClass="form-control" ReadOnly="true" style="background: #f8fafc; font-weight: 700;" />
                    </div>
                    <div class="form-group">
                        <label>Preferred Payment Mode</label>
                        <asp:DropDownList ID="ddlPaymentMode" runat="server" CssClass="form-control">
                            <asp:ListItem Value="Pay at Office" Text="Pay at Office / Confirmation Desk" />
                            <asp:ListItem Value="UPI / Bank Transfer" Text="UPI / Bank Transfer (On Call)" />
                            <asp:ListItem Value="Credit / Debit Card" Text="Credit / Debit Card (At Counter)" />
                        </asp:DropDownList>
                    </div>
                </div>

                <asp:Button ID="btnSubmitBooking" runat="server" Text="Confirm & Complete Booking" CssClass="btn-submit-booking" OnClick="btnSubmitBooking_Click" ValidationGroup="vgBook" />
            </div>

            <!-- Live Fare Summary Sidebar -->
            <aside class="booking-sidebar">
                <div class="fare-summary-card">
                    <h3 class="fare-title"><i class="fa-solid fa-receipt" style="color: var(--accent);"></i> Live Fare Summary</h3>
                    <div class="fare-row"><span>Selected Tour</span><b style="text-align:right;"><asp:Label ID="lblSummaryTour" runat="server" Text="Select a Tour" /></b></div>
                    <div class="fare-row"><span>Rate / Adult</span><span><asp:Label ID="lblSummaryRate" runat="server" Text="₹ 0" /></span></div>
                    <div class="fare-row"><span>Adults</span><span><asp:Label ID="lblSummaryAdults" runat="server" Text="1" /></span></div>
                    <div class="fare-row"><span>Children (50% OFF)</span><span><asp:Label ID="lblSummaryChildren" runat="server" Text="0" /></span></div>
                    <div class="fare-row"><span>Subtotal</span><span><asp:Label ID="lblSummarySubtotal" runat="server" Text="₹ 0" /></span></div>
                    <div class="fare-row" id="rowDiscount" runat="server" visible="false" style="color:var(--teal); font-weight:700;">
                        <span>Promo (<asp:Label ID="lblDiscountCode" runat="server" />)</span>
                        <span>-<asp:Label ID="lblSummaryDiscount" runat="server" Text="₹ 0" /></span>
                    </div>
                    <div class="fare-row"><span>Taxes &amp; Hotel Stay</span><span style="color:#059669; font-weight:700;">Included</span></div>

                    <div style="border-top:1px solid var(--border); margin-top:12px; padding-top:12px;">
                        <label style="font-size:12px; font-weight:700; color:#334155;">Have a Promo Code?</label>
                        <div class="coupon-row">
                            <asp:TextBox ID="txtCoupon" runat="server" placeholder="e.g. WELCOME10" CssClass="form-control" style="text-transform:uppercase; padding:9px 12px;" />
                            <asp:Button ID="btnApplyCoupon" runat="server" Text="Apply" CssClass="btn-apply-coupon" OnClick="btnApplyCoupon_Click" CausesValidation="false" />
                        </div>
                        <asp:Label ID="lblCouponMsg" runat="server" Visible="false" style="font-size:12px; display:block;" />
                    </div>

                    <div class="fare-total-row">
                        <span>Total Payable</span>
                        <span><asp:Label ID="lblSummaryTotal" runat="server" Text="₹ 0" /></span>
                    </div>

                    <div style="margin-top: 20px; padding-top: 14px; border-top: 1px solid var(--border); font-size: 12.5px; color: #64748b; display: flex; flex-direction: column; gap: 8px;">
                        <div><i class="fa-solid fa-circle-check" style="color: var(--success); margin-right: 6px;"></i> Instant printable travel voucher</div>
                        <div><i class="fa-solid fa-shield-halved" style="color: var(--primary-light); margin-right: 6px;"></i> Free reschedule up to 7 days prior</div>
                        <div><i class="fa-solid fa-headset" style="color: var(--accent); margin-right: 6px;"></i> 24/7 dedicated trip concierge</div>
                    </div>
                </div>
            </aside>
        </div>
    </asp:Panel>
</asp:Content>
