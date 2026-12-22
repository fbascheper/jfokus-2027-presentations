import { Component, ChangeDetectionStrategy } from '@angular/core';
import { AudienceLiveScreenComponent } from './audience-live-screen/audience-live-screen';

@Component({
  selector: 'app-mfe-crowd-vote',
  imports: [AudienceLiveScreenComponent],
  changeDetection: ChangeDetectionStrategy.Eager,
  template: '<app-audience-live-screen />',
})
export class RemoteAppComponent {}
