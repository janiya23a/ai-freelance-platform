USE ai_freelance_db;

INSERT INTO client (client_id, org_name, contact_name, email, phone, country, joined_date, account_status) VALUES
(1,  'Lanka AI Labs',          'Nimali Perera',      'nimali@lankaailabs.example',      '+94 11 234 5601', 'Sri Lanka', '2025-06-12', 'Active'),
(2,  'Ceylon Retail Group',    'Ravindu Fernando',   'ravindu@ceylonretail.example',    '+94 11 234 5602', 'Sri Lanka', '2025-07-03', 'Active'),
(3,  'Island Manufacturing',   'Sajith Kumara',      'sajith@islandmfg.example',        '+94 11 234 5603', 'Sri Lanka', '2025-07-21', 'Active'),
(4,  'Serendib Analytics',     'Dinushi Amarasinghe','dinushi@serendiban.example',      '+94 11 234 5604', 'Sri Lanka', '2025-08-09', 'Active'),
(5,  'BrightMark Agency',      'Thilina Rathnayake', 'thilina@brightmark.example',      '+94 11 234 5605', 'Sri Lanka', '2025-09-14', 'Active'),
(6,  'Green Leaf Exports',     'Madhavi Peiris',     'madhavi@greenleaf.example',       '+94 11 234 5606', 'Sri Lanka', '2025-10-02', 'Active'),
(7,  'LegalEase Partners',     'Harsha Wijesinghe',  'harsha@legalease.example',        '+94 11 234 5607', 'Sri Lanka', '2025-10-27', 'Active'),
(8,  'SupplyChain Hub',        'Yasodha Liyanage',   'yasodha@supplyhub.example',       '+94 11 234 5608', 'Sri Lanka', '2025-11-15', 'Active'),
(9,  'Nova Legal Tech',        'Priya Nair',         'priya@novalegaltech.example',     '+91 80 4000 1209','India',     '2025-12-05', 'Active'),
(10, 'SafeSite Solutions',     'Daniel Whitmore',    'daniel@safesite.example',         '+44 20 7946 0110','United Kingdom','2026-01-18','Active');

INSERT INTO freelancer (freelancer_id, full_name, email, phone, country, hourly_rate, bio, joined_date, account_status) VALUES
(1,  'Kasun Fernando',         'kasun.f@freelance.example',   '+94 77 100 0001', 'Sri Lanka',      35.00, 'ML engineer focused on predictive modelling and churn analysis.',          '2025-05-20', 'Active'),
(2,  'Tharushi Silva',         'tharushi.s@freelance.example','+94 77 100 0002', 'Sri Lanka',      40.00, 'NLP developer building chatbots and text classifiers.',                    '2025-05-28', 'Active'),
(3,  'Dilshan Perera',         'dilshan.p@freelance.example', '+94 77 100 0003', 'Sri Lanka',      45.00, 'Computer vision specialist: object detection and defect inspection.',      '2025-06-10', 'Active'),
(4,  'Ishara Jayawardena',     'ishara.j@freelance.example',  '+94 77 100 0004', 'Sri Lanka',      25.00, 'Data analyst building dashboards in Power BI and Python.',                 '2025-06-25', 'Active'),
(5,  'Nethmi Rajapaksha',      'nethmi.r@freelance.example',  '+94 77 100 0005', 'Sri Lanka',      30.00, 'Deep learning practitioner with TensorFlow and PyTorch.',                  '2025-07-14', 'Active'),
(6,  'Chamara Wickramasinghe', 'chamara.w@freelance.example', '+94 77 100 0006', 'Sri Lanka',      50.00, 'Senior deep learning engineer, image classification and model deployment.', '2025-07-30', 'Active'),
(7,  'Sachini Gunasekara',     'sachini.g@freelance.example', '+94 77 100 0007', 'Sri Lanka',      38.00, 'NLP engineer: summarization, spaCy pipelines, Hugging Face.',              '2025-08-18', 'Active'),
(8,  'Ruwan Bandara',          'ruwan.b@freelance.example',   '+94 77 100 0008', 'Sri Lanka',      42.00, 'Generative AI developer: prompt engineering and LLM applications.',        '2025-09-02', 'Active'),
(9,  'Anjali Menon',           'anjali.m@freelance.example',  '+91 98 100 0009', 'India',          28.00, 'Data scientist with ML and data cleaning experience.',                     '2025-09-21', 'Active'),
(10, 'Oliver Grant',           'oliver.g@freelance.example',  '+44 7700 900010', 'United Kingdom', 60.00, 'LLM fine-tuning and NLP consultant.',                                      '2025-10-11', 'Active'),
(11, 'Hasini De Silva',        'hasini.d@freelance.example',  '+94 77 100 0011', 'Sri Lanka',      27.00, 'BI developer and data visualization expert.',                              '2025-11-04', 'Active'),
(12, 'Lahiru Senanayake',      'lahiru.s@freelance.example',  '+94 77 100 0012', 'Sri Lanka',      48.00, 'Forecasting and time series modelling specialist.',                        '2025-11-26', 'Active');