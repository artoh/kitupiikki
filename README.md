# Kitsas
Ykkösversio julkaistu nimellä [Kitupiikki](https://kitupiikki.info)

![Kitsas](https://raw.githubusercontent.com/artoh/kitupiikki/master/kitsas/pic/kitsas150.png)

[![versio](https://img.shields.io/github/release/artoh/kitupiikki.svg?label=Julkaistu%20versio)](https://github.com/artoh/kitupiikki/releases)
[![versio](https://img.shields.io/github/release/artoh/kitupiikki/all.svg?label=Esiversio)](https://github.com/artoh/kitupiikki/releases)

**Finnish bookkeeping software for small organisations**

Comments, variable names, documentations and the software itself are, of course, in Finnish only!

**Suomalainen avoimen lähdekoodin kirjanpito-ohjelma**

Kotisivu [kitsas.fi](https://kitsas.fi)   
Käyttöohjeet [kitsas.fi/docs](https://kitsas.fi/docs)


## Tavoitteet

- helppokäyttöisyys
- tositteiden sähköinen käsittely pdf-muodossa
- sähköisen arkiston muodostaminen
- sisäänrakennettu laskutus
- muodostaan tuloslaskelman, taseen, tase-erittelyn

Kirjanpito on mahdollista tallentaa joko omalle tietokoneelle SQLite-muodossa, tai käyttää Kitsas Oy:n palvelinta (maksullinen palvelu), jolloin käytettävissä on myös suuri joukko lisätoimintoja.

## Vaatimukset
Kitsas käyttää [Qt-kirjastoa](https://qt.io) versio vähintään 6.4 (Kaikki ominaisuudet 6.8). Käytössä on mm. QtWidgets, QtPdf ja QtWebEngine -moduulit.

Zip-tiedostojen käsittelyyn käytetään [libzip](https://libzip.org)-kirjastoa.

Lataa ja asenna Qt-kirjastot osoitteesta https://qt.io/download.

Linuxissa poppler on helppo asentaa järjestelmään:

    sudo apt-get install libpoppler-qt5-1 libpoppler-qt5-dev

ja libzip

    sudo apt-get install libzip-dev

## Kääntäminen

Kitsas käyttää QMakea. Kääntäminen on helpointa tehdä [QtCreatorin](http://doc.qt.io/qtcreator/) ympäristössä. Komentorivillä kääntyy komennoilla

    qmake kitupiikki.pro && make qmake_all
    make

## Asentaminen macOS:lle

macOS-versiota ylläpitää [Atfos Oy](https://atfos.fi/).

Sovellus on digitaalisesti allekirjoitettu ja Applen
notarisoima. Se tukee sekä Apple Silicon- että
Intel-suorittimilla varustettuja Mac-tietokoneita.

### Asentaminen Homebrew'lla

Jos tietokoneellesi on asennettu [Homebrew](https://brew.sh/),
voit asentaa Kitsaan seuraavilla komennoilla:

```bash
brew tap atfos-oy/tap
brew trust --cask atfos-oy/tap/kitsas
brew install --cask atfos-oy/tap/kitsas
```

### Päivittäminen Homebrew'lla

```bash
brew update
brew upgrade --cask atfos-oy/tap/kitsas
```

### Asennuksen poistaminen Homebrew'lla

```bash
brew uninstall --cask atfos-oy/tap/kitsas
```

### Asentaminen levykuvasta (DMG)

1. Lataa `Kitsas.dmg` [julkaisusivulta](https://github.com/atfos-oy/kitupiikki/releases).
2. Avaa ladattu levykuva.
3. Vedä Kitsas Ohjelmat-kansioon (Applications).
4. Käynnistä Kitsas Ohjelmat-kansiosta.

### Tuki ja virheilmoitukset

macOS-versioon liittyvät virheilmoitukset ja kehitysehdotukset
voi jättää [GitHubin Issues-sivulle](https://github.com/atfos-oy/kitupiikki/issues).

Tämä muokattu macOS-versio on Atfos Oy:n itsenäisesti
ylläpitämä jakeluversio, eikä Kitsas Oy vastaa sen tuesta.

## Ylläpitäjä

Arto Hyvättinen <arto@kitsas.fi>

## Lisenssi

GNU General Public License 3 - katso [LICENSE](https://raw.githubusercontent.com/artoh/kitupiikki/master/LICENSE) seuraavilla lisenssin mukaisilla lisäehdoilla:

Jaettaessa muokatuksi ohjelmisto on

-  ohjelmisto merkittävä selkeästi muutetuksi
-  esitettävä selkeästi, ettei Kitsas Oy tarjoa mitään tukea muokatulle ohjelmistolle
- vältettävä käytettämästä Kitsas Oy:n nimeä muokatun ohjelmiston yhteydessä
