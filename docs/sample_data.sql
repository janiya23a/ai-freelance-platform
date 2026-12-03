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

INSERT INTO ai_skill (skill_id, skill_name, category) VALUES
(1,  'Scikit-learn',             'Machine Learning'),
(2,  'TensorFlow',               'Deep Learning'),
(3,  'PyTorch',                  'Deep Learning'),
(4,  'Hugging Face Transformers','NLP'),
(5,  'spaCy',                    'NLP'),
(6,  'OpenCV',                   'Computer Vision'),
(7,  'YOLO Object Detection',    'Computer Vision'),
(8,  'Prompt Engineering',       'Generative AI'),
(9,  'LLM Fine-tuning',          'Generative AI'),
(10, 'Pandas and NumPy',         'Data Analytics'),
(11, 'Power BI',                 'Data Analytics'),
(12, 'Time Series Forecasting',  'Machine Learning');

INSERT INTO ai_service (service_id, service_name, category, base_price, description) VALUES
(1,  'Predictive Modeling',               'Machine Learning', 300.00, 'Build and validate predictive ML models on business data'),
(2,  'Deep Learning Model Development',   'Deep Learning',    500.00, 'Design and train custom neural networks'),
(3,  'Text Summarization',                'NLP',              250.00, 'Automatic summarization of documents and reports'),
(4,  'Chatbot Development',               'NLP',              400.00, 'Conversational assistants for customer support'),
(5,  'Object Detection',                  'Computer Vision',  450.00, 'Detect and locate objects in images and video'),
(6,  'Generative AI Content Solutions',   'Generative AI',    350.00, 'Text and image generation workflows for marketing'),
(7,  'Data Visualization and Dashboards', 'Data Analytics',   200.00, 'Interactive dashboards and KPI reporting'),
(8,  'LLM Fine-tuning',                   'Generative AI',    800.00, 'Adapt large language models to a specific domain'),
(9,  'Data Cleaning and Preparation',     'Data Analytics',   150.00, 'Clean, label and prepare datasets for modelling'),
(10, 'Image Recognition',                 'Computer Vision',  350.00, 'Classify images into categories');

INSERT INTO freelancer_skill (freelancer_id, skill_id, proficiency, years_experience) VALUES
(1,  1,  'Expert',       5),
(1,  12, 'Intermediate', 3),
(2,  4,  'Expert',       4),
(2,  8,  'Intermediate', 2),
(3,  6,  'Expert',       5),
(3,  7,  'Expert',       3),
(4,  10, 'Expert',       6),
(4,  11, 'Intermediate', 3),
(5,  2,  'Intermediate', 3),
(5,  3,  'Intermediate', 2),
(6,  3,  'Expert',       5),
(6,  6,  'Intermediate', 3),
(7,  4,  'Intermediate', 2),
(7,  5,  'Expert',       4),
(8,  9,  'Expert',       3),
(8,  8,  'Expert',       3),
(9,  1,  'Intermediate', 3),
(9,  10, 'Intermediate', 4),
(10, 9,  'Expert',       4),
(10, 4,  'Expert',       5),
(11, 11, 'Expert',       4),
(11, 10, 'Expert',       3),
(12, 12, 'Expert',       6),
(12, 1,  'Expert',       5);

INSERT INTO freelancer_service (freelancer_id, service_id, offered_price) VALUES
(1,  1,  350.00),
(2,  4,  420.00),
(3,  5,  480.00),
(4,  7,  220.00),
(5,  2,  520.00),
(6,  10, 380.00),
(7,  3,  260.00),
(8,  6,  370.00),
(9,  9,  160.00),
(10, 8,  850.00),
(11, 7,  210.00),
(12, 1,  320.00);

INSERT INTO project (project_id, client_id, service_id, title, description, budget, posted_date, deadline, status) VALUES
(1,  1,  1,    'Customer Churn Prediction Model',      'Predict which subscribers will cancel within 90 days using usage history.',   1200.00, '2026-01-10', '2026-02-28', 'Completed'),
(2,  2,  4,    'Sinhala and English Support Chatbot',  'Customer support chatbot for an online retail website.',                      2500.00, '2026-01-15', '2026-03-15', 'Completed'),
(3,  3,  5,    'Product Defect Detection',             'Detect surface defects on factory line images in real time.',                 3000.00, '2026-02-01', '2026-04-10', 'Completed'),
(4,  4,  7,    'Sales Dashboard and Analytics',        'Interactive sales and inventory dashboard for management.',                    900.00, '2026-02-10', '2026-03-20', 'Completed'),
(5,  5,  6,    'Marketing Content Generator',          'Generate social media captions and ad copy from product data.',               1500.00, '2026-03-01', '2026-12-15', 'Completed'),
(6,  6,  10,   'Tea Leaf Image Classifier',            'Classify tea leaf grades from photos taken in the field.',                    1800.00, '2026-03-10', '2026-12-20', 'Completed'),
(7,  7,  3,    'Legal Document Summarization Tool',    'Summarize long legal documents into short briefs.',                           1100.00, '2026-04-05', '2026-12-10', 'In Progress'),
(8,  8,  1,    'Demand Forecasting Model',             'Forecast weekly product demand for 200 SKUs.',                                2200.00, '2026-04-20', '2026-12-30', 'In Progress'),
(9,  9,  8,    'Fine-tune LLM for Legal Q&A',          'Fine-tune an open LLM to answer questions on contract law.',                  4000.00, '2026-05-02', '2027-01-15', 'In Progress'),
(10, 10, 5,    'Safety Equipment Detection System',    'Detect missing helmets and vests on construction site cameras.',              1300.00, '2026-05-15', '2027-01-20', 'In Progress'),
(11, 1,  NULL, 'Customer Review Sentiment Analysis',   'Classify customer reviews as positive, neutral or negative.',                  800.00, '2026-11-01', '2027-01-31', 'Open'),
(12, 3,  6,    'AI Image Generation for Ads',          'Generate product advert visuals with a diffusion model workflow.',            1600.00, '2026-11-10', '2027-02-15', 'Open');

INSERT INTO project_skill (project_id, skill_id, min_proficiency) VALUES
(1,  1,  'Expert'),
(1,  10, 'Intermediate'),
(2,  4,  'Intermediate'),
(2,  5,  'Intermediate'),
(3,  6,  'Expert'),
(3,  7,  'Intermediate'),
(4,  10, 'Intermediate'),
(4,  11, 'Intermediate'),
(5,  8,  'Intermediate'),
(5,  4,  'Intermediate'),
(6,  3,  'Intermediate'),
(6,  6,  'Intermediate'),
(7,  4,  'Expert'),
(8,  12, 'Expert'),
(8,  1,  'Intermediate'),
(9,  9,  'Expert'),
(9,  8,  'Intermediate'),
(10, 7,  'Expert'),
(11, 4,  'Intermediate');