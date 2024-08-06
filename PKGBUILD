# Maintainer: Henry-ZHR <henry-zhr@qq.com>
_pkgname=unidbg-fetch-qsign
pkgname=${_pkgname}-bin
pkgver=1.2.2
pkgrel=1
arch=('any')
backup=('etc/unidbg-fetch-qsign')
depends=('java-runtime>=8' 'bash')
conflicts=(${_pkgname})
provides=(${_pkgname})
source=(
  "${_pkgname}-${pkgver}.zip"
  "${_pkgname}.sh"
  "${_pkgname}-sysusers.conf"
  "${_pkgname}.service"
)
sha512sums=('0b87943c2909738a5d38e0c37ab617e77904c040fc63bdaf79bf290dd23b9fe35d0d87a4f81b6e809a25f1c04201f6003d2d72d335e87451bbbb11ea84ed3560'
            '35cbadb2aaf4058e0c11e47423511c2f82198d8588b546047064ab3e3c755af846c63075737073eea11c0b88b45311e82c3adfd2abbe8e39405bf47f40a5921e'
            'f60c6f73c2f695fdb69313ff1582c62f58d5cb0d1aa4268bea7300c9702ab0fce451f08254b6fee2511fe5000f9feb449eba5868c872fd78ecf325bdd2c95cfb'
            '555acbc82bd7942befc5b33d44699f1dd4e55a677b82db794f0804665ab3ec8658abdf4c9f87379fa71110fb97d3182b6f45ec638f113377a82e924d61ea3a38')
options=(!strip)

package() {
  install -Dm755 "${_pkgname}.sh" "${pkgdir}/usr/bin/${_pkgname}"
  install -Dm644 "${_pkgname}-sysusers.conf" "${pkgdir}/usr/lib/sysusers.d/${_pkgname}.conf"
  install -Dm644 "${_pkgname}.service" "${pkgdir}/usr/lib/systemd/system/${_pkgname}.service"

  cd "${_pkgname}-${pkgver}"
  install -Dm644 -t "${pkgdir}/usr/share/java/${_pkgname}/" lib/*.jar
  install -d "${pkgdir}/usr/share/${_pkgname}"
  cp -r txlib "${pkgdir}/usr/share/${_pkgname}"
}
