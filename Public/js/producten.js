/* Async function products */

// producten.js
// Functies die de gegevens ophalen en in de HTML zetten.
// Heeft app.js nodig (voor runQuery).

async function toonProducten() {
    const producten = await runQuery("SELECT productID, naam, ROUND(prijs * 1.31, 2) AS 'prijs', afbeelding, categorieID FROM producten");

    const prodLijst = document.getElementById("productContainer");
    prodLijst.innerHTML = "";   // Eerst leegmaken

    for (const product of producten) {
        prodLijst.innerHTML += `<div class="prod-card">
                    <div class="prod-card-top">
                        <div class="product-name">
                            <a href="productpage.html?id=${product.productID}">${product.naam.toUpperCase()}</a>
                        </div>
                    </div>

                    <div class="prod-card-bottom">
                        <div class="prod-card-middle">
                            <div class="prod-image">
                                <a href="productpage.html?id=${product.productID}">
                                    <img src="${product.afbeelding}" alt="${product.naam}">
                                </a>
                            </div>
                        </div>

                        <div class="prod-footer-info">
                        <div class="price"><p>€ ${product.prijs}</p></div>
                            <button class="button-border">
                                <a href="productpage.html?id=${product.productID}">MORE INFO</a>
                            </button>

                            <button class="add-to-cart"
                            data-id="${product.productID}" 
                            data-name="${product.naam}" 
                            data-price="${product.prijs}" 
                            data-image="${product.afbeelding}">
                                ADD TO CART
                            </button>
                        </div>
                    </div>
                </div>`
    }
}

async function toonBestPicks() {
    const bestPicks = await runQuery("SELECT productID, naam, ROUND(prijs * 1.31, 2) AS 'prijs', afbeelding, typeTag, cpu, gpu, ram FROM bestPicks");
    
    const picksLijst = document.getElementById("picksContainer")
    picksLijst.innerHTML = "";

    for (const product of bestPicks) {
        picksLijst.innerHTML += `<div class="picks-card">
                    <div class="picks-card-top">
                        <div class="prod-image">
                            <a href="productpage.html?id=${product.productID}">
                                <img src="${product.afbeelding}" alt="${product.naam}">
                            </a>
                        </div>

                        <div class="picks-info">
                            <div class="price"><p>€ ${product.prijs}</p></div>
                            <div class="tag">${product.typeTag.toUpperCase()}</div>
                        </div>
                    </div>

                    <div class="picks-card-split">
                        <div class="product-name">
                            <a href="productpage.html?id=${product.productID}">${product.naam.toUpperCase()}</a>
                        </div>
                    </div>

                    <div class="picks-card-bottom">
                        <div class="bottom-info">
                            <ul>
                                <li><img src="Embed/icon_cpu.png" alt="cpu">${product.cpu}</li>
                                <li><img src="Embed/icon_gpu.png" alt="gpu">${product.gpu}</li>
                                <li><img src="Embed/icon_ram.png" alt="ram">${product.ram}</li>
                            </ul>
                        </div>

                        <div class="prod-footer-info">
                            <button class="button-border">
                                <a href="productpage.html?id=${product.productID}">MORE INFO</a>
                            </button>

                            <button class="add-to-cart"
                            data-id="${product.productID}" 
                            data-name="${product.naam}" 
                            data-price="${product.prijs}" 
                            data-image="${product.afbeelding}">
                                ADD TO CART
                            </button>
                        </div>
                    </div>
                </div>`
    }
}

async function toonRecommended() {
    const recommended = await runQuery("SELECT productID, naam, ROUND(prijs * 1.31, 2) AS 'prijs', afbeelding FROM bestPicks");
    
    const recLijst = document.getElementById("recContainer")
    recLijst.innerHTML = "";

    for (const product of recommended) {
        recLijst.innerHTML += `<div class="prod-card">
                    <div class="prod-card-top">
                        <div class="product-name">
                            <a href="productpage.html?id=${product.productID}">${product.naam.toUpperCase()}</a>
                        </div>
                    </div>

                    <div class="prod-card-bottom">
                        <div class="prod-card-middle">
                            <div class="prod-image">
                                <a href="productpage.html?id=${product.productID}">
                                    <img src="${product.afbeelding}" alt="${product.naam}">
                                </a>
                            </div>
                        </div>

                        <div class="prod-footer-info">
                        <div class="price"><p>€ ${product.prijs}</p></div>
                            <button class="button-border">
                                <a href="productpage.html?id=${product.productID}">MORE INFO</a>
                            </button>

                            <button class="add-to-cart"
                            data-id="${product.productID}" 
                            data-name="${product.naam}" 
                            data-price="${product.prijs}" 
                            data-image="${product.afbeelding}">
                                ADD TO CART
                            </button>
                        </div>
                    </div>
                </div>`
    }
}

async function toonCategorie() {
    const categorie = await runQuery("SELECT categorieID, naam, afbeelding FROM categorieën");

    const popuLijst = document.getElementById("popuContainer")
    popuLijst.innerHTML = "";

    for (const product of categorie) {
        popuLijst.innerHTML += `<div class="popu-card">
                        <a href="assortiment.html?id=${product.categorieID}">
                            <div class="popu-card-left">
                                <p>${product.naam}</p>
                            </div>

                            <div class="popu-card-right">
                                <img src="${product.afbeelding}" alt="${product.naam}">
                            </div>
                        </a>
                    </div>`
    }
}

// toonProductDetail: vult de velden op product.html met EEN product.
async function toonProductDetail() {
    // Het id uit de URL halen, bijvoorbeeld product.html?id=3
    const params = new URLSearchParams(window.location.search);
    const id = params.get("id");

    // Een product ophalen op basis van het id
    const producten = await runQuery("SELECT naam, productID, ROUND(prijs * 1.31, 2) AS prijs, afbeelding, productBeschrijving, categorieID FROM producten WHERE productID = " + id);
    const product = producten[0];   // runQuery geeft een array terug

    document.getElementById("prodPageName").textContent = product.naam;
    document.getElementById("prodPagePrice").textContent = '€ ' + product.prijs;
    document.getElementById("productBeschrijving").textContent = product.productBeschrijving;
    document.getElementById("prodPageImg").src = product.afbeelding;
    document.getElementById("prodPageImg").alt = product.naam;
}

async function search() {
    const searchInput = document.getElementById("searchInput");
    const zoekTerm = searchInput.value;
    const prodLijst = document.getElementById("productContainer")

    if (zoekTerm === 0) {
        toonProducten();
        return;
    }

    const producten = await runQuery(`SELECT naam, productID, ROUND(prijs * 1.31, 2) AS prijs, afbeelding, productBeschrijving, categorieID FROM producten WHERE naam LIKE '%${zoekTerm.toUpperCase()}%'`)

    prodLijst.innerHTML = ""

    for (const product of producten) {
        prodLijst.innerHTML += `<div class="prod-card">
                    <div class="prod-card-top">
                        <div class="product-name">
                            <a href="productpage.html?id=${product.productID}">${product.naam.toUpperCase()}</a>
                        </div>
                    </div>

                    <div class="prod-card-bottom">
                        <div class="prod-card-middle">
                            <div class="prod-image">
                                <a href="productpage.html?id=${product.productID}">
                                    <img src="${product.afbeelding}" alt="${product.naam}">
                                </a>
                            </div>
                        </div>

                        <div class="prod-footer-info">
                        <div class="price"><p>€ ${product.prijs}</p></div>
                            <button class="button-border">
                                <a href="productpage.html?id=${product.productID}">MORE INFO</a>
                            </button>

                            <button class="add-to-cart"
                            data-id="${product.productID}" 
                            data-name="${product.naam}" 
                            data-price="${product.prijs}" 
                            data-image="${product.afbeelding}">
                                ADD TO CART
                            </button>
                        </div>
                    </div>
                </div>`
    }
}

async function filter() {
    const categorieFilter = document.getElementById("categoryFilter");
    const categorieID = categorieFilter.value;
    const prodLijst = document.getElementById("productContainer")
    const producten = await runQuery(`SELECT naam, productID, ROUND(prijs * 1.31, 2) AS prijs, afbeelding, productBeschrijving, categorieID FROM producten WHERE categorieID = ` + categorieID)

    if (categorieID == 0) { /* geen 3 gelijk aan tekens want value = een string */
        toonProducten();
        return;
    }

    prodLijst.innerHTML = ""

    for (const product of producten) {
        prodLijst.innerHTML += `<div class="prod-card">
                    <div class="prod-card-top">
                        <div class="product-name">
                            <a href="productpage.html?id=${product.productID}">${product.naam.toUpperCase()}</a>
                        </div>
                    </div>

                    <div class="prod-card-bottom">
                        <div class="prod-card-middle">
                            <div class="prod-image">
                                <a href="productpage.html?id=${product.productID}">
                                    <img src="${product.afbeelding}" alt="${product.naam}">
                                </a>
                            </div>
                        </div>

                        <div class="prod-footer-info">
                        <div class="price"><p>€ ${product.prijs}</p></div>
                            <button class="button-border">
                                <a href="productpage.html?id=${product.productID}">MORE INFO</a>
                            </button>

                            <button class="add-to-cart"
                            data-id="${product.productID}" 
                            data-name="${product.naam}" 
                            data-price="${product.prijs}" 
                            data-image="${product.afbeelding}">
                                ADD TO CART
                            </button>
                        </div>
                    </div>
                </div>`
    }
}

document.addEventListener("DOMContentLoaded", toonProducten);
document.addEventListener("DOMContentLoaded", toonBestPicks);
document.addEventListener("DOMContentLoaded", toonCategorie);
document.addEventListener("DOMContentLoaded", toonProductDetail);
document.addEventListener("DOMContentLoaded", toonRecommended);
document.getElementById("searchButton").addEventListener("click", search);
document.getElementById("categoryFilter").addEventListener("change", filter)