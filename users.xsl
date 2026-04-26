<?xml version="1.0" encoding="UTF-8"?>

<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:template match="/">

<html>
<head>
    <title>User Accounts</title>

    <style>
        body {
            font-family: Arial;
            background: linear-gradient(to right, #00c6ff, #0072ff);
            margin: 0;
            padding: 20px;
        }

        h1 {
            text-align: center;
            color: white;
        }

        .container {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
        }

        .card {
            background: white;
            width: 350px;
            margin: 15px;
            padding: 20px;
            border-radius: 15px;
            box-shadow: 0px 5px 15px rgba(0,0,0,0.2);
            transition: 0.3s;
        }

        .card:hover {
            transform: scale(1.05);
        }

        .username {
            font-size: 22px;
            color: #0072ff;
            font-weight: bold;
        }

        .email {
            color: #555;
        }

        table {
            width: 100%;
            margin-top: 10px;
            border-collapse: collapse;
        }

        th {
            background: #0072ff;
            color: white;
            padding: 5px;
        }

        td {
            border: 1px solid #ccc;
            padding: 5px;
            text-align: center;
        }

        .amount {
            color: green;
            font-weight: bold;
        }
    </style>
</head>

<body>

<h1>👤 User Accounts Dashboard</h1>

<div class="container">

<xsl:for-each select="userAccounts/user">

    <div class="card">

        <div><b>User ID:</b> <xsl:value-of select="userId"/></div>

        <div class="username">
            <xsl:value-of select="username"/>
        </div>

        <div class="email">
            <xsl:value-of select="email"/>
        </div>

        <h3>📦 Purchase History</h3>

        <table>
            <tr>
                <th>Book</th>
                <th>Date</th>
                <th>Amount</th>
            </tr>

            <xsl:for-each select="purchaseHistory/purchase">
                <tr>
                    <td><xsl:value-of select="bookTitle"/></td>
                    <td><xsl:value-of select="purchaseDate"/></td>
                    <td class="amount">₹ <xsl:value-of select="amount"/></td>
                </tr>
            </xsl:for-each>

        </table>

    </div>

</xsl:for-each>

</div>

</body>
</html>

</xsl:template>

</xsl:stylesheet>