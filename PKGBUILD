# Modified from AUR amduprof

pkgname=(amduprof amdpowerprofiler-dkms)
pkgver=6.0.1520
pkgrel=1
pkgdesc='AMD uProf performance analysis tool-suite'
arch=('x86_64')
url='https://developer.amd.com/amd-uprof/'
license=('custom')
depends=(bash)
makedepends=(rdfind)
optdepends=('dkms: For AMDPowerProfiler')
options=('staticlibs' '!strip' 'libtool')
source=(
  "local://AMDuProf_Linux_x64_${pkgver}.tar.bz2"
  'amd-uprof.desktop'
)
md5sums=(
  'd917c4397acca44ea328b48ba57d79af'
  'SKIP'
)

package_amduprof() {
  local -r prefix=/opt/amduprof
  mkdir -p "${pkgdir}${prefix}"
  cp -dr "${srcdir}/AMDuProf_Linux_x64_${pkgver}/"* "${pkgdir}${prefix}"

  install -Dm644 -t "${pkgdir}/usr/share/applications" amd-uprof.desktop

  install -d "${pkgdir}"/usr/{bin,share/man/man1}
  ln -s "${prefix}"/bin/{AMDProfilerService,AMDuProf,AMDuProfCLI} "${pkgdir}/usr/bin"
  ln -s "${prefix}"/bin/Help/man1/{AMDProfilerService,AMDuProfCLI-{collect,compare,info,profile,report,timechart,translate}}.1.gz "${pkgdir}/usr/share/man/man1"

  rm -f "${pkgdir}${prefix}"/bin/AMDPowerProfiler{Driver.sh,DriverSource.tar.gz,Version}

  rdfind -makehardlinks true "${pkgdir}"
}

package_amdpowerprofiler-dkms() {
  install -d "${pkgdir}/usr/src"
  tar -x --no-same-owner -f "AMDuProf_Linux_x64_${pkgver}/bin/AMDPowerProfilerDriverSource.tar.gz" -C "${pkgdir}/usr/src"
}
