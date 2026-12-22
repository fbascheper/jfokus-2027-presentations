import { withNativeFederation, share } from '@angular-architects/native-federation/config';
const cfg = { singleton: true, strictVersion: true, requiredVersion: 'auto' };
// Publish every Angular entry point, so host and remotes always share one Angular instance.
const angular = { ...cfg, includeSecondaries: { keepAll: true } };

export default withNativeFederation({
  name: 'mfe-spotlight',
  exposes: {
    './Component':
      './projects/mfe-spotlight/src/app/graphql-client-spotlight/graphql-client-spotlight.ts',
  },
  shared: share({
    '@angular/core': angular,
    '@angular/common': angular,
    '@angular/common/http': cfg,
    '@angular/platform-browser': angular,
    '@angular/compiler': angular,
    rxjs: cfg,
  }),
  skip: ['crossws', 'graphql-ws', '@angular/platform-server'],
  features: { denseExternals: true },
});
