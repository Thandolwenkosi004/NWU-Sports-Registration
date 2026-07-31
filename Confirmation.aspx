<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Confirmation.aspx.cs" Inherits="Mthethwaa_45088756.Confirmation" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml" style="background-color: #33CCCC">
<head runat="server">
    <title></title>
    <style type="text/css">
        .auto-style1 {
            width: 274px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
            <asp:Label ID="lblHeading" runat="server" Font-Bold="True" Font-Size="20pt" Text="Registration Confirmation"></asp:Label>
        </div>
        <p>
            &nbsp;</p>
        <table style="width: 100%;">
            <tr>
                <td class="auto-style1">
                    <asp:Label ID="lblNamesDisplay" runat="server" Text="Label"></asp:Label>
                </td>
                <td rowspan="5">
                    <asp:Panel ID="pnlDeregister" runat="server" BackColor="#FFCCFF" Height="191px">
                        <br />
                        <br />
                        <asp:Label ID="lblDeregister" runat="server" Text="To deregister, type in your student number below and click deregister"></asp:Label>
                        <br />
                        <asp:TextBox ID="txtDeregister" runat="server"></asp:TextBox>
                        <br />
                        <asp:Button ID="Button1" runat="server" BackColor="Red" Height="26px" Text="Deregister" Width="88px" />
                        <br />
                    </asp:Panel>
                </td>
            </tr>
            <tr>
                <td class="auto-style1">
                    <asp:Label ID="lblCodeDisplay" runat="server" Text="Label"></asp:Label>
                </td>
            </tr>
            <tr>
                <td class="auto-style1">
                    <asp:Label ID="lblDateDisplay" runat="server" Text="Label"></asp:Label>
                </td>
            </tr>
            <tr>
                <td class="auto-style1">
                    <asp:GridView ID="gvDetails" runat="server">
                    </asp:GridView>
                </td>
            </tr>
            <tr>
                <td class="auto-style1">
                    <asp:Button ID="btnNewRegister" runat="server" OnClick="btnNewRegister_Click" Text="New Register" Width="130px" />
                </td>
            </tr>
        </table>
        <p>
            <asp:Label ID="lblError2" runat="server" Text="Label"></asp:Label>
        </p>
    </form>
</body>
</html>
