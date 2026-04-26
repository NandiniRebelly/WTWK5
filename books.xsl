<?xml version="1.0" encoding="UTF-8"?>

<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:template match="/">

<html>
<head>
    <title>Book Store</title>

    <style>
        body {
            font-family: Arial;
            background: linear-gradient(to right, #667eea, #764ba2);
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
            width: 300px;
            margin: 15px;
            padding: 20px;
            border-radius: 15px;
            box-shadow: 0px 5px 15px rgba(0,0,0,0.2);
            transition: 0.3s;
        }

        .card:hover {
            transform: scale(1.05);
        }

        .title {
            font-size: 22px;
            color: #4a00e0;
            font-weight: bold;
        }

        .price {
            color: green;
            font-weight: bold;
            font-size: 18px;
        }

        .available {
            color: green;
            font-weight: bold;
        }

        .out {
            color: red;
            font-weight: bold;
        }
    </style>
</head>

<body>

<h1>📚 Online Book Store</h1>

<div class="container">

<xsl:for-each select="bookCatalog/book">

    <div class="card">

        <div><b>ID:</b> <xsl:value-of select="bookId"/></div>

        <div class="title">
            <xsl:value-of select="title"/>
        </div>

        <div><b>Author:</b> <xsl:value-of select="author"/></div>
        <div><b>Genre:</b> <xsl:value-of select="genre"/></div>

        <div class="price">₹ <xsl:value-of select="price"/></div>

        <div>
            <xsl:choose>
                <xsl:when test="availability='Available'">
                    <span class="available">✔ Available</span>
                </xsl:when>
                <xsl:otherwise>
                    <span class="out">❌ Out of Stock</span>
                </xsl:otherwise>
            </xsl:choose>
        </div>

    </div>

</xsl:for-each>

</div>

</body>
</html>

</xsl:template>

</xsl:stylesheet>