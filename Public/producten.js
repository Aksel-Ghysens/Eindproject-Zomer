/* Async function products */

// producten.js
// Functies die de gegevens ophalen en in de HTML zetten.
// Heeft app.js nodig (voor runQuery).

async function toonProducten() {
    const producten = await runQuery("SELECT productID, naam, prijs, afbeelding, categorieID FROM producten");

    const prodLijst = document.getElementById("productContainer");
    prodLijst.innerHTML = "";   // Eerst leegmaken

    for (const product of producten) {

        prodLijst.innerHTML +=  `<div class="prod-card">
                    <div class="prod-card-top">
                        <div class="product-name">
                            <a href="productpage.html">${product.naam.toUpperCase()}</a>
                        </div>
                    </div>

                    <div class="prod-card-middle">
                        <div class="prod-image">
                            <a href="productpage.html">
                                <img src="${product.afbeelding}" alt="${product.naam}">
                            </a>
                        </div>
                        <div class="price"><p>€ ${product.prijs}</p></div>
                    </div>

                    <div class="prod-card-bottom">
                        <div class="prod-footer-info">
                            <button class="button-border">
                                <a href="productpage.html">MORE INFO</a>
                            </button>

                            <button class="add-to-cart">
                                ADD TO CART
                            </button>
                        </div>
                    </div>
                </div>`
    }
}

// toonProductDetail: vult de velden op product.html met EEN product.
async function toonProductDetail() {
    // Het id uit de URL halen, bijvoorbeeld product.html?id=3
    const params = new URLSearchParams(window.location.search);
    const id = params.get("id");

    // Een product ophalen op basis van het id
    const producten = await runQuery("SELECT * FROM producten WHERE productid = " + id);
    const product = producten[0];   // runQuery geeft een array terug

    if (!product) {
        document.getElementById("naam").textContent = "Product niet gevonden";
        return;
    }

    document.getElementById("naam").textContent = product.naam;
    document.getElementById("prijs").textContent = product.prijs;

    // De naam van de categorie apart ophalen
    const categorieen = await runQuery(
        "SELECT * FROM categorie WHERE id = " + product.categorieID
    );
    if (categorieen[0]) {
        document.getElementById("categorie").textContent = categorieen[0].naam;
    }
}

document.addEventListener("DOMContentLoaded", toonProducten);