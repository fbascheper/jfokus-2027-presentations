import { withNativeFederation, share } from '@angular-architects/native-federation/config';
const cfg = { singleton: true, strictVersion: true, requiredVersion: 'auto' };
// Publish every Angular entry point, so host and remotes always share one Angular instance.
const angular = { ...cfg, includeSecondaries: { keepAll: true } };

export default withNativeFederation({
  name: 'mfe-crowd-vote',
  exposes: {
    './Component': './projects/mfe-crowd-vote/src/app/audience-live-screen/audience-live-screen.ts',
  },
  shared: share({
    '@angular/core': angular,
    '@angular/common': angular,
    '@angular/common/http': cfg,
    '@angular/platform-browser': angular,
    '@angular/router': angular,
    '@angular/forms': angular,
    '@angular/compiler': angular,
    rxjs: cfg,
    'apollo-angular': cfg,
    '@apollo/client': cfg,
    graphql: cfg,
  }),
  skip: ['crossws', 'graphql-ws', 'qrcode', '@angular/platform-server'],
  features: { denseExternals: true },
});
