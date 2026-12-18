Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797620320;
	b=tMrzAMpYTo7lSLlxbyw4yeDjrW+eP2VZ+eR+0pxp+HTt7DlLP820/9GotBqgnF3PBxkB
	 HTezi73y9QPhXq26m84OJi1vHVEx0ocIgcZXJstLKEfKIZtImz/3RNNPNopJI0SXeiDrV
	 qCN9K5NsDxWSZAlbTIgkT8vOlJ523G1IR9pefsyS1BLL5iVDdCk93WVHxuo5HFv/QVEax
	 f9ABTCzS/srg+nccYxjiKufq+CZAGOAcDqWpGh2oRLZn4UGBBqDcOZ5oMpfsfhQGkPrkq
	 X+q3lJkwAH31jRd/Jg2YvpdrHLA0JPBLK+JE0A2r5Y2um4lxTvofpdXbqqlVlCpLtgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797620320;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 MIME-Version:X-Received:Date:X-Google-Appengine-App-Id:
	 X-Google-Appengine-App-Id-Alias:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=CIoKLftm+ajEbaUTnGo1XBKGWWeHPrWx2Csi/O9aLok=;
	b=MNmmvRlhl+rzEaihoVCwddQeb0GHCnd9gIF0r6CR3lyYDLDpgKUCwj8/2+Sm5iGE7QM/
	 RPzh845g5YW6sGqN6dYoZXtwWRu6c9OVtQh9bZeOwTxL/eh3ypnW/dBmdNy2Yedxb3g5A
	 OEoUUJsTNZd79xsWA6XI5abUnQMxE4ACIE1hz3uONWC4FsAlQZO9ZQfpZXZqzYi2IcBFp
	 uIeDqMBhu/m6oIjoZGTkG53OaTsMFkvE6NylZ7XUCXN3yegBIJvYP3VcSHh866FU+yfl4
	 ODBjwHvlOfm5q1ccd7g1pVojGP+uKP+K0xPjeEroLfUyFDO7Wzi77uD3kvWEjUSfHAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB843606A32D
	for <syzbot@lists.linux.dev>; Fri, 18 Dec 2026 18:58:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB843606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-5824dae3648so1278468b6e.0
        for <syzbot@lists.linux.dev>; Fri, 18 Dec 2026 10:58:39 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797620319; x=1798225119;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:date:mime-version:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CIoKLftm+ajEbaUTnGo1XBKGWWeHPrWx2Csi/O9aLok=;
        b=Gbc4GAUZjLHt5J4c83A3jrNk+I0rEPhQFosZKctIJsEeA7ZhSEBB8DmgwMCQaPQCjH
         qgUAee0bV2ay3idXRHOO72RVfDF3gDpqhhuNI7FXOUrQf7r/FZ91Gbuqd0jy3mc81WHE
         4+LMkeUG2QQNbPgMZRfFoxy6IyZJPQfw9fze1v/FZ4bRnFZ590KX+tQxYTuP4GV14jca
         jkYtjgxEZHTAdFOGqZPwsfZXzumyCVq69shI31Os8ycnAmlPxnDM9CGIRPjRqjmWrokT
         odaqSUCJPkKgD+jqrakOKNbEAg+eURPObEnd7SmaAsXsmKFw/1hTC2HPAfQZeddg124O
         bzBg==
X-Gm-Message-State: AB4q+uF4Pg506ZJSKIQQS7e442DMuL/FDp2HKVlQrNERq2whyPFLSFo4
	dTYrUybCiET49WggFjD9M0weWu+vQ58p14EpJqaal7VN3Tztd7wQuL81xzyN2FtvzGUSJdjAVQX
	PBkm54Sv4nmiRbHOQh985vfo7cRTbWakFiQwYQaIqYtFAhqxO4rMkqpsjKjs=
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:c121:b0:55b:f88d:6e84 with SMTP id
 5614622812f47-584cd45eeedmr652933b6e.37.1797620319003; Fri, 18 Dec 2026
 10:58:39 -0800 (PST)
Date: Fri, 18 Dec 2026 10:58:38 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b25825e.af7fe4bc.22b2d3.0000.GAE@google.com>
Subject: [moderation/CI] Re: rust: mm: warn once on invalid VMA range
From: syzbot ci <syzbot+ciaefa31360ef2e522@syzkaller.appspotmail.com>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

syzbot ci has tested the following series

[v4] rust: mm: warn once on invalid VMA range
https://lore.kernel.org/all/20261211074604.15011-1-mbkchelofficialdev@gmail=
.com
* [PATCH v4] rust: mm: warn once on invalid VMA range

and found the following issue:
kernel build error

Full report is available here:
https://ci.syzbot.org/series/d41e6f40-db78-4d91-844f-f61042aa0113

***

kernel build error

tree:      mm-new
URL:       https://kernel.googlesource.com/pub/scm/linux/kernel/git/akpm/mm=
.git
base:      14b95caa99603d7d1c5554485075c7363a5d50f8
arch:      amd64
compiler:  Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
config:    https://ci.syzbot.org/builds/21012719-c29c-464e-b6d7-b4d8167a8a5=
a/config

error[E0433]: cannot find `warn_on_once` in `crate`

***

If these findings have caused you to resend the series or submit a
separate fix, please add the following tag to your commit message:
  Tested-by: syzbot@syzkaller.appspotmail.com

---
This report is generated by a bot. It may contain errors.
syzbot ci engineers can be reached at syzkaller@googlegroups.com.

The email will later be sent to:
[a.hindborg@kernel.org acourbot@nvidia.com aliceryhl@google.com bjorn3_gh@p=
rotonmail.com boqun@kernel.org dakr@kernel.org daniel.almeida@collabora.com=
 fujita.tomonori@gmail.com gary@garyguo.net liam@infradead.org linux-mm@kva=
ck.org lossin@kernel.org mbkchelofficialdev@gmail.com nico.antinori.7@gmail=
.com ojeda@kernel.org rust-for-linux@vger.kernel.org tamird@kernel.org tmgr=
oss@umich.edu tomo@flapping.org work@onurozkan.dev]

If the report looks fine to you, reply with:
#syz upstream

If the report is a false positive, reply with
#syz invalid

