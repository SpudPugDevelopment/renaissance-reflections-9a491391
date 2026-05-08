import art1 from "@/assets/art-1.jpg";
import art2 from "@/assets/art-2.jpg";
import art3 from "@/assets/art-3.jpg";
import art4 from "@/assets/art-4.jpg";
import art5 from "@/assets/art-5.jpg";
import art6 from "@/assets/art-6.jpg";
import art7 from "@/assets/art-7.jpg";
import art8 from "@/assets/art-8.jpg";
import art9 from "@/assets/art-9.jpg";
import art10 from "@/assets/art-10.jpg";
import art11 from "@/assets/art-11.jpg";
import art12 from "@/assets/art-12.jpg";
import art13 from "@/assets/art-13.jpg";
import art14 from "@/assets/art-14.jpg";
import art15 from "@/assets/art-15.jpg";

export type Verse = {
  reference: string;
  text: string;
  context: string;
  art: string;
};

const ART = [
  art1,
  art2,
  art3,
  art4,
  art5,
  art6,
  art7,
  art8,
  art9,
  art10,
  art11,
  art12,
  art13,
  art14,
  art15,
];

export const RAW: Omit<Verse, "art">[] = [
  {
    reference: "Ezekiel 23:20",
    text: "There she lusted after her lovers, whose genitals were like those of donkeys and whose emission was like that of horses.",
    context:
      "The prophet Ezekiel, getting graphic about Jerusalem's metaphorical infidelity. NSFW edition.",
  },
  {
    reference: "2 Kings 2:23-24",
    text: "Some boys came out of the town and jeered at him. 'Get out of here, baldy!' they said. He called down a curse, and two bears came and mauled forty-two of the boys.",
    context: "Elisha, defender of receding hairlines, summons divine bears against schoolchildren.",
  },
  {
    reference: "Deuteronomy 25:11-12",
    text: "If two men are fighting and the wife of one comes to rescue her husband, and she reaches out and seizes him by his private parts, you shall cut off her hand. Show her no pity.",
    context: "Mosaic law. Specific. Strangely specific.",
  },
  {
    reference: "Judges 19:29",
    text: "When he reached home, he took a knife and cut up his concubine, limb by limb, into twelve parts and sent them into all the areas of Israel.",
    context: "An express-mail solution from a man with poor conflict-resolution skills.",
  },
  {
    reference: "Numbers 31:17-18",
    text: "Now kill all the boys. And kill every woman who has slept with a man, but save for yourselves every girl who has never slept with a man.",
    context: "Moses, returning from Midian, with logistics that did not age well.",
  },
  {
    reference: "1 Samuel 18:27",
    text: "David took his men with him and went out and killed two hundred Philistines and brought back their foreskins. They counted out the full number to the king so that David might become the king's son-in-law.",
    context: "The world's most uncomfortable dowry receipt.",
  },
  {
    reference: "Genesis 19:30-36",
    text: "Lot's daughters got their father to drink wine, and the older one went in and slept with him… The next night the younger one also went in and slept with him.",
    context: "Post-apocalyptic family planning. Don't try this at home.",
  },
  {
    reference: "Leviticus 20:13",
    text: "If a man also lie with mankind, as he lieth with a woman, both of them have committed an abomination: they shall surely be put to death.",
    context: "The verse that launched a thousand bad arguments.",
  },
  {
    reference: "Deuteronomy 22:28-29",
    text: "If a man happens to meet a virgin who is not pledged to be married and rapes her and they are discovered, he shall pay her father fifty shekels of silver. He must marry the young woman, for he has violated her.",
    context: "Bronze-age criminal justice. Pay fifty shekels, keep the victim.",
  },
  {
    reference: "Hosea 1:2",
    text: "When the Lord began to speak through Hosea, the Lord said to him, 'Go, marry a promiscuous woman and have children with her.'",
    context: "God's first commandment to Hosea: do an object lesson with someone's life.",
  },
  {
    reference: "Exodus 21:20-21",
    text: "Anyone who beats their male or female slave with a rod must be punished if the slave dies as a direct result, but they are not to be punished if the slave recovers after a day or two, since the slave is their property.",
    context: "Property law. Yes, that one.",
  },
  {
    reference: "Numbers 5:27",
    text: "If she has made herself impure and been unfaithful to her husband, this will be the result: When she is made to drink the water that brings a curse, it will enter her, her abdomen will swell and her thigh waste away, and she will become a curse.",
    context: "The bitter water trial — biblical lie-detector by potion.",
  },
  {
    reference: "Ezekiel 4:12",
    text: "Eat the food as you would a loaf of barley bread; bake it in the sight of the people, using human excrement for fuel.",
    context: "God assigning Ezekiel the worst recipe in scripture.",
  },
  {
    reference: "Judges 1:6-7",
    text: "Adoni-Bezek fled, but they chased him and caught him, and cut off his thumbs and big toes.",
    context: "Ancient Near Eastern warfare. Mobility-impairment edition.",
  },
  {
    reference: "Song of Solomon 7:7-8",
    text: "Your stature is like that of the palm, and your breasts like clusters of fruit. I said, 'I will climb the palm tree; I will take hold of its fruit.'",
    context: "The Bible's horniest book, doing its thing.",
  },
  {
    reference: "Genesis 38:9-10",
    text: "But Onan knew that the offspring would not be his; so whenever he slept with his brother's wife, he spilled his semen on the ground to keep from providing offspring for his brother. What he did was wicked in the Lord's sight; so the Lord put him to death also.",
    context: "Death by interrupted coitus. Genesis is wild.",
  },
  {
    reference: "Ezekiel 16:25",
    text: "At every street corner you built your lofty shrines and degraded your beauty, spreading your legs with increasing promiscuity to anyone who passed by.",
    context: "Ezekiel's metaphor game is, uh, vivid.",
  },
  {
    reference: "2 Samuel 13:14",
    text: "But he refused to listen to her, and since he was stronger than she, he raped her.",
    context: "Amnon and Tamar. The Bible does not pull punches.",
  },
  {
    reference: "Genesis 9:20-22",
    text: "Noah… drank some of its wine, became drunk and lay uncovered inside his tent. Ham, the father of Canaan, saw his father naked and told his two brothers outside.",
    context: "Post-flood Noah: naked, drunk, and grounding his grandson for it.",
  },
  {
    reference: "1 Samuel 15:3",
    text: "Now go, attack the Amalekites and totally destroy all that belongs to them. Do not spare them; put to death men and women, children and infants, cattle and sheep, camels and donkeys.",
    context: "Divine command, livestock included.",
  },
  {
    reference: "Joshua 10:40",
    text: "So Joshua subdued the whole region… He left no survivors. He totally destroyed all who breathed, just as the Lord, the God of Israel, had commanded.",
    context: "Joshua's conquest highlight reel.",
  },
  {
    reference: "Judges 11:30-39",
    text: "Jephthah made a vow to the Lord: 'If you give the Ammonites into my hands, whatever comes out of the door of my house to meet me… will be the Lord's, and I will sacrifice it.' …His daughter came out to meet him… After two months, she returned to her father, and he did to her as he had vowed.",
    context: "Don't make rash promises. Especially this one.",
  },
  {
    reference: "2 Kings 6:28-29",
    text: "She answered, 'This woman said to me, Give up your son so we may eat him today, and tomorrow we'll eat my son. So we cooked my son and ate him.'",
    context: "Siege cuisine. Truly, the worst chapter.",
  },
  {
    reference: "Leviticus 21:9",
    text: "If a priest's daughter defiles herself by becoming a prostitute, she disgraces her father; she must be burned in the fire.",
    context: "Levitical career counseling.",
  },
  {
    reference: "Deuteronomy 21:18-21",
    text: "If someone has a stubborn and rebellious son… all the men of his town shall stone him to death.",
    context: "Iron-age parenting.",
  },
  {
    reference: "Numbers 15:32-36",
    text: "While the Israelites were in the wilderness, a man was found gathering wood on the Sabbath day… Then the Lord said to Moses, 'The man must die. The whole assembly must stone him outside the camp.'",
    context: "Capital punishment for kindling collection.",
  },
  {
    reference: "Genesis 22:2",
    text: "Then God said, 'Take your son, your only son, whom you love—Isaac—and go to the region of Moriah. Sacrifice him there as a burnt offering.'",
    context: "The original parenting test from hell.",
  },
  {
    reference: "1 Samuel 15:33",
    text: "And Samuel hewed Agag in pieces before the Lord in Gilgal.",
    context: "Samuel: prophet, judge, butcher.",
  },
  {
    reference: "Judges 3:21-22",
    text: "Ehud reached with his left hand, drew the sword from his right thigh and plunged it into the king's belly. Even the handle sank in after the blade, and his bowels discharged.",
    context: "Ehud's assassination of Eglon. With bonus bowel detail.",
  },
  {
    reference: "Judges 4:21",
    text: "But Jael, Heber's wife, picked up a tent peg and a hammer… She drove the peg through his temple into the ground, and he died.",
    context: "Jael invents tent-peg lobotomy.",
  },
  {
    reference: "2 Kings 9:35-37",
    text: "But when they went out to bury her, they found nothing except her skull, her feet and her hands.",
    context: "Jezebel: eaten by dogs, off-screen, on-brand.",
  },
  {
    reference: "Genesis 19:5",
    text: "They called to Lot, 'Where are the men who came to you tonight? Bring them out to us so that we can have sex with them.'",
    context: "The Sodom welcoming committee.",
  },
  {
    reference: "Genesis 19:8",
    text: "Look, I have two daughters who have never slept with a man. Let me bring them out to you, and you can do what you like with them.",
    context: "Lot, a man with… priorities.",
  },
  {
    reference: "Exodus 22:18",
    text: "Do not allow a sorceress to live.",
    context: "The verse responsible for several centuries of unpleasantness.",
  },
  {
    reference: "Leviticus 25:44-46",
    text: "Your male and female slaves are to come from the nations around you; from them you may buy slaves… You can bequeath them to your children as inherited property and can make them slaves for life.",
    context: "Levitical estate planning.",
  },
  {
    reference: "Deuteronomy 23:1",
    text: "No one who has been emasculated by crushing or cutting may enter the assembly of the Lord.",
    context: "Bronze-age bouncer policy.",
  },
  {
    reference: "Deuteronomy 23:12-13",
    text: "Designate a place outside the camp where you can go to relieve yourself. As part of your equipment have something to dig with, and when you relieve yourself, dig a hole and cover up your excrement.",
    context: "Mosaic camping protocol.",
  },
  {
    reference: "1 Kings 11:3",
    text: "He had seven hundred wives of royal birth and three hundred concubines, and his wives led him astray.",
    context: "Solomon's calendar app must have been chaos.",
  },
  {
    reference: "Genesis 16:4",
    text: "He slept with Hagar, and she conceived. When she knew she was pregnant, she began to despise her mistress.",
    context: "Family planning, biblical edition.",
  },
  {
    reference: "Genesis 30:3",
    text: "Then she said, 'Here is Bilhah, my servant. Sleep with her so that she can bear children for me.'",
    context: "Surrogacy with extra steps.",
  },
  {
    reference: "Numbers 22:28",
    text: "Then the Lord opened the donkey's mouth, and it said to Balaam, 'What have I done to you to make you beat me these three times?'",
    context: "The Bible's first talking-animal complaint.",
  },
  {
    reference: "1 Samuel 5:9",
    text: "The Lord's hand was against that city, throwing it into a great panic. He afflicted the people of the city, both young and old, with an outbreak of tumors.",
    context: "The plague of hemorrhoids. Yes, really.",
  },
  {
    reference: "1 Samuel 6:4-5",
    text: "They replied, 'Five gold tumors and five gold rats… Make models of the tumors and of the rats that are destroying the country, and give glory to Israel's god.'",
    context: "Hemorrhoid souvenirs as a reconciliation gift.",
  },
  {
    reference: "Isaiah 20:2-3",
    text: "He said to him, 'Take off the sackcloth from your body and the sandals from your feet.' And he did so, going around stripped and barefoot. Then the Lord said, 'Just as my servant Isaiah has gone stripped and barefoot for three years…'",
    context: "Three-year naked performance art, divinely commissioned.",
  },
  {
    reference: "Ezekiel 4:4-6",
    text: "Then lie on your left side and put the sin of the people of Israel upon yourself. You are to bear their sin for the number of days you lie on your side. …three hundred and ninety days.",
    context: "God prescribes a 390-day side-lying retreat.",
  },
  {
    reference: "Hosea 3:1",
    text: "The Lord said to me, 'Go, show your love to your wife again, though she is loved by another man and is an adulteress.'",
    context: "Hosea's marriage saga, season two.",
  },
  {
    reference: "Genesis 34:25",
    text: "Three days later, while all of them were still in pain, two of Jacob's sons… took their swords and attacked the unsuspecting city, killing every male.",
    context: "Mass-circumcision sneak attack.",
  },
  {
    reference: "Joshua 6:21",
    text: "They devoted the city to the Lord and destroyed with the sword every living thing in it—men and women, young and old, cattle, sheep and donkeys.",
    context: "Jericho's grand opening went poorly.",
  },
  {
    reference: "Judges 8:30",
    text: "He had seventy sons of his own, for he had many wives.",
    context: "Gideon, productively.",
  },
  {
    reference: "2 Samuel 11:4",
    text: "David sent messengers to get her. She came to him, and he slept with her.",
    context: "The Bathsheba situation. Famously not great.",
  },
  {
    reference: "2 Samuel 11:15",
    text: "In it he wrote, 'Put Uriah out in front where the fighting is fiercest. Then withdraw from him so he will be struck down and die.'",
    context: "David escalates from adultery to engineered homicide.",
  },
  {
    reference: "2 Samuel 16:22",
    text: "So they pitched a tent for Absalom on the roof, and he slept with his father's concubines in the sight of all Israel.",
    context: "Rooftop succession statement.",
  },
  {
    reference: "1 Kings 18:27",
    text: "At noon Elijah began to taunt them. 'Shout louder!' he said. 'Surely he is a god! Perhaps he is deep in thought, or busy, or traveling. Maybe he is sleeping and must be awakened.'",
    context: "Elijah, suggesting the rival god might be on the toilet.",
  },
  {
    reference: "2 Kings 1:10",
    text: "Elijah answered the captain, 'If I am a man of God, may fire come down from heaven and consume you and your fifty men!' Then fire fell from heaven and consumed the captain and his men.",
    context: "Elijah declines a meeting.",
  },
  {
    reference: "Acts 5:5",
    text: "When Ananias heard this, he fell down and died. And great fear seized all who heard what had happened.",
    context: "Spiritual accounting fraud, instant penalty.",
  },
  {
    reference: "Acts 12:23",
    text: "Immediately, because Herod did not give praise to God, an angel of the Lord struck him down, and he was eaten by worms and died.",
    context: "Worms: nature's audit team.",
  },
  {
    reference: "Genesis 6:4",
    text: "The Nephilim were on the earth in those days—and also afterward—when the sons of God went to the daughters of humans and had children by them.",
    context: "Bronze-age Marvel team-up.",
  },
  {
    reference: "Numbers 16:32",
    text: "And the earth opened its mouth and swallowed them and their households, and all those associated with Korah, together with their possessions.",
    context: "Geological HR.",
  },
  {
    reference: "Deuteronomy 28:53",
    text: "Because of the suffering your enemy will inflict on you during the siege, you will eat the fruit of the womb, the flesh of the sons and daughters the Lord your God has given you.",
    context: "A truly upbeat blessing.",
  },
  {
    reference: "Deuteronomy 28:57",
    text: "She will secretly eat them during the siege and in the distress that your enemy will inflict on you in your cities.",
    context: "Curses from Deuteronomy 28: still bleak.",
  },
  {
    reference: "Job 2:7",
    text: "So Satan went out from the presence of the Lord and afflicted Job with painful sores from the soles of his feet to the crown of his head.",
    context: "Cosmic bet, painful losses.",
  },
  {
    reference: "Psalm 137:9",
    text: "Happy is the one who seizes your infants and dashes them against the rocks.",
    context: "The Psalter's most uncomfortable closer.",
  },
  {
    reference: "Proverbs 30:17",
    text: "The eye that mocks a father, that scorns an aged mother, will be pecked out by the ravens of the valley, will be eaten by the vultures.",
    context: "Proverbs threatens you with birds.",
  },
  {
    reference: "Ecclesiastes 9:10",
    text: "Whatever your hand finds to do, do it with all your might, for in the realm of the dead, where you are going, there is neither working nor planning nor knowledge nor wisdom.",
    context: "Ecclesiastes: the original goth phase.",
  },
  {
    reference: "Isaiah 13:16",
    text: "Their infants will be dashed to pieces before their eyes; their houses will be looted and their wives violated.",
    context: "Isaiah's prophecy against Babylon. Heavy stuff.",
  },
  {
    reference: "Isaiah 36:12",
    text: "Hasn't my master sent me to say these things to the men sitting on the wall—who, like you, will have to eat their own excrement and drink their own urine?",
    context: "Bronze-age trash talk, peak form.",
  },
  {
    reference: "Jeremiah 19:9",
    text: "I will make them eat the flesh of their sons and daughters, and they will eat one another's flesh because their enemies will press the siege so hard against them.",
    context: "Jeremiah, doing his lamentation thing.",
  },
  {
    reference: "Lamentations 4:10",
    text: "With their own hands compassionate women have cooked their own children, who became their food when my people were destroyed.",
    context: "The book is literally called Lamentations.",
  },
  {
    reference: "Ezekiel 23:21",
    text: "So you longed for the lewdness of your youth, when in Egypt your bosom was caressed and your young breasts fondled.",
    context: "Ezekiel 23: still going.",
  },
  {
    reference: "Hosea 13:16",
    text: "Their little ones will be dashed to the ground, their pregnant women ripped open.",
    context: "Hosea closes strong.",
  },
  {
    reference: "Nahum 3:5-6",
    text: "I will lift your skirts over your face. I will show the nations your nakedness and the kingdoms your shame. I will pelt you with filth, I will treat you with contempt.",
    context: "Nahum, holding nothing back.",
  },
  {
    reference: "Zechariah 14:12",
    text: "Their flesh will rot while they are still standing on their feet, their eyes will rot in their sockets, and their tongues will rot in their mouths.",
    context: "Zechariah's body-horror chapter.",
  },
  {
    reference: "Malachi 2:3",
    text: "I will smear on your faces the dung from your festival sacrifices, and you will be carried off with it.",
    context: "Old Testament insults: peerless.",
  },
  {
    reference: "Matthew 10:34",
    text: "Do not suppose that I have come to bring peace to the earth. I did not come to bring peace, but a sword.",
    context: "Jesus, off-brand quote.",
  },
  {
    reference: "Matthew 19:12",
    text: "For there are eunuchs who were born that way, and there are eunuchs who have been made eunuchs by others—and there are those who choose to live like eunuchs for the sake of the kingdom of heaven.",
    context: "Matthew's eunuch policy explainer.",
  },
  {
    reference: "Mark 11:13-14",
    text: "Seeing in the distance a fig tree in leaf, he went to find out if it had any fruit… because it was not the season for figs. Then he said to the tree, 'May no one ever eat fruit from you again.'",
    context: "Jesus cancels a fig tree out of season.",
  },
  {
    reference: "Luke 14:26",
    text: "If anyone comes to me and does not hate father and mother, wife and children, brothers and sisters—yes, even their own life—such a person cannot be my disciple.",
    context: "Discipleship, the strong opening pitch.",
  },
  {
    reference: "1 Corinthians 14:34",
    text: "Women should remain silent in the churches. They are not allowed to speak, but must be in submission, as the law says.",
    context: "Paul, going viral on Twitter circa 55 AD.",
  },
  {
    reference: "1 Timothy 2:12",
    text: "I do not permit a woman to teach or to assume authority over a man; she must be quiet.",
    context: "1 Timothy: bad takes hall of fame.",
  },
  {
    reference: "Revelation 14:20",
    text: "They were trampled in the winepress outside the city, and blood flowed out of the press, rising as high as the horses' bridles for a distance of 1,600 stadia.",
    context: "Revelation's blood-flood logistics.",
  },
  {
    reference: "Revelation 9:6",
    text: "During those days people will seek death but will not find it; they will long to die, but death will elude them.",
    context: "Revelation, mood.",
  },
  {
    reference: "Genesis 38:24",
    text: "Judah said, 'Bring her out and have her burned to death!'",
    context: "Family law, Genesis edition.",
  },
  {
    reference: "Genesis 38:8-9",
    text: "Then Judah said to Onan, 'Sleep with your brother's wife and fulfill your duty to her as a brother-in-law to raise up offspring for your brother.'",
    context: "Levirate marriage, freshly awkward.",
  },
  {
    reference: "Exodus 4:24-25",
    text: "At a lodging place on the way, the Lord met Moses and was about to kill him. But Zipporah took a flint knife, cut off her son's foreskin and touched Moses' feet with it.",
    context: "The weirdest 60 seconds in Exodus.",
  },
  {
    reference: "Exodus 11:5",
    text: "Every firstborn son in Egypt will die, from the firstborn son of Pharaoh… to the firstborn son of the female slave… and all the firstborn of the cattle as well.",
    context: "Plague ten: no exceptions.",
  },
  {
    reference: "Exodus 32:27-28",
    text: "Each man strap a sword to his side. Go back and forth through the camp from one end to the other, each killing his brother and friend and neighbor. …and that day about three thousand of the people died.",
    context: "Golden calf cleanup, Levite division.",
  },
  {
    reference: "Leviticus 11:7-8",
    text: "And the pig, though it has a divided hoof, does not chew the cud; it is unclean for you. You must not eat their meat or touch their carcasses.",
    context: "Bacon, formally banned.",
  },
  {
    reference: "Leviticus 12:2-5",
    text: "A woman who becomes pregnant and gives birth to a son will be ceremonially unclean for seven days… If she gives birth to a daughter, for two weeks the woman will be unclean.",
    context: "Postpartum policy, with gendered double penalty.",
  },
  {
    reference: "Leviticus 15:19",
    text: "When a woman has her regular flow of blood, the impurity of her monthly period will last seven days, and anyone who touches her will be unclean till evening.",
    context: "Levitical period tracking.",
  },
  {
    reference: "Leviticus 19:19",
    text: "Do not wear clothing woven of two kinds of material.",
    context: "Sorry, your poly-cotton tee is an abomination.",
  },
  {
    reference: "Leviticus 19:27",
    text: "Do not cut the hair at the sides of your head or clip off the edges of your beard.",
    context: "Levitical grooming code.",
  },
  {
    reference: "Leviticus 20:9",
    text: "Anyone who curses their father or mother is to be put to death.",
    context: "Levitical family discourse policy.",
  },
  {
    reference: "Leviticus 20:10",
    text: "If a man commits adultery with another man's wife—with the wife of his neighbor—both the adulterer and the adulteress are to be put to death.",
    context: "Levitical marriage counseling.",
  },
  {
    reference: "Leviticus 20:18",
    text: "If a man has sexual relations with a woman during her monthly period… both of them must be cut off from their people.",
    context: "Leviticus stays mad about menstruation.",
  },
  {
    reference: "Leviticus 24:16",
    text: "Anyone who blasphemes the name of the Lord is to be put to death. The entire assembly must stone them.",
    context: "Bronze-age content moderation.",
  },
  {
    reference: "Numbers 11:33",
    text: "But while the meat was still between their teeth and before it could be consumed, the anger of the Lord burned against the people, and he struck them with a severe plague.",
    context: "Quail buffet, divine consequences.",
  },
  {
    reference: "Numbers 25:8",
    text: "And followed the Israelite into the tent. He drove the spear into both of them, right through the Israelite man and into the woman's stomach.",
    context: "Phinehas: zealous, stabby.",
  },
  {
    reference: "Deuteronomy 13:6-10",
    text: "If your very own brother, or your son or daughter, or the wife you love… secretly entices you, saying, 'Let us go and worship other gods'… you must certainly put them to death. Your hand must be the first in putting them to death.",
    context: "Family loyalty, Deuteronomy edition.",
  },
  {
    reference: "Deuteronomy 22:5",
    text: "A woman must not wear men's clothing, nor a man wear women's clothing, for the Lord your God detests anyone who does this.",
    context: "Bronze-age dress code.",
  },
  {
    reference: "Deuteronomy 22:13-21",
    text: "If… no proof of the young woman's virginity can be found… they shall bring her to the door of her father's house and there the men of her town shall stone her to death.",
    context: "Wedding-night forensics, fatal edition.",
  },
  {
    reference: "Deuteronomy 22:23-24",
    text: "If a man happens to meet in a town a virgin pledged to be married and he sleeps with her… you shall take both of them to the gate of that town and stone them to death.",
    context: "Town-gate justice.",
  },
  {
    reference: "Deuteronomy 25:5-6",
    text: "If brothers are living together and one of them dies without a son, his widow must not marry outside the family. Her husband's brother shall… marry her.",
    context: "Mandatory in-law marriage.",
  },
  {
    reference: "Joshua 7:25",
    text: "Then all Israel stoned him, and after they had stoned the rest, they burned them.",
    context: "Achan, stoned and torched. For stealing.",
  },
  {
    reference: "Joshua 8:25",
    text: "Twelve thousand men and women fell that day—all the people of Ai.",
    context: "Joshua's Ai campaign tally.",
  },
  {
    reference: "Judges 9:53-54",
    text: "A woman dropped an upper millstone on his head and cracked his skull. Hurriedly he called to his armor-bearer, 'Draw your sword and kill me, so that they can't say, A woman killed him.'",
    context: "Abimelech, fragile to the end.",
  },
  {
    reference: "Judges 14:19",
    text: "Then the Spirit of the Lord came powerfully upon him. He went down to Ashkelon, struck down thirty of their men, stripped them of everything and gave their clothes to those who had explained the riddle.",
    context: "Samson loses a bet, kills thirty strangers for their outfits.",
  },
  {
    reference: "Judges 15:15-16",
    text: "Finding a fresh jawbone of a donkey, he grabbed it and struck down a thousand men.",
    context: "Samson, weapon-of-opportunity enthusiast.",
  },
  {
    reference: "Judges 16:21",
    text: "Then the Philistines seized him, gouged out his eyes and took him down to Gaza.",
    context: "Samson finishes his arc, ophthalmologically.",
  },
  {
    reference: "Judges 19:25",
    text: "So the man took his concubine and sent her outside to them, and they raped her and abused her throughout the night, and at dawn they let her go.",
    context: "Judges 19, the chapter no Sunday school covers.",
  },
  {
    reference: "1 Samuel 11:2",
    text: "Nahash the Ammonite replied, 'I will make a treaty with you only on the condition that I gouge out the right eye of every one of you.'",
    context: "Nahash, the world's worst negotiator.",
  },
  {
    reference: "1 Samuel 17:51",
    text: "He took hold of the Philistine's sword and drew it from the sheath. After he killed him, he cut off his head with the sword.",
    context: "David's post-fight finishing move.",
  },
  {
    reference: "2 Samuel 6:14",
    text: "Wearing a linen ephod, David was dancing before the Lord with all his might.",
    context: "King David, basically pantsless.",
  },
  {
    reference: "2 Samuel 6:23",
    text: "And Michal daughter of Saul had no children to the day of her death.",
    context: "Punishment for not enjoying her husband's nude liturgical dance.",
  },
  {
    reference: "2 Samuel 21:8-9",
    text: "He handed them over to the Gibeonites, who killed them and exposed their bodies on a hill before the Lord. All seven of them fell together.",
    context: "Public reparations, Iron Age edition.",
  },
  {
    reference: "1 Kings 3:25",
    text: "He then gave an order: 'Cut the living child in two and give half to one and half to the other.'",
    context: "Solomon's HR mediation strategy.",
  },
  {
    reference: "1 Kings 14:10",
    text: "Because of this, I am going to bring disaster on the house of Jeroboam. I will cut off from Jeroboam every last male in Israel—slave or free.",
    context: "1 Kings: where dynastic curses get specific.",
  },
  {
    reference: "2 Kings 2:11",
    text: "Suddenly a chariot of fire and horses of fire appeared and separated the two of them, and Elijah went up to heaven in a whirlwind.",
    context: "Elijah leaves on the most extra Uber ever.",
  },
  {
    reference: "2 Kings 9:33",
    text: "'Throw her down!' Jehu said. So they threw her down, and some of her blood spattered the wall and the horses as Jehu trampled her underfoot.",
    context: "Jezebel's exit, with horses.",
  },
  {
    reference: "2 Kings 10:7",
    text: "They took the princes and slaughtered all seventy of them. They put their heads in baskets and sent them to Jehu in Jezreel.",
    context: "Royal mail, severed-head priority.",
  },
  {
    reference: "2 Kings 15:16",
    text: "He sacked Tiphsah and everyone in the city and its vicinity, because they refused to open their gates. He ripped open all the pregnant women.",
    context: "Menahem, king of Israel and atrocity.",
  },
  {
    reference: "2 Chronicles 13:17",
    text: "Abijah and his troops inflicted heavy losses on them, so that there were five hundred thousand casualties among Israel's able men.",
    context: "Chronicles, never afraid of a body count.",
  },
  {
    reference: "Ezra 9:1-2",
    text: "The people of Israel… have not kept themselves separate from the neighboring peoples… They have taken some of their daughters as wives… and have mingled the holy race with the peoples around them.",
    context: "Ezra, on the racial purity beat.",
  },
  {
    reference: "Nehemiah 13:25",
    text: "I rebuked them and called curses down on them. I beat some of the men and pulled out their hair.",
    context: "Nehemiah, hands-on community organizer.",
  },
  {
    reference: "Esther 2:14",
    text: "In the evening she would go there and in the morning return to another part of the harem to the care of Shaashgaz, the king's eunuch who was in charge of the concubines.",
    context: "Esther's logistics chapter is bleak.",
  },
  {
    reference: "Job 40:15-17",
    text: "Look at Behemoth… What strength he has in his loins, what power in the muscles of his belly! His tail sways like a cedar.",
    context: "God shows off his pet behemoth and its tail.",
  },
  {
    reference: "Psalm 58:6",
    text: "Break the teeth in their mouths, O God; Lord, tear out the fangs of those lions!",
    context: "A psalm of dental warfare.",
  },
  {
    reference: "Psalm 109:9-10",
    text: "May his children be fatherless and his wife a widow. May his children be wandering beggars; may they be driven from their ruined homes.",
    context: "Imprecatory psalm energy.",
  },
  {
    reference: "Proverbs 5:18-19",
    text: "May her breasts satisfy you always, may you ever be intoxicated with her love.",
    context: "Proverbs, briefly horny.",
  },
  {
    reference: "Proverbs 23:13-14",
    text: "Do not withhold discipline from a child; if you punish them with the rod, they will not die. Punish them with the rod and save them from death.",
    context: "Proverbs, on parenting tools.",
  },
  {
    reference: "Proverbs 26:11",
    text: "As a dog returns to its vomit, so fools repeat their folly.",
    context: "Proverbs really commits to the imagery.",
  },
  {
    reference: "Ecclesiastes 1:2",
    text: "Meaningless! Meaningless! Everything is meaningless.",
    context: "Ecclesiastes opens with a vibe.",
  },
  {
    reference: "Song of Solomon 4:5",
    text: "Your breasts are like two fawns, like twin fawns of a gazelle that browse among the lilies.",
    context: "Song of Solomon's pickup line generator.",
  },
  {
    reference: "Song of Solomon 5:4",
    text: "My beloved thrust his hand through the latch-opening; my heart began to pound for him.",
    context: "Subtle? No.",
  },
  {
    reference: "Isaiah 3:17",
    text: "Therefore the Lord will bring sores on the heads of the women of Zion; the Lord will make their scalps bald.",
    context: "Isaiah, prophet of dermatology.",
  },
  {
    reference: "Isaiah 64:6",
    text: "All our righteous acts are like filthy rags.",
    context: "Footnote: 'filthy rags' is a translation upgrade.",
  },
  {
    reference: "Jeremiah 13:22",
    text: "Your skirts have been torn off and your body mistreated.",
    context: "Jeremiah, never not heavy.",
  },
  {
    reference: "Jeremiah 20:7",
    text: "You deceived me, Lord, and I was deceived; you overpowered me and prevailed.",
    context: "Jeremiah's rough day at the office.",
  },
  {
    reference: "Ezekiel 5:10",
    text: "Therefore in your midst parents will eat their children, and children will eat their parents.",
    context: "Ezekiel, on the dinner menu.",
  },
  {
    reference: "Ezekiel 16:4",
    text: "On the day you were born your cord was not cut, nor were you washed with water to make you clean, nor were you rubbed with salt or wrapped in cloths.",
    context: "Ezekiel, with extra OBGYN detail.",
  },
  {
    reference: "Ezekiel 23:34",
    text: "You will drink it and drain it dry and chew on its pieces—and you will tear your breasts.",
    context: "Ezekiel 23: the gift that keeps giving.",
  },
  {
    reference: "Daniel 4:33",
    text: "He was driven away from people and ate grass like the ox. His body was drenched with the dew of heaven until his hair grew like the feathers of an eagle and his nails like the claws of a bird.",
    context: "Nebuchadnezzar's seven-year glow-down.",
  },
  {
    reference: "Hosea 9:14",
    text: "Give them, Lord—what will you give them? Give them wombs that miscarry and breasts that are dry.",
    context: "Hosea, prophet of unanswerable prayers.",
  },
  {
    reference: "Joel 2:30",
    text: "I will show wonders in the heavens and on the earth, blood and fire and billows of smoke.",
    context: "Apocalyptic forecast: severe.",
  },
  {
    reference: "Amos 4:1",
    text: "Hear this word, you cows of Bashan on Mount Samaria, you women who oppress the poor and crush the needy.",
    context: "Amos calls the rich women cows. Directly.",
  },
  {
    reference: "Micah 3:3",
    text: "Who eat my people's flesh, strip off their skin and break their bones in pieces; who chop them up like meat for the pan, like flesh for the pot.",
    context: "Micah, on corrupt leaders.",
  },
  {
    reference: "Habakkuk 2:15",
    text: "Woe to him who gives drink to his neighbors, pouring it from the wineskin till they are drunk, so that he can gaze on their naked bodies.",
    context: "Habakkuk vs. predatory party hosts.",
  },
  {
    reference: "Zephaniah 1:17",
    text: "Their blood will be poured out like dust and their entrails like dung.",
    context: "Zephaniah, very on-brand.",
  },
  {
    reference: "Matthew 5:29",
    text: "If your right eye causes you to stumble, gouge it out and throw it away.",
    context: "Sermon on the Mount, surgical edition.",
  },
  {
    reference: "Matthew 5:30",
    text: "And if your right hand causes you to stumble, cut it off and throw it away.",
    context: "Take two.",
  },
  {
    reference: "Matthew 15:26",
    text: "He replied, 'It is not right to take the children's bread and toss it to the dogs.'",
    context: "Jesus, off-brand reply to a Canaanite woman.",
  },
  {
    reference: "Mark 5:13",
    text: "He gave them permission, and the impure spirits came out and went into the pigs. The herd, about two thousand in number, rushed down the steep bank into the lake and were drowned.",
    context: "Two thousand pigs: collateral.",
  },
  {
    reference: "Luke 12:51",
    text: "Do you think I came to bring peace on earth? No, I tell you, but division.",
    context: "Jesus's HR statement.",
  },
  {
    reference: "John 2:15",
    text: "So he made a whip out of cords, and drove all from the temple courts, both sheep and cattle; he scattered the coins of the money changers and overturned their tables.",
    context: "Jesus, in his temple-flipping era.",
  },
  {
    reference: "Acts 1:18",
    text: "With the payment he received for his wickedness, Judas bought a field; there he fell headlong, his body burst open and all his intestines spilled out.",
    context: "Judas's exit, deluxe gore edition.",
  },
  {
    reference: "Romans 1:26-27",
    text: "Even their women exchanged natural sexual relations for unnatural ones. In the same way the men also abandoned natural relations with women.",
    context: "Paul, generating centuries of takes.",
  },
  {
    reference: "1 Corinthians 7:9",
    text: "But if they cannot control themselves, they should marry, for it is better to marry than to burn with passion.",
    context: "Paul, marriage counselor.",
  },
  {
    reference: "1 Corinthians 11:5-6",
    text: "But every woman who prays or prophesies with her head uncovered dishonors her head… For if a woman does not cover her head, she might as well have her hair cut off.",
    context: "Paul, milliner.",
  },
  {
    reference: "Ephesians 6:5",
    text: "Slaves, obey your earthly masters with respect and fear, and with sincerity of heart, just as you would obey Christ.",
    context: "Ephesians, with regrettable HR advice.",
  },
  {
    reference: "1 Timothy 2:15",
    text: "But women will be saved through childbearing—if they continue in faith, love and holiness with propriety.",
    context: "1 Timothy, on the soteriology of pregnancy.",
  },
  {
    reference: "Titus 1:12",
    text: "One of Crete's own prophets has said it: 'Cretans are always liars, evil brutes, lazy gluttons.'",
    context: "Paul, casually defaming an entire island.",
  },
  {
    reference: "2 Peter 2:22",
    text: "Of them the proverbs are true: 'A dog returns to its vomit,' and, 'A sow that is washed returns to her wallowing in the mud.'",
    context: "2 Peter, recycling the dog-vomit bit.",
  },
  {
    reference: "Jude 1:7",
    text: "Sodom and Gomorrah… gave themselves up to sexual immorality and perversion. They serve as an example of those who suffer the punishment of eternal fire.",
    context: "Jude, brief and unsubtle.",
  },
  {
    reference: "Revelation 2:22-23",
    text: "So I will cast her on a bed of suffering, and I will make those who commit adultery with her suffer intensely… I will strike her children dead.",
    context: "Revelation: love letters edition.",
  },
  {
    reference: "Revelation 17:16",
    text: "They will hate the prostitute. They will bring her to ruin and leave her naked; they will eat her flesh and burn her with fire.",
    context: "Revelation's symbolic-but-still-graphic finale.",
  },
  {
    reference: "Genesis 4:23",
    text: "I have killed a man for wounding me, a young man for injuring me.",
    context: "Lamech, world's first edge-lord.",
  },
  {
    reference: "Genesis 17:10-11",
    text: "Every male among you shall be circumcised. You are to undergo circumcision, and it will be the sign of the covenant between me and you.",
    context: "Covenant onboarding.",
  },
  {
    reference: "Genesis 35:22",
    text: "While Israel was living in that region, Reuben went in and slept with his father's concubine Bilhah, and Israel heard of it.",
    context: "Genesis, never short on family drama.",
  },
  {
    reference: "Genesis 39:12",
    text: "She caught him by his cloak and said, 'Come to bed with me!' But he left his cloak in her hand and ran out of the house.",
    context: "Joseph: the original 'sprint out of there' move.",
  },
  {
    reference: "Exodus 7:20-21",
    text: "All the water was changed into blood. The fish in the Nile died, and the river smelled so bad that the Egyptians could not drink its water.",
    context: "Plague one, the riverside seafood emergency.",
  },
  {
    reference: "Exodus 16:20",
    text: "However, some of them paid no attention to Moses; they kept part of it until morning, but it was full of maggots and began to smell.",
    context: "Manna shelf life: extremely poor.",
  },
  {
    reference: "1 Samuel 25:22",
    text: "May God deal with David, be it ever so severely, if by morning I leave alive one male of all who belong to him!",
    context: "David's polite original threat.",
  },
  {
    reference: "Acts 23:12",
    text: "The next morning some Jews formed a conspiracy and bound themselves with an oath not to eat or drink until they had killed Paul.",
    context: "Forty guys, one hunger strike, zero results.",
  },
];

export const VERSES: Verse[] = RAW.map((v) => ({ ...v, art: ART[0] }));
export const ART_COUNT = ART.length;

function hashString(s: string): number {
  let h = 2166136261 >>> 0;
  for (let i = 0; i < s.length; i++) {
    h ^= s.charCodeAt(i);
    h = Math.imul(h, 16777619) >>> 0;
  }
  return h;
}

export function getDayKey(date = new Date()): string {
  return date.toISOString().slice(0, 10);
}

export function getOrCreateUserId(): string {
  if (typeof window === "undefined") return "anon";
  const KEY = "wtf-user-id";
  let id = window.localStorage.getItem(KEY);
  if (!id) {
    id =
      (crypto.randomUUID && crypto.randomUUID()) ||
      `${Date.now()}-${Math.random().toString(36).slice(2)}`;
    window.localStorage.setItem(KEY, id);
  }
  return id;
}

export function getDailyVerse(userId: string, date = new Date()): { verse: Verse; dayKey: string } {
  const dayKey = getDayKey(date);
  const verseIdx = hashString(`${userId}::${dayKey}`) % VERSES.length;
  const artIdx = hashString(`art::${dayKey}`) % ART.length;
  const verse = { ...VERSES[verseIdx], art: ART[artIdx] };
  return { verse, dayKey };
}

export function getRandomVerse(): Verse {
  const verseIdx = Math.floor(Math.random() * VERSES.length);
  const artIdx = Math.floor(Math.random() * ART.length);
  return { ...VERSES[verseIdx], art: ART[artIdx] };
}
