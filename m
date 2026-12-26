Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798301088;
	b=lzK8fdY3yjR9chUpSwqoLUmNwI+EoBWyUjnfQlLqvorVsXx2fMWslhcqpmftH1srtKEG
	 S2BFVosjT3spKFIZwSq/tS6kL/f7Tir7bidfI59qMw6nGoYWdY72Ws01F2Y0kFuSY4yzs
	 9GRb97jJLYyjQbwbKOPnx0QVPlFUJJz2d2hDB56RAN0blIFpYQ75nyZrbpoP4nZUDyCJo
	 VEi5qbsJAhbM7h6hvkTZdF71+YOk0aBtb7DoIAYQfG1IG5T8BSH5HEOQvfz9rOH2o5PNy
	 9shsY7rFFPZX7YeL1zDCgX70FVtuO7KQn3Lz4xXwj+HSKIFU7qOoftnfVwL6mMUJDAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798301088;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=JFqYPBb9AfE7LxovIbF89gEkFOO6XVe75PCilWdZ6/Q=;
	b=uqi2LyOxrMEnZZeJjNxEe9Dn/agpgMZCtjfM25qdsEdmQ5tGcZ1oE3fn23VX7F3F6GZ7
	 /9CAWkL/P6A2ozh/FEGFkIF6CMkhboOoQt8PBNB0wd0441gHDXY+4Yl7kAZOMCiHdag3d
	 1vfcC9+xltRoFwGxdFmFUGD3vRLbpNdkMGcEDWQUrYDiZRR714rOJXkwObERCfiDNvK5B
	 qdTmpmbC5kQdhfHlPbjeWG4kNuZNkzETLw6cF0GUvOiLZvW7pmdj/tgGyvB6s9eRdQ3/0
	 umIVfaO6bxW/50Uy8zGSttf+QVb5oolDlDBc1ZdWj3r/EEZC6kh8oCtEWNMJr+AVcxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m8IJMsxT;
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02283606A31A
	for <syzbot@lists.linux.dev>; Sat, 26 Dec 2026 16:04:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02283606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m8IJMsxT
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b86fcbd647so5334102a12.1
        for <syzbot@lists.linux.dev>; Sat, 26 Dec 2026 08:04:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798301086; x=1798905886; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JFqYPBb9AfE7LxovIbF89gEkFOO6XVe75PCilWdZ6/Q=;
        b=m8IJMsxT/eFStyFujAsfQbMKv7uFqrhlkKfZQJupLUKx7Mc6MXFFH866X7Hr8y9dOR
         OIB9XhEpYAjoq4bdaA1bwytPDc+2wpvRHU3FsyeYemMHUnK4lHjNtmEBxhMivdQRLYua
         MS3EuDzaKRj5hh1axGFYR+vZYQ0w6gV2z1J2ZmJzQmZASKg2pnA1WKytQJWBfnwc5pN5
         DAYo5zYolDJpi5uRp98AFCj2MIGjTjw8k2PWyl8vwluBc2f6lneoeOjCD3Z06/68mTct
         28yGDNMDhpBgweDZgS0X0dkvDpjdvvSDBhKTTf+3SJu3jrkwXA/3qUCDqqszFt/ecbNZ
         541A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798301086; x=1798905886;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JFqYPBb9AfE7LxovIbF89gEkFOO6XVe75PCilWdZ6/Q=;
        b=gaQanw28mgJ280w2hdjICWQn5HaSuHb3BwrXXgpLAjpNN/FqWc+mE4Ck3UxPi3HKMq
         NCRYZUH9v7pVK8XCuurbcYWPIqOuUurg+myF+b6fGTCTEOgIiSbzX5HH3F4o8F4aJnWU
         LuQ+enQh5ZbnwL3EGfBq1Mw+aaal271lktvXgWZVGNXCSrcoqytyCNKByUbjTTlkC/Ud
         jgrA3FandLn5Xp1TjhAV/oRcKxc6BuNxGS7r/g6D6SP8w3afEZ+q5nxh4YnmILx88IaU
         txPX1bzKRIQmdBnrAqmFges43Gkh01nCLq3lAkpzRQhmmWtTd8qXyuLweKYRR7ZGOLhB
         6ekA==
X-Forwarded-Encrypted: i=1; AL+hErFVTxqdNTJkhB65kgMsAitLk1hnPTq7xbz9MkBtY7Fui/ftnIscYWPllhdc1/P/aZhBEWAjXx4=@lists.linux.dev
X-Gm-Message-State: AB4q+uF9jFM0gw1kJDZf8jPXtQDdlKODvRpjj5FrBxqcXgiqNtgJrwXP
	EVO6Oa0bHARgVTcx4w9v77BT7qIQ+3kBUo0uFAjT8H5JxQNziEQAc9y4
X-Gm-Gg: AZFdTZcbNtMkjUYMfEa9aegcXWixIw/J3YK12CZnzCBHeZ39At25OrMxoHayClYNXhj
	TyhK50aS9VLFjz9ShjPS1MWlM3CM1pNJTtvBdCTC2go1E825zylNQuQ9hsZHVFx0Mtqqx3bzmol
	TQZJ/8PKLvv4WQ5BBxDCY7dGl3P32p2LVY/6ANUf6WWXbQwkQLIiBrBlmBSnosyOORBJrHo1cVN
	YTIJk6rGG9ro0fMHCQbgEnSiITbfXslaJmPgQgzVRkG6aCd7bxU1FkQvQdUCmb0FodUSIp1sXNX
	oiDb3TkJSS4JgX1Vd7+xgkRX/M5xvRXrMCOUI78UBUwfHdalFR/gxXl9PE/+1mK40G0bwDZyYf3
	2gBWssoIYA5ueT4JxeTyqr9gHvm89mDjs0c9QNpHjcB50cMqEop2ObDAwUAJ2t8ZTX3xg4BLwAX
	uAUxaCYWGReq66UNDqEjMrJRiN4EYM+zSJ9SYO+cWdidXTx05WO8nuug1xI8tsf51GA6r7RLZkd
	bIlRrAIajbv8ndF3quUDvAafqShU8gumEBCOlHA7h879OfKv9tqeXt7lMdP09oP3R0w4bsPLeB9
	MIkVlWI8SnqVoTz/74sx5+CC1quPjBgoQiTBt8dm8Uej/rzbLg0prJRg1QVsllEheCOC0cS32R0
	EweIYfiOAFRkP9Jj+1Ln0w19EMXl9JM3yl+BxIG/jMfraXOOQUHRr+ZwAKPT7LnvuLzGk3IRy07
	wKvcbWIO9C4n5UUWqzhwRPDEvCTPrQVoBZIq/1YtZX7yQ71GR2SkK2rV1RN0JW27Hzl++s+eDF8
	NE=
X-Received: by 2002:aa7:cd6f:0:b0:6cf:c421:42a with SMTP id 4fb4d7f45d1cf-6d26403f242mr6752224a12.5.1798301086265;
        Sat, 26 Dec 2026 08:04:46 -0800 (PST)
Received: from Ubuntu.lan (87-205-15-91.static.ip.netia.com.pl. [87.205.15.91])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d01122a70dsm5499008a12.5.2026.12.26.08.04.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 08:04:45 -0800 (PST)
From: Krystian Kaniewski <krystianmkaniewski@gmail.com>
To: Alan Stern <stern@rowland.harvard.edu>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Neill Kapron <nkapron@google.com>,
	linux-usb@vger.kernel.org,
	Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzkaller-bugs@googlegroups.com,
	syzbot+da381387152f0dd8bedf@syzkaller.appspotmail.com,
	syzbot@lists.linux.dev,
	syzbot@syzkaller.appspotmail.com
Subject: Re: [PATCH v3] usb: gadget: f_mass_storage: use kern_path() and file_open_root()
Date: Sat, 26 Dec 2026 17:04:41 +0100
Message-ID: <20261226160443.3376818-2-krystianmkaniewski@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2cef82d3-5aa4-4d63-aa59-7ac668aa8537@rowland.harvard.edu>
References: <20261223150726.2436905-2-krystianmkaniewski@gmail.com> <2cef82d3-5aa4-4d63-aa59-7ac668aa8537@rowland.harvard.edu>
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> By the way, do you know why the slow lookup path of filp_open() calls
> mnt_want_write()?  It can't be specifically because of the O_RDWR
> setting, since file_open_root() doesn't call mnt_want_write() even
> though it gets the same O_RDWR flag.
>
> And if you don't know the answer, can you suggest someone else to ask?

From what I understand, O_RDWR does trigger mnt_want_write(), but only
after the open path enters lookup_open().

filp_open() has to look up the last part of the path. If that lookup
uses the slow path, it enters lookup_open(), which calls
mnt_want_write() before checking whether the filesystem's
->atomic_open() will be used.

In this patch, kern_path() resolves the full path first.
file_open_root() is then called with that path and an empty name. There
is no last part left to look up, so lookup_open() and its
mnt_want_write() call are skipped.

It seems to me that the temporary writer is needed for creating or
truncating a file, or for ->atomic_open(). For a plain O_RDWR lookup on
a filesystem without ->atomic_open(), this may be more locking than
needed.

I am still quite new to contributing to the Linux kernel upstream, so I
am not sure who would be the best person to ask. Al Viro authored commit
64894cf84327 ("simplify lookup_open()/atomic_open() - do the temporary
mnt_want_write() early"), which moved this call earlier in the slow
lookup path. He may be the right person to ask.
