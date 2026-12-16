Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436442;
	b=v+ABJRbqjldZgYIfSdkimMbIVGmcsiC64hYgDTrVP2oaLLPDUyO4ubCVZQiV7xBFWJZp
	 3HjI+fVX0IBj72m+mnKLvPPH9FLriOYZAomrR0R6U1RS62cLdRfBHFEPtWF99gi6chAS+
	 itOY53CWaJmQtAU71dCvCUT5TdxFNphoqU3kPEDCyTZkzCbrXSL6kjZoNbYcN1mnbyomR
	 CY8QNBiG9WGPSCZSdYiVcBB0A8peCcD+9jpaJSh9inH1DrM/yNuGcPn2yBaeFWtiFJsAh
	 JX8xZJSwJ7xdigyrGiB4281xO6aoF8MbqYlP4+ILSGCO0uT0DXgegLydEIqQBwlZh4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436442;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 MIME-Version:X-Received:Date:X-Google-Appengine-App-Id:
	 X-Google-Appengine-App-Id-Alias:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=5I5FtbCM8Cn8WNtD+HuW04/agDkF2W0tNvKBCPEWufg=;
	b=ni5yXFdPw6Mi7DiQU7WuON32Dgoi3li2m0RA1D4XbiHA/L9oHUEzbjjWRStubBKGcGj8
	 N0WvgVe48BwaXrUSeRUfU8s0yJrsPVv1sb/wZ97IRchBsWodovIhk5tfUhwvDE0aIg34J
	 rQFQdepvTl9+ijpJ3PouZ//5+/RWV2GdplOpzwoyoM8hdGMurphzu0fZ3wXowNOw967oo
	 PqoHoMBtEV63uPC0mFVMMMzlbhmWZpld1kGDsv1nlnWUo4agQ5AVuq19DIWR9s8WNPHAr
	 MX29uUwl3RBkUvw9VGvby2Z/2EiCK2c4mbRFDdbSLwHtNdGAiEFWH/mc8ZMbnsUQhNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.161.70
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com [209.85.161.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5996606A326
	for <syzbot@lists.linux.dev>; Wed, 16 Dec 2026 15:54:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5996606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oo1-f70.google.com with SMTP id 006d021491bc7-702889d6f22so1138320eaf.3
        for <syzbot@lists.linux.dev>; Wed, 16 Dec 2026 07:54:01 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436441; x=1798041241;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:date:mime-version:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5I5FtbCM8Cn8WNtD+HuW04/agDkF2W0tNvKBCPEWufg=;
        b=J9KOSBBDRhswyNdct68TBEzZHQCM1K+TSr2LOnpMPymd7aPatMSf0iqXxTPNWKMYkG
         0gtkLJVQwVKjAiAHYySKkpr1sk8z0tyC/4AaVsMQuxJ2L/VLO9FRzMST+3O6UHG+C1BB
         9QmicytxxzR/XU7WgzdcNE/RxNJnysl4ltZCkub6yRoh/hlqNVL/yTG27Uw8G5xRDL6p
         /S5dtQJ4Kxw5RrQYDOXY50ul4NyiGlCLh1Be+GyhheDkYccMRHrNq87aynoIQJ3bCUSy
         /WgBjbXU2WQd3V7NA5EPrOLyWcrlBZCdIbASoZ8p/Oas7z8xHfugRT3spg5h+FWrLipH
         lcdg==
X-Gm-Message-State: AB4q+uE4LZ/sabYZlJwHaA46fyj6CxmVgcNRGED+8+hPCrOhMGxciBMI
	aifqDvbF37lfxZ4HcZj19PMi1elEjXW0YB1JSH/A86cs2LIXk8+W8kucuWP5otj6P8fsVnPFueT
	deJGjaMt0iJrx92aJiU+W8HF7hPOk+uF7sMZ9bsubyk5pSbQaUH1BpNJtiBk=
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6820:3391:20b0:71e:3f3:15f8 with SMTP id
 006d021491bc7-71ff6d55298mr1697044eaf.70.1797436440727; Wed, 16 Dec 2026
 07:54:00 -0800 (PST)
Date: Wed, 16 Dec 2026 07:54:00 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b22b418.24c498d1.e8363.0000.GAE@google.com>
Subject: [moderation/CI] Re: mm/migrate: don't batch the TLB flush when there
 is nothing to batch
From: syzbot ci <syzbot+ci7afe8c4d77ae159a@syzkaller.appspotmail.com>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

syzbot ci has tested the following series

[v9] mm/migrate: don't batch the TLB flush when there is nothing to batch
https://lore.kernel.org/all/20261209100651.3001415-1-qiuzhiteng@hygon.cn
* [PATCH v9] mm/migrate: don't batch the TLB flush when there is nothing to=
 batch

and found the following issue:
kernel build error

Full report is available here:
https://ci.syzbot.org/series/6b8a91f6-f1ed-43e7-bcf4-862d601e81ba

***

kernel build error

tree:      mm-new
URL:       https://kernel.googlesource.com/pub/scm/linux/kernel/git/akpm/mm=
.git
base:      dd6cad71fffac1ce9af5637af6d7257ac60e7087
arch:      amd64
compiler:  Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
config:    https://ci.syzbot.org/builds/3769b6e3-d766-44fd-91ee-25db2cbde71=
e/config

mm/migrate.c:1251:6: error: call to undeclared function 'try_to_unmap_flush=
_pending'; ISO C99 and later do not support implicit function declarations =
[-Wimplicit-function-declaration]

***

If these findings have caused you to resend the series or submit a
separate fix, please add the following tag to your commit message:
  Tested-by: syzbot@syzkaller.appspotmail.com

---
This report is generated by a bot. It may contain errors.
syzbot ci engineers can be reached at syzkaller@googlegroups.com.

The email will later be sent to:
[akpm@linux-foundation.org apopple@nvidia.com byungchul@sk.com dave.hansen@=
linux.intel.com david@kernel.org geshifei@hygon.cn gourry@gourry.net huangs=
j@hygon.cn joshua.hahnjy@gmail.com linux-kernel@vger.kernel.org linux-mm@kv=
ack.org liuyibin@hygon.cn matthew.brost@intel.com qiuzhiteng@hygon.cn wangf=
engyu@hygon.cn wujianyong@hygon.cn xhao@linux.alibaba.com ying.huang@linux.=
alibaba.com zhongyuan@hygon.cn ziy@nvidia.com]

If the report looks fine to you, reply with:
#syz upstream

If the report is a false positive, reply with
#syz invalid

