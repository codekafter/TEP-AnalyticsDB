INSERT INTO visit_documents (visit_id, document_type, doc_standard, document_xml, created_at) VALUES
(
    1,
    'INCIDENT_REPORT',
    'HL7-CDA',
    N'<ClinicalDocument standard="HL7-CDA" type="INCIDENT_REPORT">
        <ArrivalMode>Ambulance (EKAB)</ArrivalMode>
        <ChiefComplaint>Οξύ οπισθοστερνικό άλγος με αντανάκλαση στο αριστερό άνω άκρο</ChiefComplaint>
        <IncidentDetails>
            <OnsetTime>2026-12-07T07:45:00+02:00</OnsetTime>
            <Location>Home</Location>
        </IncidentDetails>
        <InitialVitals>
            <BloodPressure unit="mmHg">165/100</BloodPressure>
            <HeartRate unit="bpm">108</HeartRate>
            <SpO2 unit="%">95</SpO2>
        </InitialVitals>
    </ClinicalDocument>',
    '2026-12-07 08:25:00 +02:00'
),
(
    1,
    'OUTCOME_SUMMARY',
    'HL7-CDA',
    N'<ClinicalDocument standard="HL7-CDA" type="OUTCOME_SUMMARY">
        <DispositionCode>INPATIENT</DispositionCode>
        <ClinicalConditionAtExit>Σταθεροποιημένος αιμοδυναμικά, μείωση άλγους</ClinicalConditionAtExit>
        <Destination>
            <Facility>Same Hospital</Facility>
            <Ward>Καρδιολογική Κλινική</Ward>
        </Destination>
        <ProceduresPerformed>
            <Procedure>12-lead ECG</Procedure>
            <Procedure>Troponin I</Procedure>
        </ProceduresPerformed>
    </ClinicalDocument>',
    '2026-12-07 14:40:00 +02:00'
),
(
    2,
    'INCIDENT_REPORT',
    'HL7-CDA',
    N'<ClinicalDocument standard="HL7-CDA" type="INCIDENT_REPORT">
        <ArrivalMode>Walk-in</ArrivalMode>
        <ChiefComplaint>Έντονη κεφαλαλγία από το πρωί</ChiefComplaint>
        <InitialVitals>
            <BloodPressure unit="mmHg">148/92</BloodPressure>
            <HeartRate unit="bpm">82</HeartRate>
            <SpO2 unit="%">99</SpO2>
        </InitialVitals>
    </ClinicalDocument>',
    '2026-12-07 10:20:00 +02:00'
),
(
    2,
    'DISCHARGE_INSTRUCTIONS',
    'HL7-CDA',
    N'<ClinicalDocument standard="HL7-CDA" type="DISCHARGE_INSTRUCTIONS">
        <Medications>
            <Drug name="Paracetamol" dosage="500 mg" frequency="Every 8 hours PRN" duration="3 days" />
        </Medications>
        <ActivityRestrictions>Αποφυγή έντονης καταπόνησης για 24 ώρες και τακτική μέτρηση ΑΠ.</ActivityRestrictions>
        <FollowUpPlan>
            <Clinic>Παθολογικό Εξωτερικό Ιατρείο</Clinic>
            <RecommendedTimeframe>Within 7 days</RecommendedTimeframe>
        </FollowUpPlan>
        <WarningSigns>Επιστροφή στα ΤΕΠ εάν εμφανιστεί θωρακικό άλγος, διπλωπία ή ΑΠ &gt; 180/110 mmHg.</WarningSigns>
    </ClinicalDocument>',
    '2026-12-07 12:10:00 +02:00'
),
(
    4,
    'INCIDENT_REPORT',
    'HL7-CDA',
    N'<ClinicalDocument standard="HL7-CDA" type="INCIDENT_REPORT">
        <ArrivalMode>Private Vehicle</ArrivalMode>
        <ChiefComplaint>Οξύ κοιλιακό άλγος στον δεξιό λαγόνιο βόθρο με ναυτία</ChiefComplaint>
        <InitialVitals>
            <BloodPressure unit="mmHg">130/80</BloodPressure>
            <HeartRate unit="bpm">96</HeartRate>
            <SpO2 unit="%">98</SpO2>
            <Temperature unit="C">37.9</Temperature>
        </InitialVitals>
    </ClinicalDocument>',
    '2026-12-08 01:28:00 +02:00'
),
(
    4,
    'OUTCOME_SUMMARY',
    'HL7-CDA',
    N'<ClinicalDocument standard="HL7-CDA" type="OUTCOME_SUMMARY">
        <DispositionCode>INPATIENT</DispositionCode>
        <ClinicalConditionAtExit>Επιβεβαιωμένη οξεία σκωληκοειδίτιδα, προεγχειρητική προετοιμασία</ClinicalConditionAtExit>
        <Destination>
            <Facility>Same Hospital</Facility>
            <Ward>Α Χειρουργική Κλινική</Ward>
        </Destination>
    </ClinicalDocument>',
    '2026-12-08 06:50:00 +02:00'
);