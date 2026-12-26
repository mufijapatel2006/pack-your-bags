<%@ Page Title="Track Your Booking - Pack your Bags" Language="C#" MasterPageFile="~/MasterPage3.master" AutoEventWireup="true" CodeFile="TrackBooking.aspx.cs" Inherits="TrackBooking" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style>
        .track-card {
            max-width: 780px; margin: -68px auto 34px; background: #fff;
            border-radius: var(--radius-lg); padding: 30px;
            box-shadow: var(--shadow-xl); border: 1px solid var(--border);
            position: relative; z-index: 15;
        }
        .track-grid { display: grid; grid-template-columns: 1fr 1fr auto; gap: 14px; align-items: end; }
        .result-card {
            max-width: 780px; margin: 0 auto 70px; background: #fff;
            border-radius: var(--radius-lg); padding: 36px;
            box-shadow: var(--shadow-lg); border: 2px dashed #93c5fd;
        }
        .status-stepper { display: flex; justify-content: space-between; margin: 24px 0 30px; position: relative; }
        .status-stepper::before {
            content: ''; position: absolute; top: 18px; left: 40px; right: 40px; height: 3px; background: #e2e8f0; z-index: 0;
        }
        .step-node { text-align: center; position: relative; z-index: 1; flex: 1; }
        .step-circle {
            width: 38px; height: 38px; border-radius: 50%; margin: 0 auto 8px;
            background: #e2e8f0; color: #64748b; display: flex; align-items: center; justify-content: center; font-weight: 800;
        }
        .step-node.done .step-circle { background: var(--success); color: #fff; }
        .step-node.active .step-circle { background: var(--primary); color: #fff; box-shadow: 0 0 0 5px #dbeafe; }
        .step-node.cancelled .step-circle { background: var(--danger); color: #fff; }
        .step-label { font-size: 12px; font-weight: 700; color: var(--dark-muted); }
        .voucher-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 16px; margin-bottom: 24px; }
        .voucher-field { background: #f8fafc; padding: 14px 16px; border-radius: 10px; border: 1px solid var(--border); }
        .voucher-field label { font-size: 11px; font-weight: 700; text-transform: uppercase; color: var(--text-soft); display: block; margin-bottom: 4px; }
        .voucher-field span { font-size: 14.5px; font-weight: 700; color: var(--dark); }
        @media (max-width: 720px) { .track-grid, .voucher-grid { grid-template-columns: 1fr; } }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="page-banner">
        <h1>Track Your Booking</h1>
        <p>Check real-time confirmation status and reprint your travel voucher anytime using your Booking ID and Phone/Email.</p>
        <div class="breadcrumbs">
            <a href="PR HomePage.aspx">Home</a> &bull; <span>Track Booking</span>
        </div>
    </div>

    <div style="padding: 0 20px;">
        <div class="track-card">
            <asp:Label ID="lblMsg" runat="server" Visible="false" />
            <div class="track-grid">
                <div class="form-group" style="margin:0;">
                    <label>Booking Reference ID <span class="required">*</span></label>
                    <asp:TextBox ID="txtRefId" runat="server" placeholder="e.g. VOYAGE-2026-0005 or 5" CssClass="form-control" />
                </div>
                <div class="form-group" style="margin:0;">
                    <label>Phone or Email <span class="required">*</span></label>
                    <asp:TextBox ID="txtVerify" runat="server" placeholder="Registered phone or email" CssClass="form-control" />
                </div>
                <asp:Button ID="btnTrack" runat="server" Text="Check Status" CssClass="search-btn" OnClick="btnTrack_Click" />
            </div>
        </div>
    </div>

    <asp:Panel ID="pnlResult" runat="server" Visible="false" style="padding: 0 20px;">
        <div class="result-card">
            <div style="display:flex; justify-content:space-between; align-items:flex-start; flex-wrap:wrap; gap:14px; border-bottom:2px solid var(--border); padding-bottom:18px;">
                <div>
                    <span class='badge-status <%: StatusBadgeCss %>' style="font-size:12.5px; padding:6px 14px;"><%: StatusText %></span>
                    <h2 style="font-size:24px; color:var(--dark); margin-top:8px;">Travel Voucher: <%: DisplayRef %></h2>
                    <p style="font-size:13px; color:var(--text-soft);">Booked on <%: BookingDateStr %></p>
                </div>
                <div style="text-align:right;">
                    <div style="font-size:26px; font-weight:800; color:var(--primary-dark);"><%: TotalCostStr %></div>
                    <span style="font-size:12px; color:#94a3b8;"><%: PaymentMode %></span>
                </div>
            </div>

            <div class="status-stepper">
                <div class="step-node done">
                    <div class="step-circle"><i class="fa-solid fa-check"></i></div>
                    <div class="step-label">Booked</div>
                </div>
                <div class="step-node <%: Step2Class %>">
                    <div class="step-circle"><i class="fa-solid <%: Step2Icon %>"></i></div>
                    <div class="step-label"><%: Step2Label %></div>
                </div>
                <div class="step-node <%: Step3Class %>">
                    <div class="step-circle"><i class="fa-solid fa-flag-checkered"></i></div>
                    <div class="step-label">Completed</div>
                </div>
            </div>

            <div class="voucher-grid">
                <div class="voucher-field"><label>Lead Passenger</label><span><%: PassengerName %></span></div>
                <div class="voucher-field"><label>Tour Package</label><span><%: TourName %></span></div>
                <div class="voucher-field"><label>Route</label><span><%: LivingFrom %> &rarr; <%: GoingTo %></span></div>
                <div class="voucher-field"><label>Duration</label><span><%: Duration %></span></div>
                <div class="voucher-field"><label>Travelers</label><span><%: MembersText %></span></div>
                <div class="voucher-field"><label>Contact</label><span><%: ContactInfo %></span></div>
                <% if (!string.IsNullOrEmpty(CouponUsed)) { %>
                <div class="voucher-field"><label>Promo Applied</label><span style="color:var(--teal);"><%: CouponUsed %> (-<%: DiscountStr %>)</span></div>
                <% } %>
                <div class="voucher-field"><label>Govt ID / Aadhar</label><span><%: AadharNo %></span></div>
            </div>

            <div style="display:flex; justify-content:flex-end; gap:12px; flex-wrap:wrap;">
                <button type="button" onclick="window.print()" class="btn-book-now print-btn" style="padding:11px 24px;"><i class="fa-solid fa-print"></i> Print Voucher</button>
                <a href="PR Contact.aspx" class="btn-outline-sm" style="padding:11px 20px;">Need Assistance?</a>
            </div>
        </div>
    </asp:Panel>
</asp:Content>
