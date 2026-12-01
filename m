Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=52.103.66.1
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796146269;
	b=bYhfkeksbfqh/N9214Adt1FYJub2VUlWZg6no5zDpn5aD2lkHtiAZTvljs87RoQy3x5F
	 +y6K2cXEHv9qlDBZCxwPPyiaskrHvNRHyAR1j95s+IDfGxXQOnUD+YxIPNcRsvvvUysDC
	 qUFdDXlCK7LkZPOkc/DantN+I5OUDeY7U6WREfSsiyyKJz7TZ2CZj83twpbzYadkRXaWV
	 AA5JFDLZTPtlRby1ibRIHXoL7ilf97ZT5iuicXxAIRgkIFfd2T42kbclMZ9kHwZhwVoPp
	 n5pFn3W57jzCTkhA8frW54lA2BKqgdkIfw57fR0SM5Ls5ZoOnVLurxDr0nNDgVUP0cw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796146269;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=joDpulaKGNYw6LIypgEs5L9/7vGBEK6PtEM6cw8vomM=;
	b=1sVCPGF837exJVjOktx6PrbFMhaASnQWxnyNZFzqmobPkcQNKm5UGL3QtDaTeB6qHd+v
	 ZXZV89ydLAgsWjM3R0du886Be9LL+q92+BvDd6OJj/Z3NG47FtUfEWld6pfysrPg8ab7S
	 xHisRsGVnSZuqXc7Zem0Wa9temOKl7vY2zQQxaI/JJRISMCog2TVV1M7meo4bB7Pykq7b
	 r9vMTrssK4mJlCJ4rJ199GEWptZVXYdimiyDAUGCQ5j4tCoiiiNld5RkaGkUJmAeSDyLB
	 lMkYIBNVIVBxHKwayur+ftfr6qTc3W5cVcYdv8PubZ5do/k7w7wJRrlBszUw+7eZs/w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.jp;
	spf=pass smtp.mailfrom=outlook.jp;
	dkim=pass header.d=OUTLOOK.JP header.i=@OUTLOOK.JP header.a=rsa-sha256 header.s=selector1 header.b=Y2HAZB7w;
	arc=fail smtp.remote-ip=52.103.66.1
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazolkn19010001.outbound.protection.outlook.com [52.103.66.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09184606A325
	for <syzbot@lists.linux.dev>; Tue,  1 Dec 2026 17:31:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09184606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=OUTLOOK.JP header.i=@OUTLOOK.JP header.a=rsa-sha256 header.s=selector1 header.b=Y2HAZB7w
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aMm77dluie7zjyY30/YWuM25fcrksQ7/tr68Gu03vsYdxHXGGuJdi0VqdJoEYJ4rgL3k2uhHusesWZYlF7ow63jSBc8jajXRWKtI28X/4YsJ5A7brvKNUXmtn1pfFxejh2hgBN+NEwyihvMLKo0p13nbdByBSqMUFIkPXPmxKI/q7tWJAAKwfRVL+rT1aT/11QrZ0pPcYwc2Zd+JJubNnAsGdyVuThmZ23KfZKfOXqJ4M9pBCldv6vwtjzApHfpM25SDWwhkSafQ7qLXszRld1RlKhX+QHbPoXzXbb/kYvaVZ4BewT+ACLRqHBtluw2fsk1F7yUzDd4VRm0CUtVgIw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=joDpulaKGNYw6LIypgEs5L9/7vGBEK6PtEM6cw8vomM=;
 b=a2F86Cods6tvuZEHwRfGucYRG7g97PWwi7m8ATy88gnCkLsCFhkhDoi3Kb4YuhaSPUwSLrNSaz9gNghVVWBe4D5hFgcMq9ouqdYwVqfPt98gwaBuTiLYKfe1PljfuA8DBVV/cp+dXyQUwb7byqvEPInosH01cYZM1cspu+oNAT8GitvNEUdw1D9ZDiWrvB+yCGq6F+s+cT/nro5AsJuzFzvAEd/PSjXR3oranoZZQeIcpoOlVEjMzkWauE7l1+oPvMJsiC8K8evpGIw2666I03dXeU8dsgO93x/7EM8TO+sYrvH6GCWmhzC2qTftDLk96HAVDZLC7Q+PsLfPtIi0rw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=OUTLOOK.JP;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=joDpulaKGNYw6LIypgEs5L9/7vGBEK6PtEM6cw8vomM=;
 b=Y2HAZB7w7iP31ARhSSOWm9H7hbr9jKZO2GdWmut9nGmux7XkkH1amcELyjpnzr5BDc0qUFz6opwoexzhXI+9b3LyxmSNwxf297ZG0I6zjRgUwmujZXQ9ttjZS4rk08xIoYUXYEXP/r2zSID+qpK5ssO1DfOh2hsUzMEDURIWCtfn9cNEwamVHSgv4NMwkOS7bro7f9luq/Ph5oUXo5pMtIIe4wGk4QpgDj8nv3KWV14cpOKY+EVsBIghQaIQCZrX4O4xX8F8NpSqmWOagvNRNzwaYkkejBvWgcSBXo2dzpHKtlV3916IauoT6WcnrjvBOniqQ0qlJYuLZtrw2I/6NQ==
Received: from OS7PR01MB14363.jpnprd01.prod.outlook.com
 (2603:1096:604:388::11) by TYYPR01MB7760.jpnprd01.prod.outlook.com
 (2603:1096:400:118::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 17:31:01 +0000
Received: from OS7PR01MB14363.jpnprd01.prod.outlook.com
 ([fe80::eeff:dfdb:bd3b:591b]) by OS7PR01MB14363.jpnprd01.prod.outlook.com
 ([fe80::eeff:dfdb:bd3b:591b%6]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 17:31:01 +0000
From: Keisuke Tsukuda <tkdkei@outlook.jp>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
CC: syzbot <syzbot@kernel.org>, "syzkaller-bugs@googlegroups.com"
	<syzkaller-bugs@googlegroups.com>, Aleksandr Nogikh <nogikh@google.com>,
	"linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>, Michael Grzeschik
	<mgr@kernel.org>, Neill Kapron <nkapron@google.com>, "Frank.Li@nxp.com"
	<Frank.Li@nxp.com>, "hhhuuu@google.com" <hhhuuu@google.com>,
	"kees@kernel.org" <kees@kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "meatuni001@gmail.com"
	<meatuni001@gmail.com>, "panjunzhong@linux.spacemit.com"
	<panjunzhong@linux.spacemit.com>, "syzbot@lists.linux.dev"
	<syzbot@lists.linux.dev>, "xu.yang_2@nxp.com" <xu.yang_2@nxp.com>
Subject: Re: [PATCH] usb: gadget: uvc: check endpoint enabled state in
 uvcg_video_enable()
Thread-Topic: [PATCH] usb: gadget: uvc: check endpoint enabled state in
 uvcg_video_enable()
Thread-Index: AQHdgbm7fgim+DcMV0CcP1K7nhgBGQ==
Date: Tue, 1 Dec 2026 17:31:01 +0000
Message-ID: <20261201173031.51356-1-tkdkei@outlook.jp>
References: <8fff0312-bd04-44e4-8df3-b60d3bc849bf@mail.kernel.org>
 <2026112056-smite-glowing-bed5@gregkh>
In-Reply-To: <2026112056-smite-glowing-bed5@gregkh>
Accept-Language: en-US, ja-JP
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: OS7PR01MB14363:EE_|TYYPR01MB7760:EE_
x-ms-office365-filtering-correlation-id: 20db1f22-f598-4088-bfe9-08df4fd0de52
x-microsoft-antispam:
 BCL:0;ARA:14566002|4140399003|25010399006|24021099003|19110799012|8060799015|8062599012|31061999003|38102599003|41001999006|25031999004|15080799012|12121999013|1602099012|10035399007|40105399003|52005399003|102099032|4302099013|3412199025|440099028|26104999009;
x-microsoft-antispam-message-info:
 =?utf-8?B?NlVsYjNTZHZnbE1MTTVxL3Y0YVZhVURabU1ldWpsYWlGVTJpaUJVQW1NUEQr?=
 =?utf-8?B?UHRoZnNIb2JIRWVTa1lPK1grbGlBTTMwV2g1eTRpZnArTHJKMlZFUlg1a0cv?=
 =?utf-8?B?QXJqeHRtZmpXYlhwSG1XVi9wWkJvL1dQWDJSZzcyc2pXVzFrNVhrdEExOGlz?=
 =?utf-8?B?dUgxc1hhWkloQkZEaHplQ1Y3c3FqYXVXZ2ptVFlZekZGQk1IOWhQL2ZGd29q?=
 =?utf-8?B?S2p5N0NMMW5Ub1VabzhwQ2p6SXpvWU9kai8xaWgvaVRuS25iazdURFJHbVJv?=
 =?utf-8?B?N0JvVjRtSlVZb2g3cGZLeHVVc2p4TnRKNnpSVWpIbHNGb2w2Y0o5M2RNNUhk?=
 =?utf-8?B?WjFDUUFYckVoeE5PajdXcW5ENWIrWXIzTDh5VVk5TVpLVjBheVdNS015QTZz?=
 =?utf-8?B?SjFjdndIWHByenkzK0ZjZ3FrOHJLSm9HdUpTZFk0NFgzLy9xK20rdE43dDlB?=
 =?utf-8?B?czFXR1FzM0cxQVpSMTdXallzOGFYZG5SSDZzaUMrWlIxVlpTdVVvcEpDcDdp?=
 =?utf-8?B?NXdtZVBtd0JDTldPMVcrL2xWMnJ4b1Qra3RFbnJVa3BUT0tWWGN3aHdtZ3c0?=
 =?utf-8?B?S1lia0lYWFFpQm9tYzFnV1BQVkd3aW8xZUYzdFhCNzZGeGhPQUZsWWdkOW1k?=
 =?utf-8?B?TytZV0Y0eDRqTy8rSWV6ajd4T0UxSEpBUTJCQ0tucy9iU05Xc2JKNGI3cXE1?=
 =?utf-8?B?K296YTVlT25oVWVTYXNtTEExYTdDRHVDZ3RucGthNmYzS1Z6N0RwOWF1MVRL?=
 =?utf-8?B?d1QxcGo5cGFIYXorUWlvbjBSSkFIbEUxZFNicjZnZjlRK3dMR3gySlExUStF?=
 =?utf-8?B?VnVPVW5UNUF2U3BmcWJaSFlvMEpwQkh3Vjh6ZEQ0cDQyTXBvRUZ0am5ESkFn?=
 =?utf-8?B?ejVuNDJFc2tJa1FrOC96ZE10V21XeElwM1Q1cVdZWENZaGU5WXFURFR2YXRh?=
 =?utf-8?B?a1o3Nnd1NXZtYk1yUllCYVBBWVpSLzJWbEtVcXZ0emt3U2YyajZIUHhjNEQ5?=
 =?utf-8?B?UHJEQ1BKdnJ6bGF0OUtUZ2NhY2VYLzU0L0huVkRSMDJHZmRycTNxb1RHUzlN?=
 =?utf-8?B?S0pYWGdWYnlJSnErcFVSN1FCRnN6UlNjYXlaL3hlaVdXcjdnZ1UrMko4SE93?=
 =?utf-8?B?NUQ5aElIbGVJRkNvbGpsMGtSYWNPa1dHeU9XblJLTkozRmg0K2dmZG40UkdU?=
 =?utf-8?B?WS9oT2crVjNHMi9ZZWFYQnhlS3FnVlhyc0huMVBHZDR1SFJibm1wWlpROGh1?=
 =?utf-8?B?ck9YaDhzOTduTHdhVmtraHplb3pqVXA2eWQrTHV4V3J2YmRLZUZyZUF6NXh4?=
 =?utf-8?B?WnRBM1dIU1VKcUlDaEUxNGRFOVVFbUpCSFhYQmd2NHBtZmk3K29YTXZ1MVBa?=
 =?utf-8?B?MXpTc1paeGpXRTFqZ1V4NE1aU2oyZWdKTXV4YXYwUzd3MXAvTXpPZGFpbHll?=
 =?utf-8?B?RUVROTdZQ3dyd3BwV0RKS2dPWEhuNmhUcWdtMmF0ZzNCUWJhRU1wN21TMkNH?=
 =?utf-8?Q?BSR83E=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?WXFNK2RqRFE3SEE5TTZQVmwxdkNsc2hBSWVQdndTOXVDSHpHWE9FV1IyUE9I?=
 =?utf-8?B?aWNyT295bEIrbEFucFRHNHFoVS9jcU1LL0hVbmo3Q3lPMnAxcnNGLytxUWxj?=
 =?utf-8?B?LytNbXZoZUFEOFVlQlZhelNraGI0TjgwYlFmNmVFbmFrMmFRa1JPdURWRlhQ?=
 =?utf-8?B?bU1KVENaZGRRNlM2WGlUdkQrYVVEcGNQemtReTBWNjNyVHovRG5ZYWpMaTlG?=
 =?utf-8?B?bGVjQWZENTBXTDhYeFRkYStHL29nS1VpODNDMG9GcVZYOHNobHowek5kYVUw?=
 =?utf-8?B?QjhEQVVFV3VkYVMyZ0xXMW9lMUhQM04vWHQ1NmJhaUpKQ1Y0R0NadWpETTZW?=
 =?utf-8?B?dnhXU3dNckMvZ0lhSDNqeWZNS0dMSmI0T1BwOWFibTBRV1ArbWFhQml6MkN6?=
 =?utf-8?B?RzA2NEEzZDFFQXR3cU5yWXpLdktrSFlOZXlkcHVrcldrcWduMnZ5NzBRczJR?=
 =?utf-8?B?Mkg1Y1ZqRkZHUlZveGROOU85L1VSUzE5REtRazdaREdKbzYzTEZYdjVENW03?=
 =?utf-8?B?OFRnWm9ndk81TkRTMnlLQXhFK3Y1OXRRY0dmdWh3TTFoVTBjMkcxTHM2M3lW?=
 =?utf-8?B?ZkhTRWYwR1Qxbm1yUFhyU3VJblp0YUVUZnoyTjB3OHRGY2FPUXBXOUVBQ2JZ?=
 =?utf-8?B?a1lpTmY3SFB1M1VFeXlVUmNUdSsyNlBDOWs4STNIZ25XcDdpakVPbFZ0SjB2?=
 =?utf-8?B?QzgzZ0N3MmMrWk9NNllucGN4eFQvMTlqZjBweHFicERLTXR1UkxtVENCazlM?=
 =?utf-8?B?N2JuV3htQzJMeXBzbHlUMTRmUlJZb04rVEtJMUZmSTlkSTM1WmlLZlcwSFNj?=
 =?utf-8?B?MTFPbHBUYjBpYzlFWXhXdENFd2Q4MnRaSEk4RzF1aU5WbE44cjZKS1c4UDJS?=
 =?utf-8?B?UWpwQUVVcjkxRkpPdjEyUUVmNkNBaDdQN0k1NHc2YjNEeDFXaEFyRzF5Lytk?=
 =?utf-8?B?b2x1TGw3Y05TVXNEK0RWVnZ5NncvU0prZ0U5cVo0TEFENWpab1ZlSXMyZFZy?=
 =?utf-8?B?RWZodFZEY0tnL0txdlFrNDh0dDNPZ3YvelV2cEdzZkx3NUtSdURidUZocjlz?=
 =?utf-8?B?b0ZMMTU1RGJVeFJXa2d4L21iR1g4UkdwRVNlV1F3YXhQdWpPaWZ1MW8xTlJV?=
 =?utf-8?B?eTJTTFo0cCtZVEJvYVc0ZTl5VjRxeTdiUFdTamRabWJ2R3RJT3k2UXpIZy9L?=
 =?utf-8?B?bzdzbU1nRXoxcDFMVG1LYWxsZHVwYnZiNUsvdUhnb0NCUEx6cVNKeDcycVpY?=
 =?utf-8?B?N0RvMVFLTi9ENmtZWmNBWkozNVVGMjM1Y3B3LzZUZW5rZFBMalB3d3krbE1F?=
 =?utf-8?B?SUlrZDB0VzJRdFBscE5OQnJuNExYRWNhTjRDOVlBcWNyVGNLT1BuMGRHcXpG?=
 =?utf-8?B?OFBxOS93UnZrWkVYOVBSejNrTUJnVjJWaFJkQkhCSDZTeFZ0dlBQUVlhN0tF?=
 =?utf-8?B?eE90SnEwWVh4RGFDamY4YjBHMC8vQzI3dE1Fc2lidDRQZ1VTSTNNK3BYSXpL?=
 =?utf-8?B?WFRQV1NPVXpDYnhSZDUxSFc1eWVhNHUrTGhyWkFkTzZZa1NCeHM5YjlSZUhP?=
 =?utf-8?B?RmF0amMyKzM4Ty9lSlNhSm1DVUpKRzVDWkV5ZDFXbVI4eGZSRFBQZmtPZ2F4?=
 =?utf-8?B?RTJMRFRrNmdaTFFsekovN1BpY3RrWUtGYXg3YWVLNDFQeWtGY2tuWGpNV3A2?=
 =?utf-8?B?dFJqbTNZUmtBUVhiQVpJNGJrVjJJR00vWUp2bDgwenRnME8vT0NXTVJuU1cy?=
 =?utf-8?B?dGtERi9xZ215UEdxMHkya0F5cjRiWUtIMlpsblpyaWxDN0Nxc3BXdm9YbDdZ?=
 =?utf-8?Q?brQnRRu+b0HZo1ewWVsMq4PnBO1ea2o3wrGbs=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <34B24A4E9E00FF4FA8ECB2C658C2482E@jpnprd01.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: sct-15-20-9412-3-msonline-outlook-b83fc.templateTenant
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: OS7PR01MB14363.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 20db1f22-f598-4088-bfe9-08df4fd0de52
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 17:31:01.1373
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYYPR01MB7760

T24gRnJpLCBOb3YgMjAsIDIwMjYgYXQgMDk6NDA6MTEgKzAxMDAsIEdyZWcgS3JvYWgtSGFydG1h
biB3cm90ZToKPiA+ICsJaWYgKHV2Yy0+c3RhdGUgPT0gVVZDX1NUQVRFX1NUUkVBTUlORykKPiA+
ICsJCXJldHVybiAwOwo+ID4gKwo+ID4gKwlpZiAodXZjLT5zdGF0ZSAhPSBVVkNfU1RBVEVfQ09O
TkVDVEVEKQo+ID4gKwkJcmV0dXJuIC1FTk9ERVY7Cj4KPiBXaGF0IHByZXZlbnRzIHRoZSBzdGF0
ZSBmcm9tIGNoYW5naW5nIHJpZ2h0IGFmdGVyIHlvdSBjaGVjayBpdD8KCkkgdGVzdGVkIG9uZSBz
dWNoIGludGVybGVhdmluZyB3aXRoIHRoZSBjaGFuZ2VzIGluIHRoaXMgcGF0Y2ggb24gYQpSYXNw
YmVycnkgUGkgQ000IChkd2MyLCA3LjAuMC0xMDI0LXJhc3BpKSBhbmQgYW4gQXZhb3RhIEExCiht
dXNiLWhkcmMsIDcuMy4xLWVkZ2Utc3VueGk2NCkuIEVhY2ggdGVzdCBtb2R1bGUgaGFkIGEgdGVt
cG9yYXJ5CjMwLXNlY29uZCBwYXVzZSBiZXR3ZWVuIHV2Y19mdW5jdGlvbl9zZXR1cF9jb250aW51
ZSgpIGFuZCB0aGUgZmluYWwKdXZjLT5zdGF0ZSA9IFVWQ19TVEFURV9TVFJFQU1JTkcgaW4gdXZj
X3Y0bDJfc3RyZWFtb24oKS4gQWZ0ZXIgdGhlIGhvc3QKc2VsZWN0ZWQgc3RyZWFtaW5nIGFsdCAx
IGFuZCBTVFJFQU1PTiByZWFjaGVkIHRoZSBwYXVzZSwgYSBzZXBhcmF0ZQp1c2Vyc3BhY2UgdGFz
ayB3cm90ZSAiZGlzY29ubmVjdCIgdG8gdGhlIGJvdW5kIFVEQydzIHNvZnRfY29ubmVjdAphdHRy
aWJ1dGUuIEJvdGggYm9hcmRzIGxvZ2dlZCB0aGlzIG9yZGVyOgoKICBVVkNfUkFDRV9XSU5ET1df
T1BFTiBzdGF0ZT0xIGVwX2VuYWJsZWQ9MQogIHV2Y19mdW5jdGlvbl9kaXNhYmxlKCkKICBVVkNf
UkFDRV9XSU5ET1dfQkVGT1JFX0FTU0lHTiBzdGF0ZT0wIGVwX2VuYWJsZWQ9MAogIFVWQ19SQUNF
X1dJTkRPV19BRlRFUl9BU1NJR04gc3RhdGU9MiBlcF9lbmFibGVkPTAKClN0YXRlIDAgaXMgRElT
Q09OTkVDVEVEIGFuZCBzdGF0ZSAyIGlzIFNUUkVBTUlORy4gVGhlIGZpbmFsIGFzc2lnbm1lbnQK
b3Zlcndyb3RlIHRoZSBkaXNjb25uZWN0IHN0YXRlIHdoaWxlIHRoZSBlbmRwb2ludCBzdGF5ZWQg
ZGlzYWJsZWQuClRoYXQgYXNzaWdubWVudCBwcmVkYXRlcyB0aGlzIHBhdGNoLCBidXQgdGhlIG5l
dyBlYXJseSBTVFJFQU1JTkcgcmV0dXJuCndvdWxkIHJlcG9ydCBzdWNjZXNzIG9uIGEgbGF0ZXIg
VklESU9DX1NUUkVBTU9OIHdoaWxlIHRoZSBzdGFsZSBzdGF0ZQpwZXJzaXN0cy4gSSBoYXZlIG5v
dCBtZWFzdXJlZCB0aGF0IGxhdGVyIGlvY3RsLgoKVGhlIGNvbXBvc2l0ZSBkaXNjb25uZWN0IHBh
dGggY2FsbHMgdXZjX2Z1bmN0aW9uX2Rpc2FibGUoKSB1bmRlcgpjZGV2LT5sb2NrLCB3aGlsZSB0
aGUgaW9jdGwgaG9sZHMgdmlkZW8tPm11dGV4LiBUaGUgbGF0dGVyIGRvZXMgbm90CnNlcmlhbGl6
ZSB0aGUgc3RhdGUgY2hlY2sgYW5kIGZpbmFsIHRyYW5zaXRpb24gd2l0aCBkaXNjb25uZWN0LgoK
VGhlIHBhdXNlIGZvcmNlZCB0aGlzIG9yZGVyaW5nIGFuZCBpcyBub3QgcGFydCBvZiB0aGUgcHJv
cG9zZWQgY2hhbmdlLgpUaGUgc3RhdGUtdHJhbnNpdGlvbiB0cmlhbHMgZGlkIG5vdCBlbnRlciB0
aGUgb3JpZ2luYWwgTlVMTCBlcC0+ZGVzYwpwYXRoIG9yIG1lYXN1cmUgdGhlIHJhY2UncyBuYXR1
cmFsIGZyZXF1ZW5jeS4gVGhlIHRlc3QgbW9kdWxlcyBhbHNvCmNhcnJpZWQgYSBzZXBhcmF0ZSBp
c29jaHJvbm91cyBwYXlsb2FkIGJvdW5kIGZpeCBmb3IgdGhlIDMyMHgxODAgWVVZVgpzdHJlYW07
IGl0IGRvZXMgbm90IGNoYW5nZSB0aGlzIHN0YXRlIHRyYW5zaXRpb24uCgpKb3NlZiBCYWNpaydz
IHNlcGFyYXRlIFtQQVRDSCAwOC8xOV0gYWxzbyBhZGRyZXNzZXMgdGhpcyBPb3BzOgpodHRwczov
L2xvcmUua2VybmVsLm9yZy9yLzIwMjYxMDI3LWxsbS11c2ItdjEtOC1iOTc1MWRkYjljN2NAbGlu
dXhmb3VuZGF0aW9uLm9yZwoKVGhhbmtzLApLZWlzdWtlCg==
