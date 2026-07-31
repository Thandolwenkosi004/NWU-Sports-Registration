<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="Mthethwaa_45088756.Default" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml" style="background-color: #CC66FF">
<head runat="server">
    <title></title>
    <style type="text/css">
        .auto-style1 {
            height: 30px;
        }
        .auto-style2 {
            height: 30px;
            width: 357px;
        }
        .auto-style3 {
            width: 357px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
            <asp:Label ID="lblWelcome" runat="server" Font-Bold="True" Font-Size="20pt" Text="Welcome to NWU Sports Registration"></asp:Label>
        </div>
        <p>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
            <asp:Label ID="lblFill" runat="server" Font-Bold="True" Text="Fill in your details below to register and click Register to proceed"></asp:Label>
        </p>
        <p>
            &nbsp;</p>
            <table style="width: 100%;">
                <tr>
                    <td class="auto-style2">
                        <asp:Label ID="lblName" runat="server" Text="Name:"></asp:Label>
                    </td>
                    <td class="auto-style1">
                        <asp:TextBox ID="txtName" runat="server"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfName" runat="server" ControlToValidate="txtName" ErrorMessage="Required Name!!"></asp:RequiredFieldValidator>
                    </td>
                    <td class="auto-style1"></td>
                </tr>
                <tr>
                    <td class="auto-style3">
                        <asp:Label ID="lblSurname" runat="server" Text="Surname:"></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="txtSurname" runat="server"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfSurname" runat="server" ControlToValidate="txtName" ErrorMessage="Required Surname!!"></asp:RequiredFieldValidator>
                    </td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style3">
                        <asp:Label ID="lblStudentNo" runat="server" Text="StudentNo:"></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="txtStudentNo" runat="server"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfStudentNo" runat="server" ControlToValidate="txtStudentNo" ErrorMessage="Required Student Number!!"></asp:RequiredFieldValidator>
                    </td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style3">
                        <asp:Label ID="lblGender" runat="server" Text="Select Gender:"></asp:Label>
                    </td>
                    <td>
                        <asp:RadioButtonList ID="rboGender" runat="server" AutoPostBack="True">
                            <asp:ListItem>Female</asp:ListItem>
                            <asp:ListItem>Male</asp:ListItem>
                            <asp:ListItem>Other</asp:ListItem>
                        </asp:RadioButtonList>
                        <asp:RequiredFieldValidator ID="rfGender" runat="server" ControlToValidate="rboGender" ErrorMessage="Required Gender!!"></asp:RequiredFieldValidator>
                    </td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style3">
                        <asp:Label ID="lblCode" runat="server" Text="Select sporting Code:"></asp:Label>
                    </td>
                    <td>
                        <asp:DropDownList ID="ddlCode" runat="server" AutoPostBack="True">
                            <asp:ListItem>Basketball</asp:ListItem>
                            <asp:ListItem>Chess</asp:ListItem>
                            <asp:ListItem>Cricket</asp:ListItem>
                            <asp:ListItem>Football</asp:ListItem>
                            <asp:ListItem>Handball</asp:ListItem>
                            <asp:ListItem>Hockey</asp:ListItem>
                            <asp:ListItem>Netball</asp:ListItem>
                            <asp:ListItem>Rugby</asp:ListItem>
                            <asp:ListItem>Volleyball</asp:ListItem>
                        </asp:DropDownList>
                        <asp:RequiredFieldValidator ID="rfDate" runat="server" ControlToValidate="ddlCode" ErrorMessage="Required Code!!"></asp:RequiredFieldValidator>
                    </td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style3">
                        <asp:Label ID="lblDate" runat="server" Text="Select your start date on the calender:"></asp:Label>
                    </td>
                    <td>
                        <asp:Calendar ID="calRegistration" runat="server" BackColor="White" BorderColor="#3366CC" BorderWidth="1px" CellPadding="1" DayNameFormat="Shortest" Font-Names="Verdana" Font-Size="8pt" ForeColor="#003399" Height="200px" Width="220px">
                            <DayHeaderStyle BackColor="#99CCCC" ForeColor="#336666" Height="1px" />
                            <NextPrevStyle Font-Size="8pt" ForeColor="#CCCCFF" />
                            <OtherMonthDayStyle ForeColor="#999999" />
                            <SelectedDayStyle BackColor="#009999" Font-Bold="True" ForeColor="#CCFF99" />
                            <SelectorStyle BackColor="#99CCCC" ForeColor="#336666" />
                            <TitleStyle BackColor="#003399" BorderColor="#3366CC" BorderWidth="1px" Font-Bold="True" Font-Size="10pt" ForeColor="#CCCCFF" Height="25px" />
                            <TodayDayStyle BackColor="#99CCCC" ForeColor="White" />
                            <WeekendDayStyle BackColor="#CCCCFF" />
                        </asp:Calendar>
                    </td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style3">&nbsp;</td>
                    <td>
                        <asp:Button ID="btnRegister" runat="server" OnClick="btnRegister_Click" Text="Register" Width="115px" />
                    </td>
                    <td>&nbsp;</td>
                </tr>
            </table>
        <asp:Label ID="lblError" runat="server"></asp:Label>
    </form>
</body>
</html>
