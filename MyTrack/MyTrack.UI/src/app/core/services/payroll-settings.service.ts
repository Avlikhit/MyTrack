import { Injectable } from '@angular/core';
import { HttpClient } from '@angular/common/http';
import { Observable } from 'rxjs';

import { PayrollSettings } from '../models/payroll-settings.model';
import { UpdatePayrollSettingsRequest } from '../models/update-payroll-settings-request.model';
import { environment } from '../../../environments/environment';


@Injectable({
  providedIn: 'root'
})
export class PayrollSettingsService {
  private readonly apiUrl = `${environment.apiUrl}/payroll-settings`;

  constructor(private http: HttpClient) { }

  get(): Observable<PayrollSettings> {
    return this.http.get<PayrollSettings>(this.apiUrl);
  }

  update(request: UpdatePayrollSettingsRequest): Observable<PayrollSettings> {
    return this.http.put<PayrollSettings>(this.apiUrl, request);
  }
}
