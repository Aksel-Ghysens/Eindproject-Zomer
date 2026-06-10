// --- READ: alle producten tonen in de lijst ---
async function toonBeheerLijst() {
    const producten = await runQuery("SELECT productID, naam, prijs, productBeschrijving, afbeelding, categorieID FROM producten");

    const lijst = document.getElementById("productenLijst");
    lijst.innerHTML = "";   // Eerst leegmaken

    for (const product of producten) {
        const item = document.createElement("li");

        // Tekst van het product
        const tekst = document.createTextNode(
            product.naam + " - \u20ac" + product.prijs + " "
        );
        item.appendChild(tekst);

        // Knop: bewerken -> zet het product in het formulier
        const bewerkKnop = document.createElement("button");
        bewerkKnop.textContent = "Bewerken";
        bewerkKnop.addEventListener("click", function () {
            formulierVullen(product);
        });
        item.appendChild(bewerkKnop);

        // Knop: verwijderen
        const verwijderKnop = document.createElement("button");
        verwijderKnop.textContent = "Verwijderen";
        verwijderKnop.addEventListener("click", function () {
            productVerwijderen(product.productID);
        });
        item.appendChild(verwijderKnop);

        lijst.appendChild(item);
    }
}

// --- Formulier vullen met een bestaand product (voor bewerken) ---
function formulierVullen(product) {
    document.getElementById("productId").value = product.productID;
    document.getElementById("naam").value = product.naam;
    document.getElementById("prijs").value = product.prijs;
    document.getElementById("afbeelding").value = product.afbeelding;
    document.getElementById("beschrijving").value = product.beschrijving;
    document.getElementById("categorieId").value = product.categorieID;
}

// --- Formulier leegmaken (na opslaan of bij annuleren) ---
function formulierLeegmaken() {
    document.getElementById("productId").value = "";
    document.getElementById("naam").value = "";
    document.getElementById("prijs").value = "";
    document.getElementById("afbeelding").value = "";
    document.getElementById("beschrijving").value = "";
    document.getElementById("categorieId").value = "";
}

// --- CREATE of UPDATE: opslaan ---
// Is het verborgen id leeg -> nieuw product (INSERT).
// Staat er een id -> bestaand product (UPDATE).
async function productOpslaan() {
    const id = document.getElementById("productId").value;
    const naam = document.getElementById("naam").value;
    const prijs = document.getElementById("prijs").value;
    const categorieId = document.getElementById("categorieId").value;
    const beschrijving = document.getElementById("beschrijving").value;
    const afbeelding = document.getElementById("afbeelding").value;

    let sql;

    if (id === "") {
        // CREATE: nieuw product toevoegen
        sql = "INSERT INTO producten (naam, prijs, afbeelding, productBeschrijving, categorieID) " +
              "VALUES ('" + naam + "', " + prijs + ", '" + afbeelding + "', '" + beschrijving + "', " + categorieId + ")";
    } else {
        // UPDATE: bestaand product wijzigen
        sql = "UPDATE producten SET " +
              "naam = '" + naam + "', " +
              "prijs = " + prijs + ", " +
              "afbeelding = '" + afbeelding + "', " +
              "productBeschrijving = '" + beschrijving + "', " +
              "categorieID = " + categorieId + " " +
              "WHERE productID = " + id;
    }

    await runQuery(sql);

    // Formulier leegmaken en lijst opnieuw laden
    formulierLeegmaken();
    toonBeheerLijst();
}

// --- DELETE: verwijderen ---
async function productVerwijderen(id) {
    // Vraag eerst om bevestiging
    const zeker = confirm("Weet je zeker dat je dit product wilt verwijderen?");
    if (!zeker) {
        return;
    }

    await runQuery("DELETE FROM producten WHERE productID = " + id);

    // Lijst opnieuw laden
    toonBeheerLijst();
}

document.getElementById("opslaanKnop").addEventListener("click", productOpslaan);
document.getElementById("annuleerKnop").addEventListener("click", formulierLeegmaken);
toonBeheerLijst();