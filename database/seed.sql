-- Museora SQLite Seed Data
-- Project ID: 2526J0837
-- Authentic educational content with special emphasis on Tamil Nadu & Indian heritage

-- ==========================================
-- 1. HERITAGE CATEGORIES (10)
-- ==========================================
INSERT OR IGNORE INTO heritage_categories (id, name, name_ta, description, icon_name, color_hex, display_order) VALUES
('cat_sculptures', 'Ancient Sculptures', 'பண்டைய சிற்பங்கள்', 'Stone, bronze, and terracotta sculptures showcasing Chola, Pallava, Gandhara, and classical traditions.', 'account_balance', '#795548', 1),
('cat_paintings', 'Traditional Paintings', 'பாரம்பரிய ஓவியங்கள்', 'Tanjore gold-leaf art, Ajanta murals, Chola frescoes, and miniature court paintings.', 'palette', '#B85C38', 2),
('cat_coins', 'Historical Coins', 'வரலாற்று நாணயங்கள்', 'Punch-marked silver karshapanas, Sangam Chera-Chola-Pandya coins, Gupta dinars, and Roman trade coins.', 'monetization_on', '#C49A45', 3),
('cat_pottery', 'Pottery & Ceramics', 'மட்பாண்டங்கள்', 'Keeladi black-and-red ware, Indus painted pottery, rouletted ware, and terracotta urns.', 'coffee', '#8D6E63', 4),
('cat_manuscripts', 'Manuscripts & Epigraphy', 'ஓலைச்சுவடிகள்', 'Palm-leaf Sangam manuscripts, copper-plate grants, and Ashokan or Tamil-Brahmi inscriptions.', 'menu_book', '#6D4C41', 5),
('cat_textiles', 'Traditional Textiles', 'பாரம்பரிய நெசவு', 'Kanchipuram silk, Kalamkari, Banarasi brocade, and Muslin weaving traditions.', 'checkroom', '#A1887F', 6),
('cat_instruments', 'Musical Instruments', 'இசைக் கருவிகள்', 'Yazh, Veena, Mridangam, Nadaswaram, and classical Indian percussion and string instruments.', 'music_note', '#C49A45', 7),
('cat_architecture', 'Temple Architecture', 'கோவில் கட்டிடக்கலை', 'Dravidian vimanas, Pallava rock-cut rathas, Chola Brihadeeswarar stone engineering, and Nagara shikharas.', 'temple_hindu', '#795548', 8),
('cat_tamil', 'Tamil Cultural Heritage', 'தமிழ் பண்பாட்டு மரபு', 'Sangam literature, Keeladi urban civilization, heroic stones (Nadukal), and classical Tamil arts.', 'auto_stories', '#B85C38', 9),
('cat_indian', 'Indian Civilization', 'இந்திய நாகரிகம்', 'Indus Valley urban planning, Mauryan pillars, Gupta golden age, and pan-Indian heritage.', 'public', '#5D4037', 10);

-- ==========================================
-- 2. MUSEUMS (10)
-- ==========================================
INSERT OR IGNORE INTO museums (id, name, name_ta, location, country, region, established_year, historical_background, important_collections, cultural_significance, image_asset, image_attribution, source_reference, is_featured, is_verified, notes_label) VALUES
('mus_chennai', 'Government Museum, Chennai', 'அரசு அருங்காட்சியகம், சென்னை', 'Egmore, Chennai, Tamil Nadu', 'India', 'Tamil Nadu', '1851',
 'Established in 1851 in Egmore, Chennai, the Government Museum is one of the oldest museums in India. Its Indo-Saracenic red-brick complex houses vast archaeological and numismatic treasures from South India.',
 'Chola Bronze Gallery (Nataraja, Ardhanarisvara), Amaravati Buddhist marbles, Pallava and Pandya stone sculptures, prehistoric Adichanallur and Keeladi finds, and numismatics.',
 'Preserves the world-renowned Chola bronze casting tradition (lost-wax / Madhuchista Vidhana) and serves as a primary repository for Tamil Nadu archaeology.',
 'assets/images/museum_chennai.png', 'Original Museora Architectural Illustration', 'Government Museum Chennai Official Archives & Archaeological Survey of India', 1, 1, 'Verified Historical Profile'),

('mus_delhi', 'National Museum, New Delhi', 'தேசிய அருங்காட்சியகம், புது டெல்லி', 'Janpath, New Delhi', 'India', 'North India', '1949',
 'Inaugurated in 1949 following an exhibition of Indian art at Burlington House in London, the National Museum serves as India''s premier national repository of heritage spanning five millennia.',
 'Harappan civilization artifacts (Dancing Girl replica/studies, Pashupati seal), Mauryan and Gupta sculptures, Chola bronzes, Central Asian antiquities, and illuminated manuscripts.',
 'Connects regional Indian traditions into a unified 5,000-year chronological narrative of South Asian art, craft, and civilization.',
 'assets/images/museum_delhi.png', 'Original Museora Architectural Illustration', 'National Museum New Delhi Curatorial Publications', 1, 1, 'Verified Historical Profile'),

('mus_kolkata', 'Indian Museum, Kolkata', 'இந்திய அருங்காட்சியகம், கொல்கத்தா', 'Jawaharlal Nehru Road, Kolkata, West Bengal', 'India', 'East India', '1814',
 'Founded in 1814 by the Asiatic Society of Bengal under Nathaniel Wallich, the Indian Museum is the oldest and largest multipurpose museum in India and the Asia-Pacific region.',
 'Bharhut Stupa railings, Gandhara sculptures, Ashokan Lion Capital casts, Egyptian mummy, fossil collections, and Mughal miniature paintings.',
 'Pioneered systematic museum curation and archaeological preservation in the Indian subcontinent.',
 'assets/images/museum_kolkata.png', 'Original Museora Architectural Illustration', 'Indian Museum Kolkata & Asiatic Society Records', 1, 1, 'Verified Historical Profile'),

('mus_salarjung', 'Salar Jung Museum, Hyderabad', 'சாலார் ஜங் அருங்காட்சியகம், ஹைதராபாத்', 'Dar-ul-Shifa, Hyderabad, Telangana', 'India', 'Deccan', '1951',
 'Built around the extraordinary personal collection of Nawab Mir Yousuf Ali Khan (Salar Jung III), former Prime Minister of Hyderabad, opened to the public in 1951.',
 'Veiled Rebecca marble sculpture, Bidriware, Deccani miniature paintings, jade daggers, European clocks, and rare Arabic and Persian manuscripts.',
 'Demonstrates cross-cultural artistic exchange between Deccan India, Persia, East Asia, and Europe.',
 'assets/images/museum_salarjung.png', 'Original Museora Architectural Illustration', 'Salar Jung Museum Board Curatorial Guide', 1, 1, 'Verified Historical Profile'),

('mus_thanjavur', 'Thanjavur Art Gallery & Palace Museum', 'தஞ்சாவூர் கலைக்கூடம்', 'Thanjavur Maratha Palace, Tamil Nadu', 'India', 'Tamil Nadu', '1951',
 'Housed within the historic Nayak and Maratha palace complex in Thanjavur, the Rajaraja Chola Art Gallery preserves masterpieces from the heartland of the Chola Empire.',
 'Early and middle Chola bronze icons, Pallava and Chola granite sculptures, Tanjore gold-leaf paintings, and Saraswathi Mahal palm-leaf manuscripts.',
 'Stands at the epicenter of Chola temple patronage, Carnatic music, Bharatanatyam, and classical Tamil scholarship.',
 'assets/images/museum_thanjavur.png', 'Original Museora Architectural Illustration', 'Tamil Nadu Department of Archaeology & Saraswathi Mahal Library', 1, 1, 'Verified Historical Profile'),

('mus_madurai', 'Gandhi Memorial & Madurai Heritage Museum', 'காந்தி நினைவு அருங்காட்சியகம், மதுரை', 'Tamukkam Palace, Madurai, Tamil Nadu', 'India', 'Tamil Nadu', '1959',
 'Located in the 17th-century Rani Mangammal Palace in Madurai, this museum documents India''s freedom struggle alongside regional Pandya and Sangam-era heritage.',
 'Historical photographs, khadi heritage, Madurai Nayak architectural fragments, and educational exhibits on Tamil Nadu cultural history.',
 'Preserves both the historic Nayak palace architecture and the civic memory of modern Indian history.',
 'assets/images/museum_madurai.png', 'Original Museora Architectural Illustration', 'Madurai Museum Curatorial Records', 0, 1, 'Verified Historical Profile'),

('mus_keeladi', 'Keeladi Site Museum', 'கீழடி அருங்காட்சியகம்', 'Keeladi, Sivaganga District, Tamil Nadu', 'India', 'Tamil Nadu', '2023',
 'Opened to showcase finds from the Tamil Nadu State Department of Archaeology excavations along the Vaigai River valley, dating back to the 6th century BCE.',
 'Tamil-Brahmi inscribed potsherds, black-and-red ware, terracotta ring wells, carnelian beads, ivory dice, and weaving spindle whorls.',
 'Provides archaeological evidence of a literate, urban Sangam-era Tamil civilization with active trade links.',
 'assets/images/museum_keeladi.png', 'Original Museora Architectural Illustration', 'Tamil Nadu State Department of Archaeology (Keeladi Excavation Reports)', 1, 1, 'Verified Historical Profile'),

('mus_british', 'The British Museum', 'பிரிட்டிஷ் அருங்காட்சியகம்', 'Bloomsbury, London', 'United Kingdom', 'Europe', '1753',
 'Founded in 1753 largely on the collections of Sir Hans Sloane, the British Museum is a major global museum of human history, art, and culture.',
 'Rosetta Stone, Parthenon sculptures, Assyrian Lion Hunt reliefs, Amaravati sculptures, and ancient Egyptian and Mesopotamian antiquities.',
 'Enables comparative study of ancient world civilizations—Egyptian, Mesopotamian, Greek, and South Asian—side by side.',
 'assets/images/museum_british.png', 'Original Museora Architectural Illustration', 'The British Museum Collection Online', 1, 1, 'Verified Historical Profile'),

('mus_louvre', 'Musée du Louvre', 'லூவ்ர் அருங்காட்சியகம்', 'Rue de Rivoli, Paris', 'France', 'Europe', '1793',
 'Originally a medieval fortress and royal palace, the Louvre opened as a public museum in 1793 during the French Revolution and is the world''s most-visited art museum.',
 'Mona Lisa, Winged Victory of Samothrace, Code of Hammurabi, Venus de Milo, and Islamic and Near Eastern antiquities.',
 'Models modern public museum curation, conservation science, and universal access to world heritage.',
 'assets/images/museum_louvre.png', 'Original Museora Architectural Illustration', 'Musée du Louvre Curatorial Archives', 1, 1, 'Verified Historical Profile'),

('mus_met', 'The Metropolitan Museum of Art', 'மெட்ரோபாலிட்டன் கலை அருங்காட்சியகம்', 'Fifth Avenue, New York', 'United States', 'North America', '1870',
 'Founded in 1870 to bring art and art education to the public, The Met spans over 5,000 years of art from every corner of the globe.',
 'Temple of Dendur, South and Southeast Asian bronze sculptures, medieval European armor, and Islamic calligraphy and textiles.',
 'Demonstrates global conservation standards and open-access digital heritage education.',
 'assets/images/museum_met.png', 'Original Museora Architectural Illustration', 'The Metropolitan Museum of Art Open Access', 0, 1, 'Verified Historical Profile');

-- ==========================================
-- 3. CULTURAL ARTIFACTS (Part 1: 1-20)
-- ==========================================
INSERT OR IGNORE INTO cultural_artifacts (id, museum_id, category_id, title, title_ta, historical_period, origin, material, description, cultural_significance, interesting_facts, image_asset, image_attribution, source_reference, is_artifact_of_day) VALUES
('art_01', 'mus_chennai', 'cat_sculptures', 'Chola Bronze Nataraja', 'சோழர் கால நடராஜர் வெண்கலச் சிலை', 'Chola Period (10th–11th Century CE)', 'Tiruvelangadu / Thanjavur Region, Tamil Nadu', 'Panchaloha Bronze (Lost-wax cast)',
 'Iconic bronze sculpture of Shiva as Lord of the Cosmic Dance (Ananda Tandava), framed by a flaming aureole (prabhamandala) and balanced upon Apasmara.',
 'Masterpiece of Chola metallurgy and iconography symbolizing creation, preservation, and transformation in Tamil Saivite philosophy.',
 'Cast using the solid lost-wax (Madhuchista Vidhana) technique, making each Chola bronze completely unique because the clay mold is broken after casting.',
 'assets/images/art_nataraja.png', 'Original Museora Cultural Illustration', 'Government Museum Chennai Bronze Gallery', 1),

('art_02', 'mus_chennai', 'cat_sculptures', 'Ardhanarisvara Bronze', 'அர்த்தநாரீஸ்வரர் வெண்கலச் சிலை', 'Early Chola Period (10th Century CE)', 'Tiruvengadu, Tamil Nadu', 'Bronze',
 'A graceful composite sculpture uniting masculine and feminine divine forms in a single balanced posture (tribhanga).',
 'Illustrates philosophical harmony and anatomical mastery achieved by early Chola guild sculptors.',
 'Notice how the right side displays masculine ornaments and drapery while the left side features delicate feminine jewelry.',
 'assets/images/art_sculpture.png', 'Original Museora Cultural Illustration', 'Government Museum Chennai Archives', 0),

('art_03', 'mus_chennai', 'cat_sculptures', 'Amaravati Stupa Medallion', 'அமராவதி சிற்பப் பதக்கம்', 'Satavahana Period (2nd Century CE)', 'Amaravati, Andhra Pradesh', 'Palnad Limestone',
 'Intricately carved limestone relief depicting scenes from the life of the Buddha and lotus-petal medallions.',
 'Represents the zenith of early South Indian Buddhist narrative stone carving.',
 'The Government Museum Chennai houses one of the largest collections of Amaravati marbles outside London.',
 'assets/images/art_sculpture.png', 'Original Museora Cultural Illustration', 'Government Museum Chennai Amaravati Gallery', 0),

('art_04', 'mus_chennai', 'cat_pottery', 'Adichanallur Burial Urn', 'ஆதிச்சநல்லூர் முதுமக்கள் தாழி', 'Iron Age / Megalithic (c. 1000–500 BCE)', 'Adichanallur, Thoothukudi, Tamil Nadu', 'Coarse Red & Black Terracotta',
 'Large pear-shaped funerary urn crafted from thick fired clay, often accompanied by iron implements and black-and-red ware bowls.',
 'Demonstrates early Iron Age burial customs and advanced ceramic kiln technology in ancient Tamilagam.',
 'Excavations at Adichanallur revealed gold diadems, bronze vessels, and paddy husks inside these massive urns.',
 'assets/images/art_pottery.png', 'Original Museora Cultural Illustration', 'ASI & Government Museum Chennai Prehistoric Gallery', 0),

('art_05', 'mus_keeladi', 'cat_pottery', 'Keeladi Tamil-Brahmi Potsherd', 'கீழடி தமிழ்-பிராமி பானை ஓடு', 'Sangam Era (c. 6th–3rd Century BCE)', 'Keeladi, Sivaganga, Tamil Nadu', 'Black-and-Red Ware Ceramic',
 'Fragment of fine black-and-red ware pottery bearing incised Tamil-Brahmi script names such as Kuviiran and Aadhan.',
 'Proves widespread everyday literacy among common citizens in the Vaigai River civilization during the Sangam period.',
 'Over a thousand inscribed potsherds have been unearthed in the Keeladi cluster, transforming timelines of South Indian literacy.',
 'assets/images/art_pottery.png', 'Original Museora Cultural Illustration', 'TN State Dept of Archaeology Keeladi Report', 0),

('art_06', 'mus_keeladi', 'cat_tamil', 'Keeladi Terracotta Ring Well', 'கீழடி சுடுமண் உறைகிணறு', 'Sangam Era (c. 5th–2nd Century BCE)', 'Keeladi, Tamil Nadu', 'Fired Terracotta',
 'Interlocking circular terracotta rings stacked vertically to stabilize freshwater wells in sandy riverine soil.',
 'Highlights sophisticated urban water-management and civic engineering in ancient Tamil settlements.',
 'Sangam poetry such as Pattinappalai describes urban brick structures and wells similar to those excavated at Keeladi.',
 'assets/images/art_tamil.png', 'Original Museora Cultural Illustration', 'TN State Dept of Archaeology', 0),

('art_07', 'mus_keeladi', 'cat_textiles', 'Keeladi Bone & Terracotta Spindle Whorls', 'கீழடி நூற்புக் கதிர்', 'Sangam Era (c. 4th Century BCE)', 'Keeladi, Tamil Nadu', 'Terracotta and Bone',
 'Weighted discoid whorls used with hand spindles to twist cotton and plant fibers into fine yarn.',
 'Confirms an active Sangam-era textile industry in Madurai-Sivaganga long before the Common Era.',
 'Classical Tamil texts frequently praise the fine cotton cloth of Madurai, likened to mist or snake skin.',
 'assets/images/art_textile.png', 'Original Museora Cultural Illustration', 'Keeladi Excavation Archive', 0),

('art_08', 'mus_keeladi', 'cat_coins', 'Sangam Pandya Square Copper Coin', 'சங்க காலப் பாண்டியர் செப்புக் காசு', 'Sangam Period (c. 2nd Century BCE – 2nd Century CE)', 'Vaigai Valley, Tamil Nadu', 'Cast Copper',
 'Square-shaped copper coin featuring an elephant motif on the obverse and stylized fish emblem on the reverse.',
 'Reflects sovereign coinage of the early Pandyas and thriving internal and maritime trade.',
 'The double carp (fish) was the royal emblem of the Pandya dynasty, alongside the Chola tiger and Chera bow.',
 'assets/images/art_coin.png', 'Original Museora Cultural Illustration', 'Tamil Nadu Numismatic Studies', 0),

('art_09', 'mus_thanjavur', 'cat_architecture', 'Brihadeeswarar Vimana Architectural Study', 'தஞ்சை பெரிய கோவில் விமானம்', 'Middle Chola Period (1010 CE)', 'Thanjavur, Tamil Nadu', 'Granite',
 'Study of the 66-meter hollow-core granite tower (Sri Vimana) built by Rajaraja Chola I without mortar using interlocking stones.',
 'Pinnacle of Dravidian temple engineering, acoustics, and imperial Chola patronage.',
 'The topmost monolithic shikhara stone weighs around 80 tons and was raised using a long inclined ramp.',
 'assets/images/art_temple.png', 'Original Museora Cultural Illustration', 'ASI Great Living Chola Temples Dossier', 0),

('art_10', 'mus_thanjavur', 'cat_paintings', 'Tanjore Gold-Leaf Classical Painting', 'தஞ்சாவூர் தங்க இலை ஓவியம்', 'Maratha / Nayak Period (17th–19th Century CE)', 'Thanjavur, Tamil Nadu', 'Wood, Gesso, Gold Foil & Natural Pigments',
 'Sacred panel painting characterized by rich surface relief (gesso work), embedded glass gems, and pure gold leaf.',
 'A living Tamil Nadu heritage art form recognized with a Geographical Indication (GI) tag.',
 'Traditional Tanjore artists prepared the base using jackfruit wood, tamarind seed paste, and chalk powder.',
 'assets/images/art_painting.png', 'Original Museora Cultural Illustration', 'Thanjavur Art Gallery Records', 0),

('art_11', 'mus_thanjavur', 'cat_manuscripts', 'Saraswathi Mahal Palm-Leaf Manuscript', 'சரஸ்வதி மகால் ஓலைச்சுவடி', '17th–19th Century CE (copying older texts)', 'Thanjavur, Tamil Nadu', 'Seasoned Talipot Palm Leaf & Natural Ink',
 'Bundled palm-leaf folios (Olai Chuvadi) inscribed with a sharp iron stylus (Ezhuthaani) and rubbed with lampblack and turmeric.',
 'Preserved classical Tamil grammar, Sangam anthologies, Siddha medicine, and Sanskrit treatises for centuries.',
 'Turmeric and neem oil were applied to palm leaves to protect them from tropical insects and humidity.',
 'assets/images/art_manuscript.png', 'Original Museora Cultural Illustration', 'Thanjavur Maharaja Serfoji''s Saraswathi Mahal Library', 0),

('art_12', 'mus_thanjavur', 'cat_sculptures', 'Pallava Somaskanda Stone Relief', 'பல்லவர் கால சோமாஸ்கந்தர் சிற்பம்', 'Pallava Period (7th–8th Century CE)', 'Kanchipuram / Mamallapuram Tradition', 'Granite',
 'Bas-relief panel showing Shiva seated with Uma and young Skanda, framed by elongated Pallava crowns and slender drapery.',
 'Marks the transition from rock-cut cave temples to structural granite temples in Tamil Nadu.',
 'Pallava sculptors pioneered granite carving on an unprecedented scale at Mamallapuram.',
 'assets/images/art_sculpture.png', 'Original Museora Cultural Illustration', 'Tamil Nadu Archaeology Archives', 0),

('art_13', 'mus_delhi', 'cat_indian', 'Harappan Dancing Girl (Bronze Study)', 'ஹரப்பா நடன மங்கை', 'Mature Harappan Period (c. 2500 BCE)', 'Mohenjo-daro, Indus Valley', 'Bronze (Lost-wax cast)',
 '10.5 cm bronze statuette of a poised young woman wearing bangles up her left arm, standing with one hand on her hip.',
 'Earliest known South Asian lost-wax bronze sculpture, showing continuity of metallurgy across millennia.',
 'Notice the remarkable confidence in posture and the asymmetrical stacking of bangles on her left arm.',
 'assets/images/art_indian.png', 'Original Museora Cultural Illustration', 'National Museum New Delhi Harappan Gallery', 0),

('art_14', 'mus_delhi', 'cat_indian', 'Pashupati Steatite Seal', 'பசுபதி முத்திரை', 'Mature Harappan Period (c. 2500–2000 BCE)', 'Mohenjo-daro, Indus Valley', 'Fired Steatite (Soapstone)',
 'Square stamp seal depicting a horned seated figure surrounded by an elephant, tiger, rhinoceros, buffalo, and deer, with Indus script above.',
 'Key artifact for studying Harappan trade administration, iconography, and undeciphered script.',
 'Carved in negative relief so that when pressed into wet clay it leaves a crisp raised impression on trade goods.',
 'assets/images/art_indian.png', 'Original Museora Cultural Illustration', 'National Museum New Delhi', 0),

('art_15', 'mus_delhi', 'cat_coins', 'Gupta Gold Dinar of Samudragupta', 'குப்தர் காலத் தங்க நாணயம்', 'Gupta Period (4th Century CE)', 'North India', 'Gold',
 'Finely struck gold coin depicting King Samudragupta playing the seven-stringed veena on the obverse.',
 'Celebrates the synthesis of royal statecraft, Sanskrit literature, and classical music in the Gupta era.',
 'Numismatists use Gupta coins to reconstruct royal titles, musical instruments, and Sanskrit meter.',
 'assets/images/art_coin.png', 'Original Museora Cultural Illustration', 'National Museum Numismatics Collection', 0),

('art_16', 'mus_delhi', 'cat_instruments', 'Saraswati Veena (Tanjore Tradition)', 'தஞ்சாவூர் சரஸ்வதி வீணை', 'Classical Carnatic Tradition (18th–19th Century CE)', 'Thanjavur, Tamil Nadu', 'Jackfruit Wood, Brass Frets & Ivory/Bone Inlay',
 'Plucked chordophone carved from a single seasoned log of jackfruit wood (Ekaanda Veena) with 24 fixed frets and a carved yali scroll.',
 'Central instrument of Carnatic classical music, bridging ancient Tamil Yazh traditions and modern concert practice.',
 'Thanjavur Veena making is a GI-tagged craft requiring weeks of hand-hollowing the resonator.',
 'assets/images/art_instrument.png', 'Original Museora Cultural Illustration', 'National Museum Musical Instruments Gallery', 0),

('art_17', 'mus_delhi', 'cat_textiles', 'Kanchipuram Korvai Silk Saree', 'காஞ்சிபுரம் பட்டுப் புடவை', 'Traditional South Indian Weaving Heritage', 'Kanchipuram, Tamil Nadu', 'Mulberry Silk & Silver-Gilt Zari',
 'Heavy mulberry silk textile where the body and contrasting border are woven simultaneously using three shuttles in an interlocking Korvai technique.',
 'Embodies temple-town weaving guilds, geometric temple borders (rekku), and ceremonial Tamil heritage.',
 'Authentic Kanchipuram zari uses pure silver thread electroplated with gold.',
 'assets/images/art_textile.png', 'Original Museora Cultural Illustration', 'National Museum & Craft Museum Archives', 0),

('art_18', 'mus_kolkata', 'cat_sculptures', 'Bharhut Stupa Sandstone Railing', 'பர்ஹத் ஸ்தூபித் தூண்', 'Shunga Period (2nd Century BCE)', 'Bharhut, Madhya Pradesh', 'Red Sandstone',
 'Carved stone railing pillar and medallion depicting Jataka tales, yakshas, and early Indian architecture in crisp low relief.',
 'Foundational monument of early Indian narrative sculpture with inscribed Brahmi labels.',
 'Each Jataka scene carries a short Prakrit inscription in Brahmi script naming the story.',
 'assets/images/art_sculpture.png', 'Original Museora Cultural Illustration', 'Indian Museum Kolkata Bharhut Gallery', 0),

('art_19', 'mus_kolkata', 'cat_sculptures', 'Gandhara Bodhisattva Maitreya', 'காந்தார போதிசத்துவர் சிற்பம்', 'Kushan Period (2nd–3rd Century CE)', 'Gandhara Region', 'Blue-Grey Schist Stone',
 'Standing Bodhisattva figure blending Hellenistic drapery folds with Indian meditative iconography and royal ornaments.',
 'Illustrates Silk Road cultural exchange between South Asia, Central Asia, and the Mediterranean.',
 'Gandhara sculptors often used mica-rich grey schist that could be polished to a subtle sheen.',
 'assets/images/art_sculpture.png', 'Original Museora Cultural Illustration', 'Indian Museum Kolkata Gandhara Collection', 0),

('art_20', 'mus_kolkata', 'cat_manuscripts', 'Ashokan Pillar Edict Cast & Study', 'அசோகர் கல்வெட்டு', 'Mauryan Period (3rd Century BCE)', 'Magadha / Pan-Indian', 'Chunar Sandstone (Original)',
 'Study of imperial Mauryan edicts inscribed in Brahmi script advocating Dhamma, compassion, and ecological stewardship.',
 'Represents the earliest widespread deciphered epigraphic record in Indian history.',
 'James Prinsep deciphered the Mauryan Brahmi script in 1837 in Kolkata, unlocking centuries of Indian history.',
 'assets/images/art_manuscript.png', 'Original Museora Cultural Illustration', 'Indian Museum Kolkata Epigraphy Archive', 0);

-- ==========================================
-- 3. CULTURAL ARTIFACTS (Part 2: 21-40)
-- ==========================================
INSERT OR IGNORE INTO cultural_artifacts (id, museum_id, category_id, title, title_ta, historical_period, origin, material, description, cultural_significance, interesting_facts, image_asset, image_attribution, source_reference, is_artifact_of_day) VALUES
('art_21', 'mus_salarjung', 'cat_paintings', 'Deccani Golconda Miniature Painting', 'தக்காண நுண்ணிய ஓவியம்', 'Qutb Shahi Period (17th Century CE)', 'Golconda / Hyderabad, Deccan', 'Natural Mineral Pigments & Gold on Paper',
 'Luminous miniature painting combining Persian lyricism, South Indian lushness, and rich lapis-lazuli blues and gold.',
 'Showcases the distinct Deccani school of painting patronized in Hyderabad and Bijapur.',
 'Artists used fine squirrel-hair brushes to paint single-hair eyelashes and intricate floral borders.',
 'assets/images/art_painting.png', 'Original Museora Cultural Illustration', 'Salar Jung Museum Miniature Collection', 0),

('art_22', 'mus_salarjung', 'cat_indian', 'Bidriware Silver-Inlaid Ewer', 'பித்ரி வெள்ளி வேலைப்பாடு குவளை', 'Bahmani / Deccan Tradition (18th Century CE)', 'Bidar, Karnataka', 'Zinc-Copper Alloy with Pure Silver Inlay',
 'Matte-black metal vessel inlaid with shimmering floral silver patterns (Teh-nishan and Tarkashi).',
 'A celebrated Deccan metalcraft whose blackened patina is achieved using soil from Bidar Fort.',
 'The alloy is ~95% zinc and 5% copper; potassium nitrate in Bidar fort soil oxidizes the surface jet black while leaving silver bright.',
 'assets/images/art_indian.png', 'Original Museora Cultural Illustration', 'Salar Jung Museum Metalware Gallery', 0),

('art_23', 'mus_madurai', 'cat_tamil', 'Sangam Hero Stone (Nadukal)', 'சங்க கால நடுகல்', 'Late Sangam / Early Pallava (c. 3rd–6th Century CE)', 'Tamil Nadu', 'Granite',
 'Inscribed memorial stele erected in honor of a warrior who defended a village or cattle herd, bearing Tamil-Brahmi or Vatteluttu script.',
 'Directly corroborates Sangam poems (Purananuru, Malaipadukadam) that describe Nadukal rituals.',
 'Many hero stones are still found along ancient trade routes and mountain passes of Tamil Nadu.',
 'assets/images/art_tamil.png', 'Original Museora Cultural Illustration', 'Tamil Nadu Epigraphy & Madurai Heritage Records', 0),

('art_24', 'mus_madurai', 'cat_architecture', 'Madurai Nayak Thirumalai Pillar Motif', 'மதுரை நாயக்கர் மண்டபத் தூண்', 'Madurai Nayak Period (17th Century CE)', 'Madurai, Tamil Nadu', 'Carved Granite',
 'Monumental mandapa pillar featuring a rearing yali (mythical lion-elephant guardian) and intricate floral brackets.',
 'Represents the late Vijayanagara-Nayak architectural synthesis in southern Tamil Nadu.',
 'Some granite pillars in Madurai temple corridors are carved to produce musical notes when tapped.',
 'assets/images/art_temple.png', 'Original Museora Cultural Illustration', 'Madurai Heritage Architectural Survey', 0),

('art_25', 'mus_chennai', 'cat_instruments', 'Ancient Tamil Yazh (Reconstructed Harp)', 'பண்டைய தமிழ் யாழ்', 'Sangam Period Tradition (c. 3rd Century BCE – 3rd Century CE)', 'Tamilagam', 'Seasoned Wood, Parchment & Gut Strings',
 'Bow-shaped harp described extensively in Silappadikaram and Sangam literature (Peri-yazh, Makara-yazh, Sakota-yazh).',
 'Reveals the sophisticated modal music system (Pann) of ancient Tamil civilization.',
 'Sangam texts name specific parts of the Yazh such as the resonator (patal) and tuning pegs (maruppu).',
 'assets/images/art_instrument.png', 'Original Museora Cultural Illustration', 'Government Museum Chennai & Tamil Music Research', 0),

('art_26', 'mus_chennai', 'cat_instruments', 'Thanjavur Mridangam', 'தஞ்சாவூர் மிருதங்கம்', 'Classical Carnatic Tradition', 'Thanjavur / South India', 'Jackfruit Wood & Layered Leather',
 'Double-headed barrel drum with a tunable black central spot (soru/syahi) made of manganese dust and boiled rice.',
 'Principal rhythmic accompaniment in Carnatic music and Bharatanatyam dance.',
 'The name Mridangam derives from "mrit-anga" (body of clay), reflecting its earliest terracotta ancestors.',
 'assets/images/art_instrument.png', 'Original Museora Cultural Illustration', 'South Indian Percussion Heritage Archive', 0),

('art_27', 'mus_chennai', 'cat_coins', 'Roman Aureus of Augustus (Tamil Trade)', 'ரோமானிய தங்க நாணயம்', '1st Century CE', 'Found in Coimbatore / Arikamedu, Tamil Nadu', 'Gold',
 'Roman imperial gold coin discovered in South Indian hoards, often bearing slash marks made by local money-changers to test purity.',
 'Material proof of thriving maritime spice and muslin trade between Sangam ports (Muziris, Korkai, Kaveripattinam) and Rome.',
 'Pliny the Elder lamented the flow of Roman gold to India for pepper, pearls, and fine textiles.',
 'assets/images/art_coin.png', 'Original Museora Cultural Illustration', 'Government Museum Chennai Roman Hoard Collection', 0),

('art_28', 'mus_chennai', 'cat_coins', 'Rajaraja Chola I Kahavanu Coin', 'முதலாம் இராஜராஜ சோழன் காசு', 'Middle Chola Period (985–1014 CE)', 'Thanjavur, Tamil Nadu', 'Gold / Silver / Copper',
 'Iconic Chola coin showing a standing king on the obverse and a seated figure with Nagari legend "Sri Rajaraja" on the reverse.',
 'Standardized currency across the Chola Empire and Sri Lanka during its maritime peak.',
 'The "Ceylon Man" motif on Rajaraja coins remained influential across South India for centuries.',
 'assets/images/art_coin.png', 'Original Museora Cultural Illustration', 'Government Museum Chennai Numismatics', 0),

('art_29', 'mus_thanjavur', 'cat_paintings', 'Brihadeeswarar Chola Fresco Study', 'சோழர் கால சுவரோவியம்', 'Middle Chola Period (c. 1010 CE)', 'Thanjavur, Tamil Nadu', 'Lime Plaster & Earth Pigments (Fresco-buono)',
 'Vibrant mural technique painted onto wet lime plaster inside the Brihadeeswarar Temple circumambulatory passage.',
 'Rare surviving example of Chola-period wall painting depicting Rajaraja Chola, Karuvurar, and celestial dancers.',
 'These 11th-century murals were hidden beneath later 17th-century Nayak paintings until rediscovered in 1931.',
 'assets/images/art_painting.png', 'Original Museora Cultural Illustration', 'ASI Chola Mural Conservation Project', 0),

('art_30', 'mus_thanjavur', 'cat_manuscripts', 'Velvikkudi / Chola Copper-Plate Grant', 'செப்பேடு சாசனம்', 'Pallava–Pandya–Chola Era (8th–11th Century CE)', 'Tamil Nadu', 'Engraved Copper Plates on Ring',
 'Bound sets of engraved copper sheets recording royal land grants, genealogies, and temple endowments in Tamil and Grantha scripts.',
 'Primary historical source for reconstructing Tamil Nadu political chronology and agrarian administration.',
 'The royal seal ring bearing the dynasty''s emblem (tiger, fish, or bull) locked the plates together.',
 'assets/images/art_manuscript.png', 'Original Museora Cultural Illustration', 'Epigraphia Indica & Chennai Museum Copper Plates', 0),

('art_31', 'mus_delhi', 'cat_paintings', 'Ajanta Padmapani Mural Study', 'அஜந்தா பத்மபாணி ஓவியம்', 'Vakataka Period (c. 5th Century CE)', 'Ajanta Caves, Maharashtra', 'Tempera on Clay & Lime Plaster',
 'Serene painting of Bodhisattva Padmapani holding a blue lotus, famed for subtle shading and expressive gaze.',
 'Landmark of classical Indian mural painting that influenced Buddhist art across Asia.',
 'Artists used crushed lapis lazuli for blue, red ochre, and lampblack bound with plant gums.',
 'assets/images/art_painting.png', 'Original Museora Cultural Illustration', 'National Museum & ASI Ajanta Documentation', 0),

('art_32', 'mus_delhi', 'cat_textiles', 'Kalamkari Hand-Painted Temple Cloth', 'கலம்காரி துணி ஓவியம்', 'Traditional Andhra–Tamil Craft', 'Srikalahasti / Machilipatnam', 'Cotton, Myrobalan & Natural Dyes',
 'Narrative cotton textile drawn freehand with a bamboo pen (kalam) using fermented jaggery-iron black and madder red.',
 'Used historically as temple hangings (Pichwai/Kalamkari) depicting epics and regional folklore.',
 'The fabric is soaked in buffalo milk and myrobalan (kadukkai) so natural dyes bond permanently without bleeding.',
 'assets/images/art_textile.png', 'Original Museora Cultural Illustration', 'National Handicrafts & Handlooms Museum', 0),

('art_33', 'mus_delhi', 'cat_pottery', 'Indus Painted Black-on-Red Jar', 'சிந்து சமவெளி வண்ணப் பானை', 'Mature Harappan (c. 2600–1900 BCE)', 'Indus Valley', 'Wheel-thrown Terracotta',
 'Tall storage jar thrown on a fast potter''s wheel, slipped in bright red ochre and painted with geometric pipal-leaf and fish-scale motifs.',
 'Demonstrates standardized Harappan craft production and symbolic nature motifs.',
 'Large Harappan jars were often buried halfway in floors to store grain and water.',
 'assets/images/art_pottery.png', 'Original Museora Cultural Illustration', 'National Museum Harappan Collection', 0),

('art_34', 'mus_british', 'cat_manuscripts', 'The Rosetta Stone', 'ரோசெட்டா கல்வெட்டு', 'Ptolemaic Period (196 BCE)', 'Rashid (Rosetta), Egypt', 'Granodiorite',
 'Inscribed stele bearing a royal decree in three scripts: Egyptian Hieroglyphs, Demotic, and Ancient Greek.',
 'Enabled Jean-François Champollion to decipher Egyptian hieroglyphs in 1822, transforming world archaeology.',
 'Comparing parallel inscriptions in multiple scripts—similar to bilingual Brahmi-Greek coins in India—unlocked lost languages.',
 'assets/images/art_manuscript.png', 'Original Museora Cultural Illustration', 'The British Museum Collection', 0),

('art_35', 'mus_british', 'cat_sculptures', 'Assyrian Lion Hunt Relief', 'அசிரிய சிங்க வேட்டைச் சிற்பம்', 'Neo-Assyrian Period (c. 645 BCE)', 'Nineveh (Modern Iraq)', 'Alabaster Gypsum',
 'Dramatic palace wall relief carved in shallow stone showing King Ashurbanipal and dynamic anatomical studies of lions.',
 'Recognized as one of the finest examples of ancient Near Eastern narrative stone carving.',
 'Carved from soft Mosul gypsum alabaster that allowed extraordinarily fine surface detail.',
 'assets/images/art_sculpture.png', 'Original Museora Cultural Illustration', 'The British Museum Mesopotamian Galleries', 0),

('art_36', 'mus_louvre', 'cat_manuscripts', 'Code of Hammurabi Stele', 'ஹம்முராபியின் சட்டத் தூண்', 'Old Babylonian Period (c. 1750 BCE)', 'Susa / Babylon', 'Black Basalt',
 '2.25-meter basalt stele inscribed in Akkadian cuneiform with 282 laws of ancient Mesopotamia.',
 'One of the earliest surviving comprehensive written legal codes in human history.',
 'The laws are arranged in conditional "If... then..." statements covering commerce, agriculture, and civic justice.',
 'assets/images/art_manuscript.png', 'Original Museora Cultural Illustration', 'Musée du Louvre Near Eastern Antiquities', 0),

('art_37', 'mus_louvre', 'cat_sculptures', 'Winged Victory of Samothrace', 'சமோதரஸ் இறக்கை வெற்றிச் சிற்பம்', 'Hellenistic Period (c. 190 BCE)', 'Samothrace, Greece', 'Parian Marble',
 'Monumental marble statue of Nike (Victory) alighting upon the prow of a stone warship, drapery swept by sea wind.',
 'Masterwork of Hellenistic dynamic sculpture and theatrical museum placement.',
 'The marble prow was carved from grey Rhodian marble while the figure used luminous white Parian marble.',
 'assets/images/art_sculpture.png', 'Original Museora Cultural Illustration', 'Musée du Louvre Greek Antiquities', 0),

('art_38', 'mus_met', 'cat_architecture', 'Temple of Dendur', 'டெண்டூர் கோவில்', 'Roman-era Nubia (c. 15 BCE)', 'Nubia, Egypt', 'Aeolian Sandstone',
 'Complete sandstone temple dismantled and reconstructed indoors to save it from flooding during the Aswan High Dam construction.',
 'Landmark example of international UNESCO heritage rescue and architectural preservation.',
 'Every block was numbered and reassembled with millimeter precision inside the museum''s Sackler Wing.',
 'assets/images/art_temple.png', 'Original Museora Cultural Illustration', 'The Metropolitan Museum of Art Open Access', 0),

('art_39', 'mus_keeladi', 'cat_tamil', 'Keeladi Ivory & Terracotta Dice', 'கீழடி பகடைக் காய்கள்', 'Sangam Era (c. 5th–2nd Century BCE)', 'Keeladi, Tamil Nadu', 'Ivory & Terracotta',
 'Cubical and oblong gaming dice with incised dot markings found alongside hopscotch discs and game boards.',
 'Shows leisure, mathematical play, and everyday social life in ancient Sangam towns.',
 'Games of dice (Soothu / Thaayam) are mentioned in Tamil Sangam classics like Purananuru and Tirukkural.',
 'assets/images/art_tamil.png', 'Original Museora Cultural Illustration', 'TN State Dept of Archaeology Keeladi Report', 0),

('art_40', 'mus_chennai', 'cat_architecture', 'Pallava Shore Temple & Ratha Study', 'மாமல்லபுரம் கடற்கரைக் கோவில்', 'Pallava Period (7th–8th Century CE)', 'Mamallapuram, Tamil Nadu', 'Granite',
 'Study of monolithic Pancha Rathas and the structural Shore Temple overlooking the Bay of Bengal.',
 'UNESCO World Heritage site demonstrating the evolution of Dravidian vimana architecture.',
 'Pallava artisans tested temple proportions on single granite boulders before building full structural temples.',
 'assets/images/art_temple.png', 'Original Museora Cultural Illustration', 'UNESCO & ASI Mamallapuram Monument Records', 0);

-- ==========================================
-- 4. ACTIVITY BOOKS (5)
-- ==========================================
INSERT OR IGNORE INTO activity_books (id, title, title_ta, subtitle, description, category_id, difficulty, estimated_minutes, cover_color) VALUES
('book_chola', 'Chola Bronzes & Temple Craft', 'சோழர் வெண்கலமும் கோவில் கலையும்', 'Metallurgy, Architecture & Iconography',
 'Explore how Chola artisans cast living bronze masterpieces and engineered granite vimanas without mortar.', 'cat_sculptures', 'Beginner', 20, '#795548'),
('book_sangam', 'Sangam & Keeladi Explorer', 'சங்க காலம் & கீழடி ஆய்வுப் புத்தகம்', 'Ancient Tamil Literacy & Urban Life',
 'Discover Tamil-Brahmi potsherds, ring wells, Nadukal hero stones, and Sangam trade with Rome.', 'cat_tamil', 'Beginner', 25, '#B85C38'),
('book_indian', 'Treasures of Indian Civilization', 'இந்திய நாகரிகப் புதையல்கள்', 'From Harappa to Ajanta',
 'Journey across 5,000 years of Harappan seals, Mauryan edicts, Bharhut railings, and classical arts.', 'cat_indian', 'Intermediate', 25, '#C49A45'),
('book_epigraphy', 'Scripts, Coins & Manuscripts', 'எழுத்து, நாணயம் & ஓலைச்சுவடிகள்', 'Decoding the Past',
 'Learn how epigraphists and numismatists read palm-leaf manuscripts, copper plates, and ancient coins.', 'cat_manuscripts', 'Intermediate', 20, '#6D4C41'),
('book_visit', 'Museum Field Notebook', 'அருங்காட்சியக களக் குறிப்பேடு', 'Observation, Checklists & Reflections',
 'Interactive observation prompts and reflection exercises designed for real or virtual museum visits.', 'cat_architecture', 'Beginner', 15, '#5D4037');

-- ==========================================
-- 5. INTERACTIVE ACTIVITIES (20 - All 10 types)
-- ==========================================
INSERT OR IGNORE INTO activities (id, activity_book_id, artifact_id, category_id, activity_type, title, prompt, options_json, correct_answer, hint, explanation, points, difficulty) VALUES
('act_01', 'book_chola', 'art_01', 'cat_sculptures', 'identify_artifact', 'Identify the Cosmic Dancer',
 'Which iconic Chola bronze sculpture is framed by a flaming halo (prabhamandala) and cast using the solid lost-wax method?',
 '["Chola Bronze Nataraja", "Gandhara Bodhisattva", "Harappan Dancing Girl", "Winged Victory of Samothrace"]',
 'Chola Bronze Nataraja',
 'Look for Shiva performing the Ananda Tandava in the Government Museum, Chennai.',
 'The Chola Bronze Nataraja is a masterpiece of Panchaloha lost-wax casting from 10th–11th century Tamil Nadu.', 15, 'Beginner'),

('act_02', 'book_sangam', 'art_05', 'cat_tamil', 'identify_artifact', 'Identify the Literate Pottery Find',
 'Which Sangam-era artifact from the Vaigai valley carries everyday Tamil names incised in Tamil-Brahmi script?',
 '["Keeladi Tamil-Brahmi Potsherd", "Rosetta Stone", "Code of Hammurabi", "Adichanallur Burial Urn"]',
 'Keeladi Tamil-Brahmi Potsherd',
 'It was excavated in Sivaganga district, Tamil Nadu.',
 'Keeladi Tamil-Brahmi potsherds demonstrate widespread literacy among ordinary people around the 6th–3rd century BCE.', 15, 'Beginner'),

('act_03', 'book_chola', 'art_09', 'cat_architecture', 'match_period', 'Match Monument to Dynasty',
 'Match the 66-meter granite Sri Vimana of Brihadeeswarar Temple in Thanjavur to its historical period:',
 '["Middle Chola Period (1010 CE)", "Mature Harappan (2500 BCE)", "Ptolemaic Egypt (196 BCE)", "Maratha Period (18th Century CE)"]',
 'Middle Chola Period (1010 CE)',
 'Built by Rajaraja Chola I in Thanjavur.',
 'Rajaraja Chola I completed the Brihadeeswarar Temple around 1010 CE using interlocking granite blocks.', 15, 'Beginner'),

('act_04', 'book_indian', 'art_13', 'cat_indian', 'match_period', 'Match Bronze to Civilization',
 'Match the 10.5 cm lost-wax bronze Dancing Girl statuette to its historical period:',
 '["Mature Harappan Period (c. 2500 BCE)", "Pallava Period (7th Century CE)", "Gupta Period (4th Century CE)", "Shunga Period (2nd Century BCE)"]',
 'Mature Harappan Period (c. 2500 BCE)',
 'Excavated at Mohenjo-daro in the Indus Valley.',
 'The Dancing Girl dates to the Mature Harappan civilization around 2500 BCE.', 15, 'Beginner'),

('act_05', 'book_chola', 'art_01', 'cat_sculptures', 'mcq', 'Lost-Wax Casting Technique',
 'What is the traditional Sanskrit/Indian term for the solid lost-wax bronze casting method used by Chola guilds?',
 '["Madhuchista Vidhana", "Fresco-buono", "Cuneiform", "Korvai"]',
 'Madhuchista Vidhana',
 'Madhu refers to beeswax in Sanskrit.',
 'Madhuchista Vidhana uses beeswax sculpted into a model, encased in clay, melted out, and replaced with molten panchaloha.', 10, 'Intermediate'),

('act_06', 'book_sangam', 'art_08', 'cat_coins', 'mcq', 'Royal Emblem of the Pandyas',
 'Which emblem appears on the reverse of Sangam-era Pandya square copper coins?',
 '["Stylized Double Fish (Carp)", "Bow and Arrow", "Seated Lion", "Peacock"]',
 'Stylized Double Fish (Carp)',
 'Remember the three Sangam Tamil dynasties: Chera (bow), Chola (tiger), Pandya (?).',
 'The Pandya dynasty used the carp/fish emblem on their coins, seals, and banners.', 10, 'Beginner'),

('act_07', 'book_epigraphy', 'art_11', 'cat_manuscripts', 'mcq', 'Preserving Palm-Leaf Folios',
 'Which natural substances were traditionally applied to Olai Chuvadi (palm-leaf manuscripts) to protect them from insects?',
 '["Turmeric and neem oil", "Synthetic lacquer", "Acetic acid", "Coal tar"]',
 'Turmeric and neem oil',
 'Both are common antimicrobial botanicals in South India.',
 'Turmeric and neem oil protected seasoned talipot palm leaves from fungal decay and insects in tropical climates.', 10, 'Beginner'),

('act_08', 'book_indian', 'art_18', 'cat_sculptures', 'true_false', 'Bharhut Stupa Labels',
 'True or False: The Bharhut Stupa sandstone railings in the Indian Museum, Kolkata include short Brahmi inscriptions naming the Jataka stories.',
 '["True", "False"]',
 'True',
 'Think about how early pilgrims identified carved stories.',
 'True! Bharhut reliefs are famous for carrying short Prakrit labels in Brahmi script.', 10, 'Beginner'),

('act_09', 'book_chola', 'art_29', 'cat_paintings', 'true_false', 'Hidden Chola Murals',
 'True or False: The 11th-century Chola frescoes at Brihadeeswarar Temple were discovered beneath a later 17th-century Nayak painting layer.',
 '["True", "False"]',
 'True',
 'They were uncovered in 1931.',
 'True! Conservationists in 1931 noticed Chola frescoes peeking through damaged areas of the overlying Nayak murals.', 10, 'Intermediate'),

('act_10', 'book_sangam', 'art_27', 'cat_coins', 'true_false', 'Indo-Roman Maritime Trade',
 'True or False: Roman gold coins (Aurei) found in Tamil Nadu sometimes carry chisel/slash marks used by local traders to test gold purity.',
 '["True", "False"]',
 'True',
 'Think about ancient quality verification.',
 'True! Many Roman coins in South Indian hoards show test cuts verifying solid gold content.', 10, 'Beginner'),

('act_11', 'book_epigraphy', 'art_20', 'cat_manuscripts', 'fill_blank', 'Deciphering Ashokan Brahmi',
 'In 1837, ________ deciphered the Mauryan Brahmi script in Kolkata, unlocking Ashokan edicts.',
 '["James Prinsep", "Nathaniel Wallich", "Rajaraja Chola", "Hans Sloane"]',
 'James Prinsep',
 'He was an Assay Master at the Calcutta Mint and secretary of the Asiatic Society.',
 'James Prinsep successfully deciphered Brahmi and Kharosthi scripts in 1837.', 15, 'Intermediate'),

('act_12', 'book_chola', 'art_10', 'cat_paintings', 'fill_blank', 'Base Material of Tanjore Art',
 'Traditional Tanjore gold-leaf paintings are built on a wooden panel coated with ________ paste and chalk powder for raised relief.',
 '["tamarind seed", "coconut oil", "sandstone", "beeswax"]',
 'tamarind seed',
 'A traditional South Indian natural adhesive made from seeds.',
 'Tamarind seed paste mixed with chalk (gesso) creates the signature raised embossed relief in Tanjore paintings.', 15, 'Intermediate'),

('act_13', 'book_indian', 'art_22', 'cat_indian', 'puzzle', 'Decode the Craft Riddle',
 'Riddle: I am 95% zinc, inlaid with bright silver, and only soil from a Deccan fort turns my skin jet black. What craft am I?',
 '["Bidriware", "Tanjore Painting", "Panchaloha Bronze", "Black-and-Red Ware"]',
 'Bidriware',
 'Named after Bidar in Karnataka.',
 'Bidriware owes its matte black finish to potassium nitrate in Bidar Fort soil reacting with the zinc-copper alloy.', 20, 'Intermediate'),

('act_14', 'book_sangam', 'art_25', 'cat_instruments', 'puzzle', 'Sangam Musical Riddle',
 'Riddle: I appear in Silappadikaram with curved boat-like arms, gut strings, and tuning pegs called maruppu. I preceded the modern Veena. What am I?',
 '["Yazh", "Mridangam", "Nadaswaram", "Tabla"]',
 'Yazh',
 'A three-letter Tamil word for an ancient harp.',
 'The Yazh was the primary stringed harp of the Sangam era before the fretted Veena evolved.', 20, 'Beginner'),

('act_15', 'book_epigraphy', 'art_34', 'cat_manuscripts', 'timeline_order', 'Order the Cultural Milestones',
 'Arrange these heritage milestones from OLDEST to NEWEST:',
 '["Harappan Seals (c. 2500 BCE) -> Keeladi Sangam Era (c. 500 BCE) -> Pallava Shore Temple (c. 700 CE) -> Chola Brihadeeswarar (1010 CE)", "Keeladi Sangam Era -> Harappan Seals -> Chola Brihadeeswarar -> Pallava Shore Temple", "Pallava Shore Temple -> Chola Brihadeeswarar -> Harappan Seals -> Keeladi Sangam Era"]',
 'Harappan Seals (c. 2500 BCE) -> Keeladi Sangam Era (c. 500 BCE) -> Pallava Shore Temple (c. 700 CE) -> Chola Brihadeeswarar (1010 CE)',
 'Indus Valley comes first, followed by Sangam, then Pallava, then Chola.',
 'Chronological order: Mature Harappan (~2500 BCE), Sangam Keeladi (~500 BCE), Pallava (~700 CE), Middle Chola (1010 CE).', 20, 'Beginner'),

('act_16', 'book_indian', 'art_18', 'cat_indian', 'timeline_order', 'Order Museum Founding Years',
 'Arrange these historic museums from EARLIEST founded to MOST RECENT:',
 '["British Museum (1753) -> Louvre (1793) -> Indian Museum Kolkata (1814) -> Govt Museum Chennai (1851)", "Louvre (1793) -> British Museum (1753) -> Govt Museum Chennai (1851) -> Indian Museum Kolkata (1814)", "Indian Museum Kolkata (1814) -> British Museum (1753) -> Louvre (1793) -> Govt Museum Chennai (1851)"]',
 'British Museum (1753) -> Louvre (1793) -> Indian Museum Kolkata (1814) -> Govt Museum Chennai (1851)',
 'The British Museum was founded in 1753; Chennai Museum in 1851.',
 'Founding timeline: British Museum (1753), Louvre (1793), Indian Museum Kolkata (1814), Government Museum Chennai (1851).', 20, 'Intermediate'),

('act_17', 'book_visit', 'art_01', 'cat_sculptures', 'checklist', 'Museum Gallery Observation Checklist',
 'Before leaving a sculpture gallery, verify: Did you note the material (bronze/stone), historical dynasty, find-spot, and iconographic posture?',
 '["Completed all 4 observation checks", "Checked material and dynasty only", "Need to revisit gallery notes"]',
 'Completed all 4 observation checks',
 'A complete museum activity book entry records material, period, origin, and visual details.',
 'Recording material, dynasty, origin, and posture builds a reliable personal heritage reference.', 15, 'Beginner'),

('act_18', 'book_visit', 'art_05', 'cat_pottery', 'checklist', 'Artifact Preservation Etiquette',
 'Which museum etiquette rule is essential when observing ancient ceramics and palm-leaf manuscripts?',
 '["Never touch artifacts or use camera flash", "Tap pottery to test resonance", "Use bright flash for clearer notes"]',
 'Never touch artifacts or use camera flash',
 'Skin oils and UV/flash light accelerate deterioration.',
 'Avoiding touch and flash photography protects fragile pigments, metals, and organic palm leaves.', 15, 'Beginner'),

('act_19', 'book_visit', 'art_09', 'cat_architecture', 'observation', 'Observe Interlocking Stonework',
 'Observe a Chola or Pallava temple study: Write one detail you notice about how stone courses or carvings guide the eye upward.',
 '["Recorded structural observation", "Completed sketch & note"]',
 'Recorded structural observation',
 'Look at the stepped horizontal tiers (talas) leading up to the crowning stupi.',
 'Great observation! Stepped tiers (talas) create vertical rhythm while distributing granite weight evenly.', 15, 'Beginner'),

('act_20', 'book_visit', 'art_38', 'cat_architecture', 'reflection', 'Cultural Preservation Reflection',
 'Reflect on why documenting local heritage (like Keeladi or neighborhood temples) in a personal activity book matters for future generations.',
 '["Saved personal heritage reflection", "Shared with study group"]',
 'Saved personal heritage reflection',
 'Think about how community documentation complements formal museum archives.',
 'Personal documentation keeps regional memory alive and connects everyday learners to living cultural heritage.', 15, 'Beginner');

-- ==========================================
-- 6. QUIZ QUESTIONS (50)
-- ==========================================
INSERT OR IGNORE INTO quiz_questions (id, category_id, difficulty, question, options_json, correct_index, explanation, source_reference) VALUES
('q_01', 'cat_sculptures', 'Beginner', 'Which casting technique was used to create Chola bronze sculptures like the Nataraja?', '["Lost-wax (Madhuchista Vidhana)", "Sand-casting", "Die stamping", "3D sinter casting"]', 0, 'Chola artisans sculpted beeswax models, encased them in clay, melted out the wax, and poured molten panchaloha.', 'Government Museum Chennai'),
('q_02', 'cat_sculptures', 'Beginner', 'In which city is the Government Museum housing one of the world''s finest Chola Bronze Galleries located?', '["Chennai", "Jaipur", "Mumbai", "Patna"]', 0, 'The Government Museum in Egmore, Chennai (established 1851) houses the renowned Chola Bronze Gallery.', 'Government Museum Chennai'),
('q_03', 'cat_sculptures', 'Intermediate', 'What stone was used to carve the Amaravati Stupa reliefs?', '["Palnad limestone", "Black basalt", "Red sandstone", "White Makrana marble"]', 0, 'Amaravati sculptures were carved in greenish-white Palnad limestone.', 'Government Museum Chennai'),
('q_04', 'cat_sculptures', 'Intermediate', 'Which posture is characterized by a graceful three-bend curve in Indian sculpture, seen in Ardhanarisvara?', '["Tribhanga", "Samabhanga", "Padmasana", "Alidha"]', 0, 'Tribhanga (three-bends) bends the body at the neck, waist, and knee for dynamic grace.', 'Indian Iconography Studies'),
('q_05', 'cat_sculptures', 'Advanced', 'Gandhara sculptures from the Kushan period famously blend Indian iconography with which artistic tradition?', '["Hellenistic Greco-Roman", "Mayan", "Polynesian", "Norse"]', 0, 'Gandhara art combines Buddhist themes with Hellenistic drapery and realism.', 'Indian Museum Kolkata'),

('q_06', 'cat_paintings', 'Beginner', 'Which precious metal foil is a signature feature of traditional Tanjore paintings?', '["Gold leaf", "Tin foil", "Platinum leaf", "Lead sheet"]', 0, 'Tanjore paintings are famous for embossed gesso work covered in pure gold leaf.', 'Thanjavur Art Gallery'),
('q_07', 'cat_paintings', 'Intermediate', 'Traditional Tanjore artists mixed chalk powder with which natural adhesive to build raised gesso relief?', '["Tamarind seed paste", "Pine resin", "Silicate glue", "Beeswax"]', 0, 'Tamarind seed paste and chalk powder formed the traditional gesso base.', 'Thanjavur Art Gallery'),
('q_08', 'cat_paintings', 'Intermediate', 'In which year were the 11th-century Chola frescoes at Brihadeeswarar Temple rediscovered beneath Nayak murals?', '["1931", "1857", "1975", "1901"]', 0, 'They were discovered in 1931 by S.K. Govindaswami inside the temple circumambulatory passage.', 'ASI Chola Mural Project'),
('q_09', 'cat_paintings', 'Beginner', 'Which pigment mineral gave Ajanta mural paintings their brilliant deep blue?', '["Lapis lazuli", "Cobalt glass", "Indigo dye", "Copper sulfate"]', 0, 'Crushed lapis lazuli imported via ancient trade routes produced Ajanta''s blue.', 'National Museum New Delhi'),
('q_10', 'cat_paintings', 'Advanced', 'Which Deccan sultanate school of miniature painting is prominently represented at the Salar Jung Museum?', '["Golconda", "Kangra", "Basohli", "Kishangarh"]', 0, 'The Golconda and Deccani schools flourished in Hyderabad and surrounding courts.', 'Salar Jung Museum'),

('q_11', 'cat_coins', 'Beginner', 'Which emblem appeared on the reverse of Sangam-era Pandya square copper coins?', '["Double fish (carp)", "Tiger", "Bow and arrow", "Lotus"]', 0, 'The Pandya royal emblem was the fish, while Cholas used the tiger and Cheras used the bow.', 'Tamil Nadu Numismatics'),
('q_12', 'cat_coins', 'Intermediate', 'Why do some Roman gold coins found in Tamil Nadu have small chisel slash marks?', '["Local money-changers tested gold purity", "They were damaged in shipwrecks", "To attach them to necklaces", "To erase the Roman emperor''s face"]', 0, 'Shroffs/money-changers made test cuts to verify the coin was solid gold, not plated.', 'Government Museum Chennai'),
('q_13', 'cat_coins', 'Intermediate', 'Which Gupta emperor is depicted playing a seven-stringed veena on his gold dinar coins?', '["Samudragupta", "Chandragupta Maurya", "Ashoka", "Harshavardhana"]', 0, 'Samudragupta''s lyrist/veena-player gold coins highlight his patronage of music.', 'National Museum New Delhi'),
('q_14', 'cat_coins', 'Beginner', 'Which Chola ruler issued the widely circulated Kahavanu coins bearing the "Sri Rajaraja" Nagari legend?', '["Rajaraja Chola I", "Karikala Chola", "Kulothunga III", "Parantaka I"]', 0, 'Rajaraja Chola I standardized coinage across the Chola Empire and Sri Lanka.', 'Government Museum Chennai'),
('q_15', 'cat_coins', 'Advanced', 'Which ancient Tamil port cities were major hubs for Indo-Roman maritime trade?', '["Muziris, Korkai, and Kaveripattinam", "Taxila and Mathura", "Lothal and Dholavira", "Tamralipti and Vaishali"]', 0, 'Sangam literature and Roman accounts cite Muziris, Korkai, and Kaveripattinam (Poompuhar).', 'Sangam Maritime Studies'),

('q_16', 'cat_pottery', 'Beginner', 'What distinctive two-tone ceramic ware is widely excavated at Keeladi and Sangam sites?', '["Black-and-Red Ware", "Celadon Porcelain", "Blue Delftware", "Terracotta Army Clay"]', 0, 'Black-and-Red Ware results from inverted firing where the interior turns black and exterior red.', 'Keeladi Excavation Reports'),
('q_17', 'cat_pottery', 'Intermediate', 'What script is incised on over a thousand potsherds unearthed at Keeladi?', '["Tamil-Brahmi (Tamizhi)", "Cuneiform", "Kharosthi", "Devanagari"]', 0, 'Tamil-Brahmi inscriptions on everyday pots show high literacy in Sangam Tamilagam.', 'TN Dept of Archaeology'),
('q_18', 'cat_pottery', 'Beginner', 'What were the large pear-shaped terracotta urns at Adichanallur used for?', '["Iron Age burials (Mudhumakkal Thaazhi)", "Olive oil shipping", "Temple roof tiles", "Coin minting"]', 0, 'Adichanallur is famous for its Iron Age megalithic urn burials.', 'ASI Prehistoric Records'),
('q_19', 'cat_pottery', 'Intermediate', 'What motif is commonly painted in black on Mature Harappan red-slipped storage jars?', '["Pipal leaves and fish scales", "Roman numerals", "Greek meanders", "Gothic arches"]', 0, 'Harappan pottery features geometric fish-scale, intersecting circle, and pipal-leaf motifs.', 'National Museum New Delhi'),
('q_20', 'cat_pottery', 'Advanced', 'What purpose did terracotta ring wells serve at Keeladi?', '["Stabilizing freshwater wells in sandy river soil", "Firing bronze statues", "Storing palm-leaf scrolls", "Soundproofing music halls"]', 0, 'Interlocking terracotta rings prevented sandy riverine well walls from collapsing.', 'Keeladi Site Museum'),

('q_21', 'cat_manuscripts', 'Beginner', 'What sharp tool was used to incise letters onto dried palm-leaf manuscripts (Olai Chuvadi)?', '["Iron stylus (Ezhuthaani)", "Goose quill", "Bamboo fountain pen", "Bronze chisel"]', 0, 'Scribes used a pointed iron stylus called an Ezhuthaani to incise palm leaves.', 'Saraswathi Mahal Library'),
('q_22', 'cat_manuscripts', 'Intermediate', 'Which library in Thanjavur is renowned for preserving thousands of palm-leaf and paper manuscripts?', '["Saraswathi Mahal Library", "Nalanda Library", "Alexandria Library", "Bodleian Library"]', 0, 'The Maharaja Serfoji''s Saraswathi Mahal Library in Thanjavur is one of Asia''s oldest manuscript libraries.', 'Thanjavur Palace Complex'),
('q_23', 'cat_manuscripts', 'Beginner', 'Which ancient Egyptian artifact in the British Museum bears the same decree in three scripts?', '["The Rosetta Stone", "Code of Hammurabi", "Cyrus Cylinder", "Behistun Inscription"]', 0, 'The Rosetta Stone features Hieroglyphs, Demotic, and Ancient Greek.', 'The British Museum'),
('q_24', 'cat_manuscripts', 'Intermediate', 'Who deciphered the Mauryan Brahmi script in 1837, enabling historians to read Ashokan edicts?', '["James Prinsep", "Alexander Cunningham", "Max Müller", "Mortimer Wheeler"]', 0, 'James Prinsep deciphered Brahmi in 1837 while working in Kolkata.', 'Indian Museum Kolkata'),
('q_25', 'cat_manuscripts', 'Advanced', 'What material was bound together with a royal seal ring to record Chola and Pandya land grants?', '["Engraved copper plates", "Birch bark", "Papyrus scrolls", "Vellum"]', 0, 'Copper-plate grants (Cheppedu) preserved royal genealogies and temple endowments.', 'Epigraphia Indica'),

('q_26', 'cat_textiles', 'Beginner', 'Which Tamil Nadu town is world-famous for heavy mulberry silk sarees woven with the interlocking Korvai technique?', '["Kanchipuram", "Ooty", "Rameswaram", "Salem"]', 0, 'Kanchipuram silk weaving uses three shuttles in the Korvai method to join contrasting borders.', 'Craft Museum Archives'),
('q_27', 'cat_textiles', 'Intermediate', 'In Kalamkari textile art, what does the word "Kalam" refer to?', '["A bamboo drawing pen", "A silk loom", "A gold thread", "A stone block"]', 0, 'Kalam means pen; artisans draw freehand with a pointed bamboo pen.', 'National Handicrafts Museum'),
('q_28', 'cat_textiles', 'Intermediate', 'What evidence from Keeladi confirms yarn spinning during the Sangam era?', '["Terracotta and bone spindle whorls", "Electric looms", "Synthetic nylon threads", "Silk cocoons in glass jars"]', 0, 'Hundreds of spindle whorls used to twist cotton yarn were excavated at Keeladi.', 'Keeladi Site Museum'),
('q_29', 'cat_textiles', 'Advanced', 'Why is cotton fabric soaked in myrobalan (kadukkai) and milk before Kalamkari painting?', '["To act as a natural mordant so dyes bond permanently", "To bleach the cloth white", "To make the cloth waterproof", "To stiffen it like cardboard"]', 0, 'Tannins in myrobalan react with iron and alum mordants to fix natural dyes.', 'Traditional Textile Conservation'),
('q_30', 'cat_textiles', 'Beginner', 'What metal forms the core of authentic Kanchipuram zari thread?', '["Pure silver electroplated with gold", "Brass", "Copper only", "Aluminum"]', 0, 'Traditional Kanchipuram zari is silver thread coated with gold.', 'GI Registry Documentation'),

('q_31', 'cat_instruments', 'Beginner', 'Which ancient bow-shaped harp is extensively described in Sangam literature and Silappadikaram?', '["Yazh", "Sitar", "Harmonium", "Santoor"]', 0, 'The Yazh was the premier stringed instrument of ancient Tamilakam.', 'Tamil Music Research'),
('q_32', 'cat_instruments', 'Intermediate', 'From which single tree''s seasoned wood is a traditional Thanjavur Ekaanda Saraswati Veena carved?', '["Jackfruit wood", "Teak", "Bamboo", "Sandalwood"]', 0, 'Jackfruit wood (Palaa maram) is prized for its acoustic resonance and workability.', 'National Museum New Delhi'),
('q_33', 'cat_instruments', 'Beginner', 'How many fixed frets does a standard concert Saraswati Veena have?', '["24", "12", "7", "36"]', 0, 'The Saraswati Veena has 24 brass frets set in wax across two octaves.', 'Carnatic Musicology'),
('q_34', 'cat_instruments', 'Intermediate', 'What does the Sanskrit root "mrit-anga" in Mridangam literally mean?', '["Body of clay", "Voice of wind", "String of gold", "Wood of forest"]', 0, 'Early predecessors of the barrel drum had terracotta clay bodies.', 'South Indian Percussion Heritage'),
('q_35', 'cat_instruments', 'Advanced', 'In ancient Tamil music theory, what term refers to melodic scales/modes associated with specific landscapes?', '["Pann", "Tala", "Shruti", "Gamakam"]', 0, 'Pann is the ancient Tamil modal system later correlated with Carnatic ragas.', 'Silappadikaram Studies'),

('q_36', 'cat_architecture', 'Beginner', 'Which Chola king built the Brihadeeswarar Temple at Thanjavur around 1010 CE?', '["Rajaraja Chola I", "Rajendra Chola I", "Karikala Chola", "Vikrama Chola"]', 0, 'Rajaraja Chola I commissioned the Big Temple in Thanjavur.', 'ASI Great Living Chola Temples'),
('q_37', 'cat_architecture', 'Intermediate', 'How high is the granite Sri Vimana tower of the Brihadeeswarar Temple in Thanjavur?', '["Approximately 66 meters", "15 meters", "120 meters", "25 meters"]', 0, 'The hollow-core interlocking granite vimana rises ~66 meters (216 feet).', 'ASI Monument Survey'),
('q_38', 'cat_architecture', 'Beginner', 'Which coastal Tamil Nadu town is famous for Pallava monolithic Pancha Rathas and the Shore Temple?', '["Mamallapuram (Mahabalipuram)", "Kanyakumari", "Vellore", "Coimbatore"]', 0, 'Mamallapuram is a UNESCO World Heritage site of Pallava rock-cut and structural architecture.', 'UNESCO World Heritage'),
('q_39', 'cat_architecture', 'Intermediate', 'Which Nubian temple was dismantled block-by-block and reconstructed inside The Metropolitan Museum of Art?', '["Temple of Dendur", "Parthenon", "Abu Simbel", "Karnak"]', 0, 'The Temple of Dendur was saved from Lake Nasser flooding and gifted to the US in the 1960s.', 'The Met Open Access'),
('q_40', 'cat_architecture', 'Advanced', 'What architectural term describes the mythical lion-elephant guardian carved on Madurai Nayak mandapa pillars?', '["Yali", "Torana", "Stupa", "Gopuram"]', 0, 'Yali (Vyala) pillars are hallmarks of Vijayanagara and Madurai Nayak mandapas.', 'Madurai Heritage Survey'),

('q_41', 'cat_tamil', 'Beginner', 'Along which river valley is the Sangam-era archaeological site of Keeladi located?', '["Vaigai River", "Kaveri River", "Ganga River", "Godavari River"]', 0, 'Keeladi lies along the Vaigai River basin near Madurai.', 'TN Dept of Archaeology'),
('q_42', 'cat_tamil', 'Intermediate', 'What is a "Nadukal" in Sangam-era Tamil culture?', '["An inscribed memorial hero stone", "A gold coin", "A temple bell", "A type of silk"]', 0, 'Nadukal stones honored warriors who fell defending their communities.', 'Tamil Nadu Epigraphy'),
('q_43', 'cat_tamil', 'Intermediate', 'Which Sangam epic describes the ancient port city of Poompuhar and the musical traditions of the Yazh?', '["Silappadikaram", "Arthashastra", "Mahabhashya", "Meghaduta"]', 0, 'Ilango Adigal''s Silappadikaram is a rich source on Sangam urban life and performing arts.', 'Classical Tamil Literature'),
('q_44', 'cat_tamil', 'Beginner', 'What gaming artifacts made of ivory and terracotta were excavated at Keeladi?', '["Cubical and oblong dice", "Chess clocks", "Dominoes in plastic", "Playing cards"]', 0, 'Ivory and terracotta dice show recreational board games in Sangam towns.', 'Keeladi Site Museum'),
('q_45', 'cat_tamil', 'Advanced', 'Which ancient Tamil grammar treatise precedes the later Sangam anthologies and discusses landscape poetry (Tinai)?', '["Tolkappiyam", "Tirukkural", "Manimekalai", "Kambaramayanam"]', 0, 'Tolkappiyam is the earliest surviving Tamil grammatical and poetic treatise.', 'Classical Tamil Studies'),

('q_46', 'cat_indian', 'Beginner', 'At which Indus Valley site was the 10.5 cm bronze "Dancing Girl" statuette discovered?', '["Mohenjo-daro", "Kalibangan", "Rakhigarhi", "Lothal"]', 0, 'Excavated at Mohenjo-daro in 1926, it is housed in the National Museum, New Delhi.', 'National Museum New Delhi'),
('q_47', 'cat_indian', 'Intermediate', 'Why were Harappan steatite seals like the Pashupati seal carved in negative relief?', '["To leave a raised positive impression on wet clay", "To hold incense", "To use as jewelry", "To sharpen bronze knives"]', 0, 'Stamping wet clay on trade bundles produced a legible raised seal impression.', 'Harappan Archaeology'),
('q_48', 'cat_indian', 'Beginner', 'Which is the oldest multipurpose museum in India, founded in 1814?', '["Indian Museum, Kolkata", "Government Museum, Chennai", "National Museum, New Delhi", "Salar Jung Museum"]', 0, 'Founded in 1814 by the Asiatic Society of Bengal, the Indian Museum is India''s oldest museum.', 'Indian Museum Kolkata'),
('q_49', 'cat_indian', 'Intermediate', 'What chemical component in Bidar Fort soil turns Bidriware alloy jet black?', '["Potassium nitrate (saltpeter)", "Sulfuric acid", "Mercury", "Iron filings"]', 0, 'Potassium nitrate in Bidar fort soil oxidizes the zinc-copper surface while leaving silver untouched.', 'Salar Jung Museum'),
('q_50', 'cat_indian', 'Advanced', 'What Babylonian monument in the Louvre preserves 282 laws in Akkadian cuneiform?', '["Code of Hammurabi Stele", "Rosetta Stone", "Winged Victory", "Bharhut Railing"]', 0, 'The basalt stele of Hammurabi (~1750 BCE) is a foundational legal monument.', 'Musée du Louvre');

-- ==========================================
-- 7. HISTORICAL TIMELINE ENTRIES (15)
-- ==========================================
INSERT OR IGNORE INTO timeline_entries (id, era_title, era_title_ta, period_range, sort_year, region, summary, key_highlights, related_museum_id, category_id) VALUES
('tl_01', 'Mature Harappan Civilization', 'முதிர்ந்த ஹரப்பா நாகரிகம்', 'c. 2600 – 1900 BCE', -2600, 'Indus & Ghaggar-Hakra Basins',
 'Planned brick cities with covered drainage, standardized weights, steatite seals, and early lost-wax bronze metallurgy.',
 'Dancing Girl bronze, Pashupati seal, painted black-on-red pottery', 'mus_delhi', 'cat_indian'),
('tl_02', 'Old Babylonian Legal Tradition', 'பழைய பாபிலோனிய காலம்', 'c. 1750 BCE', -1750, 'Mesopotamia',
 'Codification of civic, agricultural, and commercial laws on monumental basalt steles.',
 'Code of Hammurabi Stele in Akkadian cuneiform', 'mus_louvre', 'cat_manuscripts'),
('tl_03', 'Tamil Nadu Iron Age & Megalithic Urns', 'தமிழ்நாடு இரும்புக் காலம்', 'c. 1000 – 500 BCE', -1000, 'Adichanallur & South India',
 'Megalithic urn burials, early iron smelting, gold diadems, and black-and-red ware ceramics.',
 'Adichanallur Mudhumakkal Thaazhi burial urns', 'mus_chennai', 'cat_pottery'),
('tl_04', 'Keeladi & Early Sangam Urbanism', 'கீழடி & தொடக்க சங்க காலம்', 'c. 6th – 3rd Century BCE', -600, 'Vaigai River Valley, Tamil Nadu',
 'Literate urban settlements with brick structures, terracotta ring wells, spindle whorls, and Tamil-Brahmi inscribed pottery.',
 'Tamil-Brahmi potsherds, ivory dice, weaving whorls', 'mus_keeladi', 'cat_tamil'),
('tl_05', 'Mauryan Empire & Ashokan Edicts', 'மௌரியப் பேரரசு & அசோகர் கல்வெட்டுகள்', 'c. 322 – 185 BCE', -322, 'Pan-Indian Subcontinent',
 'First pan-Indian imperial administration using Prakrit and Brahmi rock/pillar edicts.',
 'Ashokan Pillars, Chunar sandstone polish, Dhamma edicts', 'mus_kolkata', 'cat_manuscripts'),
('tl_06', 'Shunga & Satavahana Narrative Art', 'சுங்கர் & சாதவாகனக் கலை', 'c. 2nd BCE – 2nd Century CE', -200, 'Central & Deccan India',
 'Stone stupa railings and medallions depicting Jataka stories with early Brahmi labels.',
 'Bharhut Stupa railings, Amaravati limestone medallions', 'mus_kolkata', 'cat_sculptures'),
('tl_07', 'Ptolemaic & Hellenistic World', 'தாலமிக் & ஹெலனிஸ்டிக் காலம்', 'c. 300 – 30 BCE', -196, 'Mediterranean & Egypt',
 'Multilingual decrees and dynamic marble sculpture connecting Greek and Egyptian traditions.',
 'Rosetta Stone (196 BCE), Winged Victory of Samothrace', 'mus_british', 'cat_manuscripts'),
('tl_08', 'Classical Sangam Age & Indo-Roman Trade', 'செவ்வியல் சங்க காலம் & ரோமானிய வணிகம்', 'c. 3rd BCE – 3rd Century CE', -100, 'Tamilagam (Chera, Chola, Pandya)',
 'Flourishing classical Tamil poetry, Nadukal hero stones, Yazh music, and maritime spice/textile trade with Rome.',
 'Pandya fish coins, Roman Aureus hoards, Silappadikaram', 'mus_chennai', 'cat_tamil'),
('tl_09', 'Gupta Golden Age', 'குப்தர் பொற்காலம்', 'c. 320 – 550 CE', 320, 'North & Central India',
 'Classical Sanskrit literature, Ajanta mural mastery, and finely struck gold dinar coinage.',
 'Samudragupta Veena coin, Ajanta Padmapani tradition', 'mus_delhi', 'cat_indian'),
('tl_10', 'Pallava Rock-Cut & Structural Architecture', 'பல்லவர் குடைவரை & கற்றளிக் கலை', 'c. 600 – 850 CE', 600, 'Kanchipuram & Mamallapuram, Tamil Nadu',
 'Pioneering granite cave temples, monolithic Pancha Rathas, and early structural shore temples.',
 'Mamallapuram Shore Temple, Somaskanda reliefs', 'mus_chennai', 'cat_architecture'),
('tl_11', 'Imperial Chola Period', 'பிற்காலச் சோழர் பேரரசு', 'c. 850 – 1279 CE', 985, 'Thanjavur & Gangaikonda Cholapuram',
 'Zenith of Panchaloha lost-wax bronzes, monumental granite vimanas, copper-plate grants, and temple murals.',
 'Chola Nataraja bronze, Brihadeeswarar Temple (1010 CE)', 'mus_thanjavur', 'cat_sculptures'),
('tl_12', 'Deccan & Nayak Cultural Synthesis', 'தக்காண & நாயக்கர் காலம்', 'c. 16th – 18th Century CE', 1600, 'Hyderabad, Madurai & Thanjavur',
 'Deccani miniature painting, Bidriware metalcraft, musical mandapa pillars, and Tanjore gold-leaf art.',
 'Golconda miniatures, Bidriware, Madurai Nayak pillars', 'mus_salarjung', 'cat_paintings'),
('tl_13', 'Birth of Public Museums in Europe & India', 'பொது அருங்காட்சியகங்களின் தோற்றம்', '1753 – 1851 CE', 1753, 'London, Paris, Kolkata, Chennai',
 'Transition from royal cabinets to public educational museums: British Museum (1753), Louvre (1793), Indian Museum (1814), Chennai (1851).',
 'Systematic archaeology, epigraphy, and conservation science', 'mus_kolkata', 'cat_indian'),
('tl_14', 'Post-Independence National Preservation', 'சுதந்திரத்திற்குப் பிந்தைய பாரம்பரியப் பாதுகாப்பு', '1949 – 1970 CE', 1949, 'New Delhi, Hyderabad, Madurai',
 'Establishment of National Museum New Delhi (1949), Salar Jung Museum (1951), and UNESCO Nubian temple rescues.',
 'National heritage repositories & international conservation', 'mus_delhi', 'cat_architecture'),
('tl_15', 'Modern Digital Heritage & Keeladi Era', 'நவீன டிஜிட்டல் மரபு & கீழடி ஆய்வு', '2000 – Present', 2023, 'Tamil Nadu & Global',
 'Scientific radiocarbon dating at Keeladi (2023 museum), GI-tagged crafts, and digital museum activity books like Museora.',
 'Keeladi Site Museum, Open Access digital archives', 'mus_keeladi', 'cat_tamil');

-- ==========================================
-- 8. ACHIEVEMENT BADGES (10)
-- ==========================================
INSERT OR IGNORE INTO achievements (id, title, description, icon_name, requirement_type, requirement_count, points_reward) VALUES
('ach_first_step', 'First Step in Heritage', 'Complete your very first interactive museum activity.', 'emoji_events', 'activities_completed', 1, 25),
('ach_curious_scholar', 'Curious Scholar', 'Complete 5 interactive activities across activity books.', 'school', 'activities_completed', 5, 50),
('ach_activity_master', 'Activity Book Master', 'Complete 15 interactive activities.', 'workspace_premium', 'activities_completed', 15, 150),
('ach_quiz_starter', 'Quiz Initiate', 'Complete your first cultural heritage quiz.', 'quiz', 'quizzes_passed', 1, 25),
('ach_quiz_champion', 'Heritage Quiz Champion', 'Score 80% or higher on 3 quizzes.', 'military_tech', 'quizzes_passed', 3, 100),
('ach_museum_walker', 'Museum Walker', 'Bookmark 3 museums or artifacts for personal study.', 'bookmark', 'bookmarks_saved', 3, 40),
('ach_collector', 'Curator''s Eye', 'Save 10 bookmarks across museums and artifacts.', 'collections_bookmark', 'bookmarks_saved', 10, 100),
('ach_journalist', 'Heritage Chronicler', 'Write your first personal note in My Heritage Journal.', 'edit_note', 'notes_created', 1, 30),
('ach_field_archivist', 'Field Archivist', 'Record 5 entries in My Heritage Journal.', 'menu_book', 'notes_created', 5, 100),
('ach_tamil_explorer', 'Sangam & Chola Explorer', 'Explore artifacts and complete activities in Tamil heritage.', 'auto_awesome', 'activities_completed', 10, 120);
